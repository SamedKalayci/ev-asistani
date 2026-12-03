import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/services/firestore_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/family_model.dart';
import '../../../shared/models/user_model.dart';

/// Sunucu tabanlı dinamik davet işlemlerinde yapılandırılmış hata nedeni.
class FamilyInviteException implements Exception {
  const FamilyInviteException({
    required this.reason,
    required this.message,
  });

  final String reason;
  final String message;

  @override
  String toString() => message;
}

/// Sunucu tarafından oluşturulan tek kullanımlık davet kodu yanıtı.
class GeneratedFamilyInvite {
  const GeneratedFamilyInvite({
    required this.code,
    required this.familyId,
    required this.expiresAtMs,
  });

  final String code;
  final String familyId;
  final int expiresAtMs;
}

/// Aile ve davet kodu yönetimi Firestore / Cloud Functions işlemlerini yürüten repository.
class FamilyRepository {
  FamilyRepository(this._firestoreService, {FirebaseAuth? auth}) : _auth = auth;

  final FirestoreService _firestoreService;
  final FirebaseAuth? _auth;

  Future<AppLocalizations> _loadL10n() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString('app_locale');
      final code = (savedCode != null && LocaleNotifier.supportedLanguages.contains(savedCode))
          ? savedCode
          : LocaleNotifier.defaultLocaleForDevice().languageCode;
      return lookupAppLocalizations(Locale(code));
    } catch (_) {
      return lookupAppLocalizations(LocaleNotifier.defaultLocaleForDevice());
    }
  }

  CollectionReference<Map<String, dynamic>> get _familiesRef =>
      _firestoreService.familiesRef;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestoreService.usersRef;

  // ── Stream / Real-time ────────────────────────────────────────────────────

  /// Aile dökümanını gerçek zamanlı dinler.
  Stream<FamilyModel?> watchFamily(String familyId) {
    if (familyId.isEmpty) return Stream.value(null);
    return _familiesRef.doc(familyId).snapshots().map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) return null;
      return FamilyModel.fromMap(snapshot.data()!, snapshot.id);
    });
  }

  /// Aile üyelerini gerçek zamanlı dinler.
  Stream<List<UserModel>> watchFamilyMembers(String familyId) {
    if (familyId.isEmpty) return Stream.value([]);
    return _usersRef
        .where('familyId', isEqualTo: familyId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ── Cloud Function Callable Yardımıcısı ───────────────────────────────────

  Future<Map<String, dynamic>> _callCloudFunction(
    String functionName,
    Map<String, dynamic> data,
  ) async {
    if (kIsWeb) {
      throw const FamilyInviteException(
        reason: 'unsupported-platform',
        message: 'Unsupported platform.',
      );
    }

    final auth = _auth ?? FirebaseAuth.instance;
    final user = auth.currentUser;
    if (user == null) {
      throw const FamilyInviteException(
        reason: 'unauthenticated',
        message: 'Authentication required.',
      );
    }

    final idToken = await user.getIdToken(true);
    if (idToken == null || idToken.isEmpty) {
      throw const FamilyInviteException(
        reason: 'unauthenticated',
        message: 'Authentication token missing.',
      );
    }

    final projectId = Firebase.app().options.projectId;
    final uri = Uri.parse(
      'https://europe-west1-$projectId.cloudfunctions.net/$functionName',
    );

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
    try {
      final request = await client.postUrl(uri);
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $idToken');
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({'data': data}));

      final response = await request.close().timeout(const Duration(seconds: 15));
      final body = await response.transform(utf8.decoder).join();
      Map<String, dynamic>? decoded;
      try {
        final raw = jsonDecode(body);
        if (raw is Map<String, dynamic>) {
          decoded = raw;
        }
      } catch (_) {}

      final errorObj = decoded?['error'];
      if (response.statusCode != 200 || errorObj != null) {
        final errorMap = errorObj is Map<String, dynamic> ? errorObj : null;
        final details = errorMap?['details'];
        final detailsReason = details is Map<String, dynamic>
            ? details['reason']?.toString()
            : null;
        final statusStr = errorMap?['status']?.toString().toLowerCase() ?? '';
        final message = errorMap?['message']?.toString() ??
            'Request failed (HTTP ${response.statusCode}).';

        final resolvedReason = detailsReason ??
            (statusStr == 'permission_denied' || statusStr == 'permission-denied'
                ? 'permission-denied'
                : statusStr == 'resource_exhausted' || statusStr == 'resource-exhausted'
                    ? 'rate-limited'
                    : statusStr == 'not_found' || statusStr == 'not-found'
                        ? 'invite-invalid'
                        : 'unknown');

        throw FamilyInviteException(
          reason: resolvedReason,
          message: message,
        );
      }

      final result = decoded?['result'];
      if (result is Map<String, dynamic>) {
        return result;
      }
      return const <String, dynamic>{};
    } finally {
      client.close();
    }
  }

  // ── Aile Oluşturma (Atomik WriteBatch) ────────────────────────────────────

  /// Yeni bir aile oluşturur ve oluşturan kişiyi ev sahibi (owner) yapar.
  /// Davet kodu aile oluşturulurken otomatik üretilmez; ihtiyaç halinde sunucudan üretilir.
  Future<FamilyModel> createFamily({
    required String familyName,
    required String ownerUid,
  }) async {
    final batch = _firestoreService.batch();

    final familyDocRef = _familiesRef.doc();
    final familyId = familyDocRef.id;
    final trimmedName = familyName.trim();

    final familyData = {
      'familyId': familyId,
      'familyName': trimmedName,
      'name': trimmedName,
      'memberUids': [ownerUid],
      'memberIds': [ownerUid],
      'createdBy': ownerUid,
      'ownerId': ownerUid,
      'createdAt': FieldValue.serverTimestamp(),
    };

    // 1. families dokümanını ekle
    batch.set(familyDocRef, familyData);

    // 2. users/{userId} dokümanında familyId ve role alanlarını güncelle
    final userDocRef = _usersRef.doc(ownerUid);
    batch.set(
      userDocRef,
      {
        'uid': ownerUid,
        'familyId': familyId,
        'role': UserRole.owner.name,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );

    // Atomik olarak commit et
    await batch.commit();

    return FamilyModel(
      familyId: familyId,
      familyName: trimmedName,
      memberUids: [ownerUid],
      createdBy: ownerUid,
      createdAt: DateTime.now(),
    );
  }

  // ── Dinamik Davet Kodu Oluşturma & Kullanma (Sunucu Yetkili) ─────────────

  /// Yalnızca aile sahibi için sunucu tarafında 15 dakika geçerli tek kullanımlık 10 haneli kod üretir.
  Future<GeneratedFamilyInvite> generateInviteCode({
    required String familyId,
  }) async {
    final result = await _callCloudFunction('generateFamilyInviteCode', {
      'familyId': familyId,
    });
    return GeneratedFamilyInvite(
      code: (result['code'] as String?)?.trim() ?? '',
      familyId: (result['familyId'] as String?)?.trim() ?? familyId,
      expiresAtMs: (result['expiresAtMs'] as num?)?.toInt() ?? 0,
    );
  }

  /// Sunucu tarafında tek kullanımlık davet kodunu doğrulayıp atomik olarak aileye katılır.
  Future<FamilyModel> joinFamilyWithCode({
    required String inviteCode,
    required String userUid,
    String? familyRole,
  }) async {
    final cleanedCode = inviteCode.trim().toUpperCase();

    if (cleanedCode.length != 10) {
      final l10n = await _loadL10n();
      throw FamilyInviteException(
        reason: 'invite-invalid',
        message: l10n.inviteCodeInvalidError,
      );
    }

    final result = await _callCloudFunction('redeemFamilyInviteCode', {
      'code': cleanedCode,
      if (familyRole != null && familyRole.trim().isNotEmpty)
        'familyRole': familyRole.trim(),
    });

    final familyId = (result['familyId'] as String?)?.trim() ?? '';
    if (familyId.isEmpty) {
      final l10n = await _loadL10n();
      throw FamilyInviteException(
        reason: 'invite-invalid',
        message: l10n.inviteCodeInvalidError,
      );
    }

    final familyDoc = await _familiesRef.doc(familyId).get();
    final familyMap = familyDoc.data() ?? <String, dynamic>{};
    return FamilyModel.fromMap(familyMap, familyId);
  }

  // ── Aileden Ayrılma / Üye Çıkarma ─────────────────────────────────────────

  /// Kullanıcıyı aileden çıkarır ve kullanıcının `familyId`'sini atomik olarak temizler.
  Future<void> leaveFamily({
    required String familyId,
    required String userUid,
  }) async {
    final batch = _firestoreService.batch();

    final familyDocRef = _familiesRef.doc(familyId);
    batch.update(familyDocRef, {
      'memberUids': FieldValue.arrayRemove([userUid]),
      'memberIds': FieldValue.arrayRemove([userUid]),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    final userDocRef = _usersRef.doc(userUid);
    batch.set(
      userDocRef,
      {
        'familyId': FieldValue.delete(),
        'role': UserRole.member.name,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  /// Ev sahibinin bir üyeyi aileden çıkarmasını sağlar.
  Future<void> removeMember({
    required String familyId,
    required String memberUid,
  }) async {
    await leaveFamily(familyId: familyId, userUid: memberUid);
  }

  /// Ev/Aile adını günceller.
  Future<void> updateFamilyName({
    required String familyId,
    required String newName,
  }) async {
    final trimmedName = newName.trim();
    if (trimmedName.isEmpty) return;
    await _familiesRef.doc(familyId).update({
      'familyName': trimmedName,
      'name': trimmedName,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
