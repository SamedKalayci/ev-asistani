import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

/// Firebase Storage ile dosya ve görsel yükleme işlemlerini merkezileştiren servis.
class StorageService {
  StorageService(this._storage);

  final FirebaseStorage _storage;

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
      return await ref.getDownloadURL();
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
      return await ref.getDownloadURL();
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
      return await ref.getDownloadURL();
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
      return await ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw Exception('Depolama hatası: ${e.message ?? 'Resim yüklenemedi.'}');
    } catch (e) {
      throw Exception('Beklenmeyen hata: $e');
    }
  }

  /// Verilen indirme bağlantısına (`downloadURL`) sahip dosyayı Firebase Storage'dan siler.
  /// Dosya bulunamazsa veya URL geçersizse sessizce hata loglanır ve uygulama akışı kesilmez.
  Future<void> deleteFileByUrl(String? fileUrl) async {
    if (fileUrl == null || fileUrl.trim().isEmpty) return;
    try {
      final ref = _storage.refFromURL(fileUrl);
      await ref.delete();
    } on FirebaseException catch (e) {
      // Dosya zaten yoksa (object-not-found) sorun değil
      if (e.code != 'object-not-found') {
        debugPrint('StorageService.deleteFileByUrl error: ${e.message}');
      }
    } catch (e) {
      debugPrint('StorageService.deleteFileByUrl unexpected error: $e');
    }
  }
}
