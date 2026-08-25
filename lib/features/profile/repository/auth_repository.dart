import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/firestore_service.dart';
import '../../../shared/models/family_model.dart';
import '../../../shared/models/user_model.dart';

/// Kullanıcı kimlik doğrulama ve profil yönetimi repository'si.
class AuthRepository {
  AuthRepository(this._authService, this._firestoreService);

  final AuthService _authService;
  final FirestoreService _firestoreService;

  Stream<User?> get authStateChanges => _authService.authStateChanges;
  User? get currentUser => _authService.currentUser;

  /// Anonim giriş yapar veya mevcut oturumu döner.
  Future<User?> ensureAuthenticated() async {
    final current = currentUser;
    if (current != null) return current;
    final credential = await _authService.signInAnonymously();
    return credential.user;
  }

  /// Yeni kullanıcı kaydı oluşturur ve Firestore users/{userId} dökümanını yazar.
  Future<UserCredential> registerUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    final credential = await _authService.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user;
    if (user != null) {
      try {
        await user.updateDisplayName(name.trim());
      } catch (_) {}

      await _firestoreService.setUser(
        user.uid,
        {
          'uid': user.uid,
          'email': email.trim(),
          'displayName': name.trim(),
          'name': name.trim(),
          'createdAt': FieldValue.serverTimestamp(),
          'familyId': null,
          'role': UserRole.member.name,
        },
        merge: true,
      );

      try {
        await user.sendEmailVerification();
      } catch (_) {}

      // Standart kayıt ol akışında oturumu hemen kapat
      await _authService.signOut();
    }
    return credential;
  }

  /// E-posta & parola ile giriş yapar.
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    return _authService.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Google ile doğrudan giriş yapar ve Firestore dökümanını eşitler.
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final credential = await _authService.signInWithGoogle();
      final user = credential?.user;
      if (user != null) {
        final userDoc = await _firestoreService.getUser(user.uid);
        
        if (!userDoc.exists) {
          final data = <String, dynamic>{
            'uid': user.uid,
            'email': user.email ?? '',
            'displayName': user.displayName ?? '',
            'name': user.displayName ?? '',
            'photoUrl': user.photoURL,
            'createdAt': FieldValue.serverTimestamp(),
            'role': UserRole.member.name,
          };
          await _firestoreService.setUser(user.uid, data, merge: true);
        } else {
          final data = <String, dynamic>{
            if (user.email != null) 'email': user.email,
            'updatedAt': FieldValue.serverTimestamp(),
          };
          await _firestoreService.setUser(user.uid, data, merge: true);
        }
      }
      return credential;
    } catch (e) {
      // Çökmeyi önlemek için hatayı yakala, null dönebilir veya UI'a fırlatılabilir
      rethrow;
    }
  }

  /// Apple ile doğrudan giriş yapar ve Firestore dökümanını eşitler.
  Future<UserCredential?> signInWithApple() async {
    try {
      final credential = await _authService.signInWithApple();
      final user = credential?.user;
      if (user != null) {
        final userDoc = await _firestoreService.getUser(user.uid);
        
        if (!userDoc.exists) {
          final data = <String, dynamic>{
            'uid': user.uid,
            if (user.email != null) 'email': user.email,
            if (user.displayName != null && user.displayName!.isNotEmpty) ...{
              'displayName': user.displayName,
              'name': user.displayName,
            },
            if (user.photoURL != null) 'photoUrl': user.photoURL,
            'createdAt': FieldValue.serverTimestamp(),
            'role': UserRole.member.name,
          };
          await _firestoreService.setUser(user.uid, data, merge: true);
        } else {
          final data = <String, dynamic>{
            if (user.email != null) 'email': user.email,
            'updatedAt': FieldValue.serverTimestamp(),
          };
          await _firestoreService.setUser(user.uid, data, merge: true);
        }
      }
      return credential;
    } catch (e) {
      rethrow;
    }
  }

  /// Parola sıfırlama e-postası gönderir.
  Future<void> sendPasswordResetEmail(String email) {
    return _authService.sendPasswordResetEmail(email.trim());
  }

  /// Oturumu kapatır.
  Future<void> signOut() => _authService.signOut();

  /// Anonim hesabı Google ile bağlar ve Firestore kullanıcı dökümanını günceller.
  Future<UserCredential?> linkWithGoogle() async {
    try {
      final credential = await _authService.linkWithGoogle();
      final user = credential?.user;
      if (user != null) {
        final userDoc = await _firestoreService.getUser(user.uid);
        final currentData = userDoc.data() ?? {};
        final hasName = currentData.containsKey('name') && currentData['name'].toString().trim().isNotEmpty;

        final updates = <String, dynamic>{
          'uid': user.uid,
          if (user.email != null) 'email': user.email,
          if (!hasName && user.displayName != null && user.displayName!.isNotEmpty) ...{
            'displayName': user.displayName,
            'name': user.displayName,
          },
          if (user.photoURL != null && !currentData.containsKey('photoUrl')) 'photoUrl': user.photoURL,
          'updatedAt': FieldValue.serverTimestamp(),
        };
        await _firestoreService.setUser(user.uid, updates, merge: true);
      }
      return credential;
    } catch (e) {
      rethrow;
    }
  }

  /// Anonim hesabı Apple ile bağlar ve Firestore kullanıcı dökümanını günceller.
  Future<UserCredential?> linkWithApple() async {
    try {
      final credential = await _authService.linkWithApple();
      final user = credential?.user;
      if (user != null) {
        final userDoc = await _firestoreService.getUser(user.uid);
        final currentData = userDoc.data() ?? {};
        final hasName = currentData.containsKey('name') && currentData['name'].toString().trim().isNotEmpty;

        final updates = <String, dynamic>{
          'uid': user.uid,
          if (user.email != null) 'email': user.email,
          if (!hasName && user.displayName != null && user.displayName!.isNotEmpty) ...{
            'displayName': user.displayName,
            'name': user.displayName,
          },
          if (user.photoURL != null && !currentData.containsKey('photoUrl')) 'photoUrl': user.photoURL,
          'updatedAt': FieldValue.serverTimestamp(),
        };
        await _firestoreService.setUser(user.uid, updates, merge: true);
      }
      return credential;
    } catch (e) {
      rethrow;
    }
  }

  /// Anonim hesabı E-posta ile bağlar ve Firestore kullanıcı dökümanını günceller.
  Future<UserCredential?> linkWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _authService.linkWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential?.user;
      if (user != null) {
        final updates = <String, dynamic>{
          'uid': user.uid,
          'email': email.trim(),
          'updatedAt': FieldValue.serverTimestamp(),
        };
        await _firestoreService.setUser(user.uid, updates, merge: true);

        try {
          await user.sendEmailVerification();
        } catch (_) {}
      }
      return credential;
    } catch (e) {
      rethrow;
    }
  }

  /// Firestore'daki kullanıcı profilini dinler.
  Stream<UserModel?> watchUser(String uid) {
    return _firestoreService.watchUser(uid).map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) return null;
      return UserModel.fromMap(snapshot.data()!, snapshot.id);
    });
  }

  /// Kullanıcı profil bilgilerini günceller (isim, photoUrl vb.).
  Future<void> updateUserProfile({
    required String uid,
    String? name,
    String? photoUrl,
    String? familyId,
    UserRole? role,
  }) async {
    final updates = <String, dynamic>{
      if (name != null) ...{
        'name': name,
        'displayName': name,
      },
      'photoUrl': ?photoUrl,
      'familyId': ?familyId,
      'role': ?role?.name,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    await _firestoreService.setUser(uid, updates, merge: true);
  }

  /// Kullanıcı hesabını ve ilişkili verileri siler.
  /// Kullanıcı ailedeki tek üye ise ilişkili aile kaydını veritabanından tamamen siler.
  Future<void> deleteAccount({
    required String uid,
    FamilyModel? currentFamily,
  }) async {
    final user = currentUser;
    if (user == null) return;

    if (currentFamily != null) {
      if (currentFamily.memberUids.length <= 1 ||
          (currentFamily.memberUids.length == 1 &&
              currentFamily.memberUids.contains(uid))) {
        // Ailedeki tek üye ise aile dökümanını sil
        await _firestoreService.familiesRef.doc(currentFamily.id).delete();
      } else {
        // Birden fazla üye varsa kullanıcıyı aile listesinden çıkar
        await _firestoreService.updateFamily(currentFamily.id, {
          'memberUids': FieldValue.arrayRemove([uid]),
          'memberIds': FieldValue.arrayRemove([uid]),
        });
      }
    }

    // users/{uid} dökümanını sil
    await _firestoreService.usersRef.doc(uid).delete();

    // Firebase Auth kullanıcısını sil
    await user.delete();

    // Oturumu kapat
    await signOut();
  }
}
