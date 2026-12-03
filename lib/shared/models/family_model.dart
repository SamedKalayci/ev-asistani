import 'package:cloud_firestore/cloud_firestore.dart';

/// Firestore `families/{familyId}` dökümanını temsil eden model.
class FamilyModel {
  const FamilyModel({
    required this.familyId,
    required this.familyName,
    this.inviteCode = '',
    this.activeInviteCode,
    this.activeInviteExpiresAtMs,
    required this.memberUids,
    this.createdAt,
    this.createdBy,
    this.isPremium = false,
    this.isAdFree = false,
  });

  /// Firestore döküman ID'si.
  final String familyId;

  /// Ailenin görünen adı (örn. "Yılmaz Ailesi").
  final String familyName;

  /// Eski (kalıcı) davet kodu alanı — geriye dönük uyumluluk için okunur, yeni ailelerde boş bırakılır.
  final String inviteCode;

  /// Sunucu tarafından üretilmiş geçici (15 dk, tek kullanımlık) aktif davet kodu.
  final String? activeInviteCode;

  /// Aktif davet kodunun bitiş zamanı (epoch milliseconds).
  final int? activeInviteExpiresAtMs;

  /// Aile üyelerinin UID listesi.
  final List<String> memberUids;

  /// Ailenin oluşturulma tarihi.
  final DateTime? createdAt;

  /// Aileyi oluşturan/ev sahibi kullanıcının UID'si.
  final String? createdBy;

  /// Ailedeki herhangi bir üyenin PRO üyelik durumu.
  /// Bir üye PRO satın aldığında tüm aile üyeleri PRO sayılır.
  final bool isPremium;

  /// Aile bazlı reklamsız mod durumu.
  /// Bir üye Ad-Free satın aldığında tüm aile üyeleri reklamsız olur.
  final bool isAdFree;

  // ── Takma adlar / Getters ──────────────────────────────────────────────────

  String get id => familyId;
  String get name => familyName;
  String get ownerId => createdBy ?? '';
  List<String> get memberIds => memberUids;
  int get memberCount => memberUids.length;

  DateTime? get activeInviteExpiresAt => activeInviteExpiresAtMs != null
      ? DateTime.fromMillisecondsSinceEpoch(activeInviteExpiresAtMs!)
      : null;

  bool hasActiveInviteAt(DateTime now) {
    final code = activeInviteCode?.trim() ?? '';
    final expMs = activeInviteExpiresAtMs;
    return code.isNotEmpty && expMs != null && expMs > now.millisecondsSinceEpoch;
  }

  Duration remainingInviteDurationAt(DateTime now) {
    final expMs = activeInviteExpiresAtMs;
    if (expMs == null) return Duration.zero;
    final diff = expMs - now.millisecondsSinceEpoch;
    return diff > 0 ? Duration(milliseconds: diff) : Duration.zero;
  }

  bool isOwner(String uid) => createdBy == uid;

  static int? _parseEpochMs(dynamic raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is Timestamp) return raw.millisecondsSinceEpoch;
    return null;
  }

  // ── Fabrika Metodları ─────────────────────────────────────────────────────

  /// Firestore dökümanından model oluşturur.
  factory FamilyModel.fromMap(Map<String, dynamic> map, String docId) {
    final members = (map['memberUids'] as List<dynamic>?) ??
        (map['memberIds'] as List<dynamic>?) ??
        [];
    final rawActiveCode = (map['activeInviteCode'] as String?)?.trim();
    final rawOwner = (map['ownerId'] as String?)?.trim();
    final rawCreatedBy = (map['createdBy'] as String?)?.trim();
    final owner = (rawOwner != null && rawOwner.isNotEmpty)
        ? rawOwner
        : (rawCreatedBy != null && rawCreatedBy.isNotEmpty ? rawCreatedBy : null);

    return FamilyModel(
      familyId: docId,
      familyName: (map['familyName'] as String?) ?? (map['name'] as String?) ?? 'Evim',
      inviteCode: (map['inviteCode'] as String?) ?? '',
      activeInviteCode:
          (rawActiveCode != null && rawActiveCode.isNotEmpty) ? rawActiveCode : null,
      activeInviteExpiresAtMs: _parseEpochMs(map['activeInviteExpiresAtMs']),
      memberUids: members.map((e) => e.toString()).toList(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      createdBy: owner,
      isPremium: (map['isPremium'] as bool?) ?? false,
      isAdFree: (map['isAdFree'] as bool?) ?? false,
    );
  }

  // ── Serialization ─────────────────────────────────────────────────────────

  /// Firestore'a yazılacak `Map<String, dynamic>` döner.
  /// Sunucu tarafından yönetilen faturalandırma ve dinamik davet alanları dahil edilmez.
  Map<String, dynamic> toMap() {
    return {
      'familyId': familyId,
      'familyName': familyName,
      'name': familyName,
      'memberUids': memberUids,
      'memberIds': memberUids,
      'createdBy': createdBy,
      'ownerId': createdBy,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  // ── CopyWith ──────────────────────────────────────────────────────────────

  FamilyModel copyWith({
    String? familyId,
    String? familyName,
    String? inviteCode,
    String? activeInviteCode,
    int? activeInviteExpiresAtMs,
    List<String>? memberUids,
    DateTime? createdAt,
    String? createdBy,
    bool? isPremium,
    bool? isAdFree,
  }) {
    return FamilyModel(
      familyId: familyId ?? this.familyId,
      familyName: familyName ?? this.familyName,
      inviteCode: inviteCode ?? this.inviteCode,
      activeInviteCode: activeInviteCode ?? this.activeInviteCode,
      activeInviteExpiresAtMs:
          activeInviteExpiresAtMs ?? this.activeInviteExpiresAtMs,
      memberUids: memberUids ?? this.memberUids,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      isPremium: isPremium ?? this.isPremium,
      isAdFree: isAdFree ?? this.isAdFree,
    );
  }

  // ── Yardımcılar ───────────────────────────────────────────────────────────

  /// Verilen UID'nin ailenin üyesi olup olmadığını döner.
  bool hasMember(String uid) => memberUids.contains(uid);

  @override
  String toString() =>
      'FamilyModel(familyId: $familyId, familyName: $familyName, '
      'memberCount: $memberCount)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FamilyModel &&
          runtimeType == other.runtimeType &&
          familyId == other.familyId;

  @override
  int get hashCode => familyId.hashCode;
}
