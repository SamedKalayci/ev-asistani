import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

/// Firebase Storage ile dosya ve görsel yükleme/indirme işlemlerini merkezileştiren servis.
class StorageService {
  StorageService(this._storage);

  final FirebaseStorage _storage;

  static const int maxImageBytes = 5 * 1024 * 1024;
  static const int maxDocumentBytes = 10 * 1024 * 1024;
  static const int _maxCacheEntries = 50;

  final Map<String, Uint8List> _memoryCache = <String, Uint8List>{};
  final Set<String> _tempFiles = <String>{};

  bool isValidManagedPath(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty || trimmed.contains('..')) return false;
    return trimmed.startsWith('families/') || trimmed.startsWith('users/');
  }

  /// Verilen Storage object path veya Firebase Storage URL'sinin beklenen bucket
  /// ve izinli dizinler (`families/`, `users/`) içinde olduğunu doğrular.
  Reference? resolveManagedReference(String? pathOrUrl) {
    if (pathOrUrl == null) return null;
    final trimmed = pathOrUrl.trim();
    if (trimmed.isEmpty || trimmed.contains('..')) return null;

    if (isValidManagedPath(trimmed)) {
      return _storage.ref().child(trimmed);
    }

    if (trimmed.startsWith('gs://') ||
        trimmed.startsWith('https://') ||
        trimmed.startsWith('http://')) {
      final uri = Uri.tryParse(trimmed);
      if (uri == null) return null;

      final isFirebaseStorageUri = trimmed.startsWith('gs://') ||
          uri.host == 'firebasestorage.googleapis.com' ||
          uri.host.endsWith('.firebasestorage.app') ||
          uri.host == 'storage.googleapis.com';
      if (!isFirebaseStorageUri) return null;

      try {
        final ref = _storage.refFromURL(trimmed);
        if (ref.bucket != _storage.bucket) return null;
        if (!isValidManagedPath(ref.fullPath)) return null;
        return ref;
      } catch (_) {
        return null;
      }
    }

    return null;
  }

  bool isManagedStorageRef(String? pathOrUrl) =>
      resolveManagedReference(pathOrUrl) != null;

  /// Dosya uzantısına göre SettableMetadata (MIME Content-Type) oluşturur.
  SettableMetadata _getMetadata(String fileName) {
    final ext = fileName.toLowerCase().split('.').last;
    String contentType = 'application/octet-stream';

    switch (ext) {
      case 'pdf':
        contentType = 'application/pdf';
        break;
      case 'jpg':
      case 'jpeg':
        contentType = 'image/jpeg';
        break;
      case 'png':
        contentType = 'image/png';
        break;
      case 'webp':
        contentType = 'image/webp';
        break;
      case 'doc':
      case 'docx':
        contentType = 'application/msword';
        break;
      case 'xls':
      case 'xlsx':
        contentType = 'application/vnd.ms-excel';
        break;
      case 'txt':
        contentType = 'text/plain';
        break;
    }

    return SettableMetadata(contentType: contentType);
  }

  /// Dosya adındaki geçersiz karakterleri temizler ve sonuna zaman damgası ekler.
  String _sanitizeFileName(String fileName) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final ext = fileName.contains('.') ? fileName.split('.').last.toLowerCase() : 'file';
    
    var nameWithoutExt = fileName.contains('.') 
        ? fileName.substring(0, fileName.lastIndexOf('.')) 
        : fileName;
        
    // Türkçe ve özel karakterleri dönüştür
    nameWithoutExt = nameWithoutExt
        .replaceAll(RegExp(r'[çÇ]'), 'c')
        .replaceAll(RegExp(r'[ğĞ]'), 'g')
        .replaceAll(RegExp(r'[ıİ]'), 'i')
        .replaceAll(RegExp(r'[öÖ]'), 'o')
        .replaceAll(RegExp(r'[şŞ]'), 's')
        .replaceAll(RegExp(r'[üÜ]'), 'u')
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_');
        
    nameWithoutExt = nameWithoutExt.replaceAll(RegExp(r'_+'), '_').replaceAll(RegExp(r'^_+|_+$'), '');
    
    if (nameWithoutExt.isEmpty) nameWithoutExt = 'file';
    if (nameWithoutExt.length > 20) nameWithoutExt = nameWithoutExt.substring(0, 20);
    
    return '${nameWithoutExt}_$timestamp.$ext';
  }

  /// Vault dökümanını / görselini Firebase Storage'a yükler ve indirme bağlantısını (`downloadURL`) döner.
  ///
  /// Dosya `families/{familyId}/vault/{docId}_{fileName}` yoluna kaydedilir.
  Future<String> uploadVaultDocument({
    required String familyId,
    required String docId,
    required String fileName,
    File? file,
    Uint8List? bytes,
  }) async {
    try {
      if (familyId.trim().isEmpty) throw Exception('Geçersiz Family ID');
      if (docId.trim().isEmpty) throw Exception('Geçersiz Document ID');
      
      final cleanFileName = _sanitizeFileName(fileName);
      final ref = _storage.ref().child('families/$familyId/vault/${docId}_$cleanFileName');
      final metadata = _getMetadata(cleanFileName);

      if (kIsWeb) {
        if (bytes == null) {
          throw ArgumentError('Web platformunda dosya yükleme için bytes parametresi zorunludur.');
        }
        await ref.putData(bytes, metadata).whenComplete(() {});
      } else {
        if (file == null && bytes == null) {
          throw ArgumentError('Mobil platformda file veya bytes parametresi zorunludur.');
        }
        if (file != null) {
          if (!await file.exists()) {
            throw Exception('Yüklenecek dosya cihazda bulunamadı veya erişilemiyor.');
          }
          final fileBytes = await file.readAsBytes();
          await ref.putData(fileBytes, metadata).whenComplete(() {});
        } else {
          await ref.putData(bytes!, metadata).whenComplete(() {});
        }
      }
      _memoryCache.remove(ref.fullPath);
      return ref.fullPath;
    } on FirebaseException catch (e) {
      throw Exception('Depolama hatası: ${e.message ?? 'Dosya yüklenemedi.'}');
    } catch (e) {
      throw Exception('Beklenmeyen hata: $e');
    }
  }

  /// Garanti fatura/belgesini Firebase Storage'a yükler ve indirme bağlantısını döner.
  ///
  /// Dosya `families/{familyId}/warranty/{docId}_{fileName}` yoluna kaydedilir.
  Future<String> uploadWarrantyDocument({
    required String familyId,
    required String docId,
    required String fileName,
    File? file,
    Uint8List? bytes,
  }) async {
    try {
      if (familyId.trim().isEmpty) throw Exception('Geçersiz Family ID');
      if (docId.trim().isEmpty) throw Exception('Geçersiz Document ID');

      final cleanFileName = _sanitizeFileName(fileName);
      final ref = _storage.ref().child('families/$familyId/warranty/${docId}_$cleanFileName');
      final metadata = _getMetadata(cleanFileName);

      if (kIsWeb) {
        if (bytes == null) {
          throw ArgumentError('Web platformunda dosya yükleme için bytes parametresi zorunludur.');
        }
        await ref.putData(bytes, metadata).whenComplete(() {});
      } else {
        if (file == null && bytes == null) {
          throw ArgumentError('Mobil platformda file veya bytes parametresi zorunludur.');
        }
        if (file != null) {
          if (!await file.exists()) {
            throw Exception('Yüklenecek dosya cihazda bulunamadı veya erişilemiyor.');
          }
          final fileBytes = await file.readAsBytes();
          await ref.putData(fileBytes, metadata).whenComplete(() {});
        } else {
          await ref.putData(bytes!, metadata).whenComplete(() {});
        }
      }
      _memoryCache.remove(ref.fullPath);
      return ref.fullPath;
    } on FirebaseException catch (e) {
      throw Exception('Depolama hatası: ${e.message ?? 'Garanti belgesi yüklenemedi.'}');
    } catch (e) {
      throw Exception('Beklenmeyen hata: $e');
    }
  }

  /// Son kullanma tarihi ürün görselini Firebase Storage'a yükler ve indirme bağlantısını döner.
  ///
  /// Dosya `families/{familyId}/expiration/{docId}_{fileName}` yoluna kaydedilir.
  Future<String> uploadExpirationImage({
    required String familyId,
    required String docId,
    required String fileName,
    File? file,
    Uint8List? bytes,
  }) async {
    try {
      if (familyId.trim().isEmpty) throw Exception('Geçersiz Family ID');
      if (docId.trim().isEmpty) throw Exception('Geçersiz Document ID');

      final cleanFileName = _sanitizeFileName(fileName);
      final ref = _storage.ref().child('families/$familyId/expiration/${docId}_$cleanFileName');
      final metadata = _getMetadata(cleanFileName);

      if (kIsWeb) {
        if (bytes == null) {
          throw ArgumentError('Web platformunda resim yükleme için bytes parametresi zorunludur.');
        }
        await ref.putData(bytes, metadata).whenComplete(() {});
      } else {
        if (file == null && bytes == null) {
          throw ArgumentError('Mobil platformda file veya bytes parametresi zorunludur.');
        }
        if (file != null) {
          if (!await file.exists()) {
            throw Exception('Yüklenecek resim cihazda bulunamadı veya erişilemiyor.');
          }
          final fileBytes = await file.readAsBytes();
          await ref.putData(fileBytes, metadata).whenComplete(() {});
        } else {
          await ref.putData(bytes!, metadata).whenComplete(() {});
        }
      }
      _memoryCache.remove(ref.fullPath);
      return ref.fullPath;
    } on FirebaseException catch (e) {
      throw Exception('Depolama hatası: ${e.message ?? 'Ürün görseli yüklenemedi.'}');
    } catch (e) {
      throw Exception('Beklenmeyen hata: $e');
    }
  }

  /// Kullanıcı profil resmini Firebase Storage'a yükler ve indirme bağlantısını (`downloadURL`) döner.
  ///
  /// Görsel `users/{userId}/avatar.jpg` yoluna kaydedilir.
  Future<String> uploadProfileImage({
    required String userId,
    File? imageFile,
    Uint8List? bytes,
  }) async {
    try {
      if (userId.trim().isEmpty) throw Exception('Geçersiz User ID');

      final ref = _storage.ref().child('users/$userId/avatar.jpg');
      final metadata = _getMetadata('avatar.jpg');
      
      if (kIsWeb) {
        if (bytes == null) {
          throw ArgumentError('Web platformunda resim yükleme için bytes parametresi zorunludur.');
        }
        await ref.putData(bytes, metadata).whenComplete(() {});
      } else {
        if (imageFile == null && bytes == null) {
          throw ArgumentError('Mobil platformda imageFile veya bytes parametresi zorunludur.');
        }
        if (imageFile != null) {
          if (!await imageFile.exists()) {
            throw Exception('Yüklenecek resim cihazda bulunamadı veya erişilemiyor.');
          }
          final fileBytes = await imageFile.readAsBytes();
          await ref.putData(fileBytes, metadata).whenComplete(() {});
        } else {
          await ref.putData(bytes!, metadata).whenComplete(() {});
        }
      }
      _memoryCache.remove(ref.fullPath);
      return ref.fullPath;
    } on FirebaseException catch (e) {
      throw Exception('Depolama hatası: ${e.message ?? 'Resim yüklenemedi.'}');
    } catch (e) {
      throw Exception('Beklenmeyen hata: $e');
    }
  }

  /// Kimlik doğrulamalı Firebase Storage SDK üzerinden bayt verisini indirir.
  /// Yetki hatasında veya boyutu aşan dosyalarda asla herkese açık URL'e düşmez, `null` döner.
  Future<Uint8List?> downloadBytes(
    String? pathOrUrl, {
    int maxSize = maxImageBytes,
  }) async {
    final ref = resolveManagedReference(pathOrUrl);
    if (ref == null) return null;

    final cached = _memoryCache[ref.fullPath];
    if (cached != null) return cached;

    try {
      final bytes = await ref.getData(maxSize);
      if (bytes == null) return null;
      if (_memoryCache.length >= _maxCacheEntries) {
        _memoryCache.remove(_memoryCache.keys.first);
      }
      _memoryCache[ref.fullPath] = bytes;
      return bytes;
    } on FirebaseException catch (e) {
      debugPrint('StorageService.downloadBytes denied/error: ${e.code}');
      return null;
    } catch (e) {
      debugPrint('StorageService.downloadBytes unexpected error: $e');
      return null;
    }
  }

  /// Belgeyi kimlik doğrulamalı SDK ile indirip geçici önbellek dizinine yazar.
  Future<File?> downloadToTempFile(
    String? pathOrUrl, {
    int maxSize = maxDocumentBytes,
  }) async {
    if (kIsWeb) return null;
    final ref = resolveManagedReference(pathOrUrl);
    if (ref == null) return null;

    final bytes = await downloadBytes(pathOrUrl, maxSize: maxSize);
    if (bytes == null) return null;

    try {
      final cacheDir = Directory(
        '${Directory.systemTemp.path}${Platform.pathSeparator}ev_asistani_secure_cache',
      );
      if (!await cacheDir.exists()) {
        await cacheDir.create(recursive: true);
      }
      final rawName = ref.name.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
      final safeName = rawName.isEmpty ? 'document.bin' : rawName;
      final hashPrefix = ref.fullPath.hashCode.toUnsigned(32).toRadixString(16);
      final targetFile = File(
        '${cacheDir.path}${Platform.pathSeparator}${hashPrefix}_$safeName',
      );
      await targetFile.writeAsBytes(bytes, flush: true);
      _tempFiles.add(targetFile.path);
      return targetFile;
    } catch (e) {
      debugPrint('StorageService.downloadToTempFile error: $e');
      return null;
    }
  }

  /// Oturum kapatıldığında veya aile değiştirildiğinde hassas önbelleği temizler.
  Future<void> clearCache() async {
    _memoryCache.clear();
    if (kIsWeb) return;

    for (final filePath in _tempFiles.toList()) {
      try {
        final file = File(filePath);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {}
    }
    _tempFiles.clear();

    try {
      final cacheDir = Directory(
        '${Directory.systemTemp.path}${Platform.pathSeparator}ev_asistani_secure_cache',
      );
      if (await cacheDir.exists()) {
        await cacheDir.delete(recursive: true);
      }
    } catch (_) {}
  }

  /// Verilen Storage path veya indirme bağlantısına sahip dosyayı siler.
  Future<void> deleteFileByUrl(String? fileUrl) async {
    final ref = resolveManagedReference(fileUrl);
    if (ref == null) return;
    _memoryCache.remove(ref.fullPath);
    try {
      await ref.delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') {
        debugPrint('StorageService.deleteFileByUrl error: ${e.message}');
      }
    } catch (e) {
      debugPrint('StorageService.deleteFileByUrl unexpected error: $e');
    }
  }
}
