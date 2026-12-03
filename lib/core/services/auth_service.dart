import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../../l10n/app_localizations.dart';
import '../providers/locale_provider.dart';

/// Firebase Authentication işlemlerini yöneten servis.
///
/// Desteklenen giriş yöntemleri:
/// - Anonim giriş (misafir kullanıcı)
/// - E-posta & parola ile kayıt / giriş / çıkış
/// - Google hesabı ile anonim hesap bağlama (Account Linking)
class AuthService {
  AuthService(this._auth);

  final FirebaseAuth _auth;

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

  // ── Streams ──────────────────────────────────────────────────────────────

  /// Firebase'in oturum değişikliklerini dinleyen stream.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Getters ──────────────────────────────────────────────────────────────

  /// Anlık aktif kullanıcı. Oturum açılmamışsa `null` döner.
  User? get currentUser => _auth.currentUser;

  /// Aktif kullanıcının UID'si. Oturum açılmamışsa `null` döner.
  String? get uid => _auth.currentUser?.uid;

  // ── Anonim Giriş ─────────────────────────────────────────────────────────

  /// Anonim kullanıcı oluşturur. Zaten anonim bir oturum varsa aynı kullanıcıyı döner.
  Future<UserCredential> signInAnonymously() => _auth.signInAnonymously();

  // ── E-posta / Parola ──────────────────────────────────────────────────────

  /// Yeni kullanıcı kaydı oluşturur.
  ///
  /// Throws [FirebaseAuthException] giriş hatalarında.
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

