import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/firestore_service.dart';
import '../../../shared/models/family_model.dart';
import '../../../shared/models/user_model.dart';

/// Aile ve davet kodu yönetimi Firestore işlemlerini atomik WriteBatch ile gerçekleştiren repository.
class FamilyRepository {
  FamilyRepository(this._firestoreService);

  final FirestoreService _firestoreService;

  CollectionReference<Map<String, dynamic>> get _familiesRef =>
      _firestoreService.familiesRef;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestoreService.usersRef;

  CollectionReference<Map<String, dynamic>> get _invitesRef =>
      _familiesRef.firestore.collection('familyInvites');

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

  // ── Aile Oluşturma (Atomik WriteBatch) ────────────────────────────────────

  /// Yeni bir aile oluşturur, 6 haneli benzersiz davet kodu atar ve oluşturan kişiyi ev sahibi (owner) yapar.
  /// `families` dökümanı ile `users/{userId}` dökümanı atomik (WriteBatch) olarak güncellenir.
  Future<FamilyModel> createFamily({
    required String familyName,
    required String ownerUid,
  }) async {
    final inviteCode = FamilyModel.generateInviteCode();
    final batch = _firestoreService.batch();

    final familyDocRef = _familiesRef.doc();
    final familyId = familyDocRef.id;

    final familyData = {
      'familyId': familyId,
      'familyName': familyName.trim(),
      'name': familyName.trim(),
      'inviteCode': inviteCode,
      'memberUids': [ownerUid],
      'memberIds': [ownerUid],
      'createdBy': ownerUid,
      'ownerId': ownerUid,
      'createdAt': FieldValue.serverTimestamp(),
    };

    // 1. families dokümanını ekle
    batch.set(familyDocRef, familyData);

    // 2. familyInvites/{inviteCode} arama dokümanını aynı atomik batch içinde oluştur
    final inviteDocRef = _invitesRef.doc(inviteCode);
    batch.set(inviteDocRef, {
      'familyId': familyId,
      'ownerId': ownerUid,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // 3. users/{userId} dokümanında familyId ve role alanlarını güncelle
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
      familyName: familyName.trim(),
      inviteCode: inviteCode,
      memberUids: [ownerUid],
      createdBy: ownerUid,
      createdAt: DateTime.now(),
    );
  }

  // ── Aileye Katılma (Atomik WriteBatch) ────────────────────────────────────

  /// 6 haneli davet kodunu Firestore'da sorgular, geçerliyse kullanıcıyı ailenin üyesi yapar.
  /// `families` ve `users/{userId}` dokümanları atomik WriteBatch ile güncellenir.
  Future<FamilyModel> joinFamilyWithCode({
    required String inviteCode,
    required String userUid,
  }) async {
    final cleanedCode = inviteCode.trim().toUpperCase();

    if (cleanedCode.length < 6) {
      throw StateError('Geçersiz davet kodu.');
    }

    final inviteDoc = await _invitesRef.doc(cleanedCode).get();
    final inviteData = inviteDoc.data();
    final familyId = (inviteData?['familyId'] as String?)?.trim() ?? '';

    if (!inviteDoc.exists || familyId.isEmpty) {
      throw StateError('Girdiğiniz "$cleanedCode" davet koduna ait bir ev bulunamadı.');
    }

    final batch = _firestoreService.batch();

    // 1. families/{familyId} üye listesine kullanıcıyı ekle
    final familyDocRef = _familiesRef.doc(familyId);
    batch.update(familyDocRef, {
      'memberUids': FieldValue.arrayUnion([userUid]),
      'memberIds': FieldValue.arrayUnion([userUid]),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    // 2. users/{userUid} dökümanını aile bilgisiyle güncelle
    final userDocRef = _usersRef.doc(userUid);
    batch.set(
      userDocRef,
      {
        'uid': userUid,
        'familyId': familyId,
        'role': UserRole.member.name,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );

    await batch.commit();

    final familyDoc = await familyDocRef.get();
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