  /// Mevcut kullanıcı ile e-posta & parola girişi yapar.
  ///
  /// Throws [FirebaseAuthException] giriş hatalarında veya e-posta doğrulanmamışsa.
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user != null && !user.emailVerified) {
      await _auth.signOut();
      final l10n = await _loadL10n();
      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: l10n.emailNotVerifiedSignInError,
      );
    }
    return credential;
  }

  /// Anonim hesabı e-posta & parola ile kalıcı hesaba bağlar.
  ///
  /// Throws [FirebaseAuthException] bağlama başarısız olursa.
  Future<UserCredential?> linkWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final credential = EmailAuthProvider.credential(
      email: email,
      password: password,
    );
    return user.linkWithCredential(credential);
  }

  // ── Google Hesap Bağlama (Account Linking) ───────────────────────────────

  /// Anonim hesabı Google ile kalıcı hesaba bağlar.
  ///
  /// Web (`kIsWeb`) ve Mobil platform farklarını otomatik yönetir.
  Future<UserCredential?> linkWithGoogle() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      if (kIsWeb) {
        final googleProvider = GoogleAuthProvider();
        googleProvider.setCustomParameters({
          'prompt': 'select_account',
        });
        return await user.linkWithPopup(googleProvider);
      } else {
        final googleSignIn = GoogleSignIn();
        try {
          await googleSignIn.signOut();
        } catch (_) {}
        final googleUser = await googleSignIn.signIn();
        if (googleUser == null) return null;

        final googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        return await user.linkWithCredential(credential);
      }
    } catch (e) {
      final message = e.toString().toLowerCase();
      if (message.contains('cancel') ||
          message.contains('12501') ||
          message.contains('popup_closed')) {
        return null;
      }
      rethrow;
    }
  }

  // ── Google ile Giriş Yap ──────────────────────────────────────────────────

  /// Google ile doğrudan giriş yapar.
  ///
  /// Web (`kIsWeb`) için `signInWithPopup`, Mobil için `GoogleSignIn` credential ile `signInWithCredential` kullanır.
  Future<UserCredential?> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        final googleProvider = GoogleAuthProvider();
        googleProvider.setCustomParameters({
          'prompt': 'select_account',
        });
        return await _auth.signInWithPopup(googleProvider);
      } else {
        final googleSignIn = GoogleSignIn();
        try {
          await googleSignIn.signOut();
        } catch (_) {}
        final googleUser = await googleSignIn.signIn();
        if (googleUser == null) return null;

        final googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        return await _auth.signInWithCredential(credential);
      }
    } catch (e) {
      final message = e.toString().toLowerCase();
      if (message.contains('cancel') ||
          message.contains('12501') ||
          message.contains('popup_closed')) {
        return null;
      }
      rethrow;
    }
  }

  // ── Apple ile Giriş Yap ───────────────────────────────────────────────────

  /// Apple ile doğrudan giriş yapar.
  Future<UserCredential?> signInWithApple() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      return await _auth.signInWithCredential(oauthCredential);
    } catch (e) {
      final message = e.toString().toLowerCase();
      if (message.contains('canceled') ||
          message.contains('cancelled') ||
          message.contains('cancel')) {
        return null;
      }
      rethrow;
    }
  }

  // ── Apple Hesap Bağlama (Account Linking) ───────────────────────────────

  /// Anonim hesabı Apple ile kalıcı hesaba bağlar.
  Future<UserCredential?> linkWithApple() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider('apple.com').credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      return await user.linkWithCredential(oauthCredential);
    } catch (e) {
      final message = e.toString().toLowerCase();
      if (message.contains('canceled') ||
          message.contains('cancelled') ||
          message.contains('cancel')) {
        return null;
      }
      rethrow;
    }
  }

  // ── Yeniden Kimlik Doğrulama ──────────────────────────────────────────────

  /// Yıkıcı işlemler (örn. hesap silme) öncesinde kullanıcıyı yeniden doğrular.
  Future<void> reauthenticateCurrentUser({String? password}) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'Aktif kullanıcı bulunamadı.',
      );
    }
    if (user.isAnonymous) return;

    final providers = user.providerData.map((p) => p.providerId).toSet();

    if (providers.contains('google.com')) {
      try {
        if (kIsWeb) {
          final googleProvider = GoogleAuthProvider();
          googleProvider.setCustomParameters({'prompt': 'select_account'});
          await user.reauthenticateWithPopup(googleProvider);
        } else {
          final googleSignIn = GoogleSignIn();
          final googleUser = await googleSignIn.signIn();
          if (googleUser == null) {
            throw FirebaseAuthException(code: 'reauth-cancelled');
          }
          final googleAuth = await googleUser.authentication;
          final credential = GoogleAuthProvider.credential(
            accessToken: googleAuth.accessToken,
            idToken: googleAuth.idToken,
          );
          await user.reauthenticateWithCredential(credential);
        }
        return;
      } on FirebaseAuthException {
        rethrow;
      } catch (e) {
        final message = e.toString().toLowerCase();
        if (message.contains('cancel') ||
            message.contains('12501') ||
            message.contains('popup_closed')) {
          throw FirebaseAuthException(code: 'reauth-cancelled');
        }
        rethrow;
      }
    }

    if (providers.contains('apple.com')) {
      try {
        final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );
        final oauthCredential = OAuthProvider('apple.com').credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode,
        );
        await user.reauthenticateWithCredential(oauthCredential);
        return;
      } on FirebaseAuthException {
        rethrow;
      } catch (e) {
        final message = e.toString().toLowerCase();
        if (message.contains('canceled') ||
            message.contains('cancelled') ||
            message.contains('cancel')) {
          throw FirebaseAuthException(code: 'reauth-cancelled');
        }
        rethrow;
      }
    }

    if (providers.contains('password')) {
      final email = user.email;
      if (email == null || password == null || password.isEmpty) {
        throw FirebaseAuthException(code: 'requires-recent-login');
      }
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
      return;
    }

    throw FirebaseAuthException(code: 'requires-recent-login');
  }

  // ── Çıkış ────────────────────────────────────────────────────────────────

  /// Aktif oturumu sonlandırır.
  Future<void> signOut() => _auth.signOut();

  // ── Parola Sıfırlama ──────────────────────────────────────────────────────

  /// Verilen e-posta adresine parola sıfırlama bağlantısı gönderir.
  Future<void> sendPasswordResetEmail(String email) =>
      _auth.sendPasswordResetEmail(email: email);
}
