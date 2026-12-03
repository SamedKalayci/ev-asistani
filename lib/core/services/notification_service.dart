import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/expiration/models/expiration_model.dart';
import '../../features/vault/models/vault_item_model.dart';
import '../../features/warranty/models/warranty_model.dart';
import '../../l10n/app_localizations.dart';
import '../providers/locale_provider.dart';

/// Cihaz içi yerel bildirimleri (Local Notifications) yöneten singleton servis.
///
/// SKT (Son Kullanma Tarihi), Garanti ve Periyodik Bakım bitişleri için otomatik
/// zamanlanmış bildirimler kurar ve temizler.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  // ── Kanal Tanımları (Android) ──────────────────────────────────────────────
  static const String _expirationChannelId = 'expiration_channel';
  static const String _warrantyChannelId = 'warranty_channel';
  static const String _maintenanceChannelId = 'maintenance_channel';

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

  // ── Gün Offset Kuralları ──────────────────────────────────────────────────
  /// SKT Bildirim Kuralları: 7, 5, 3, 2, 1 ve 0. gün (SKT Dolduğu Gün)
  static const List<int> expirationNotificationOffsets = [7, 5, 3, 2, 1, 0];

  /// Garanti Bildirim Kuralları: 30, 15, 7 ve 0. gün (Garanti Bittiği Gün)
  static const List<int> warrantyNotificationOffsets = [30, 15, 7, 0];

  /// Periyodik Bakım Bildirim Kuralları: 7, 3, 1 ve 0. gün
  static const List<int> maintenanceNotificationOffsets = [7, 3, 1, 0];

  // ── Initialisation ────────────────────────────────────────────────────────

  /// Bildirim servisini ve saat dilimlerini başlatır.
  Future<void> init() async {
    if (_isInitialized) return;

    // 1. Timezone veritabanını yükle ve yerel konumu ayarla
    tz.initializeTimeZones();
    try {
      final dynamic timezoneInfo = await FlutterTimezone.getLocalTimezone();
      final String timeZoneName = timezoneInfo is String
          ? timezoneInfo
          : (timezoneInfo?.name ?? 'UTC');
      tz.setLocalLocation(tz.getLocation(timeZoneName));
    } catch (e) {
      debugPrint('Local TimeZone belirlenirken hata oluştu: $e');
      tz.setLocalLocation(tz.getLocation('UTC'));
    }

    // 2. Android ve iOS başlatma ayarları
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        debugPrint('Bildirime tıklandı: ${details.payload}');
      },
    );

    // 3. Android Özel Kanallarını Oluştur
    final l10n = await _loadL10n();
    final androidPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          _expirationChannelId,
          l10n.notifExpirationChannelName,
          description: l10n.notifExpirationChannelDesc,
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          _warrantyChannelId,
          l10n.notifWarrantyChannelName,
          description: l10n.notifWarrantyChannelDesc,
          importance: Importance.high,
        ),
      );
      await androidPlugin.createNotificationChannel(
        AndroidNotificationChannel(
          _maintenanceChannelId,
          l10n.notifMaintenanceChannelName,
          description: l10n.notifMaintenanceChannelDesc,
          importance: Importance.high,
        ),
      );
    }

    _isInitialized = true;
  }

  // ── İzin Talebi ───────────────────────────────────────────────────────────

  /// Cihazdan bildirim izinlerini ister.
  Future<bool> requestPermissions() async {
    bool granted = false;

    // Android 13+ İzinleri
    final androidPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      final status = await Permission.notification.request();
      final exactAlarmGranted =
          await androidPlugin.requestExactAlarmsPermission() ?? false;
      granted = status.isGranted || exactAlarmGranted;
    }

    // iOS İzinleri
    final iosPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final result = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      granted = result ?? false;
    }

    return granted;
  }

  // ── SKT Bildirim Zamanlama & İptal ────────────────────────────────────────

  /// SKT ürünü için kuraldaki tüm günlerde bildirimleri zamanlar.
  Future<void> scheduleExpirationNotifications(ExpirationModel item) async {
    if (item.id.isEmpty) return;
    final l10n = await _loadL10n();

    for (final offset in expirationNotificationOffsets) {
      final scheduledDate = _calculateScheduledDate(item.expirationDate, offset);
      if (scheduledDate == null) continue;

      final notificationId = generateNotificationId(item.id, offset);
      final String title;
      final String body;

      if (offset == 0) {
        title = l10n.notifExpExpiredTitle;
        body = l10n.notifExpExpiredBody(item.title, item.location);
      } else {
        title = l10n.notifExpSoonTitle;
        body = l10n.notifExpSoonBody(item.title, offset, item.location);
      }

      await _scheduleNotification(
        id: notificationId,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        channelId: _expirationChannelId,
        channelName: l10n.notifExpirationChannelName,
        channelDescription: l10n.notifExpirationChannelDesc,
        payload: 'expiration:${item.id}',
      );
    }
  }

  /// SKT ürününe ait tüm zamanlanmış bildirimleri iptal eder.
  Future<void> cancelExpirationNotifications(String itemId) async {
    if (itemId.isEmpty) return;
    for (final offset in expirationNotificationOffsets) {
      final notificationId = generateNotificationId(itemId, offset);
      await _notificationsPlugin.cancel(notificationId);
    }
  }

  // ── Garanti Bildirim Zamanlama & İptal ─────────────────────────────────────

  /// Garanti ürünü için kuraldaki tüm günlerde bildirimleri zamanlar.
  Future<void> scheduleWarrantyNotifications(WarrantyModel item) async {
    if (item.id.isEmpty) return;
    final l10n = await _loadL10n();

    for (final offset in warrantyNotificationOffsets) {
      final scheduledDate =
          _calculateScheduledDate(item.warrantyEndDate, offset);
      if (scheduledDate == null) continue;

      final notificationId = generateNotificationId(item.id, offset);
      final String title;
      final String body;

      if (offset == 0) {
        title = l10n.notifWarrantyExpiredTitle;
        body = l10n.notifWarrantyExpiredBody(item.name, item.brand);
      } else {
        title = l10n.notifWarrantySoonTitle;
        body = l10n.notifWarrantySoonBody(item.name, item.brand, offset);
      }

      await _scheduleNotification(
        id: notificationId,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        channelId: _warrantyChannelId,
        channelName: l10n.notifWarrantyChannelName,
        channelDescription: l10n.notifWarrantyChannelDesc,
        payload: 'warranty:${item.id}',
      );
    }
  }

  /// Garanti ürününe ait tüm zamanlanmış bildirimleri iptal eder.
  Future<void> cancelWarrantyNotifications(String itemId) async {
    if (itemId.isEmpty) return;
    for (final offset in warrantyNotificationOffsets) {
      final notificationId = generateNotificationId(itemId, offset);
      await _notificationsPlugin.cancel(notificationId);
    }
  }

  // ── Periyodik Bakım Bildirimleri ─────────────────────────────────────────

  /// Bir [VaultItemModel] periyodik bakım ögesi için zamanlanmış bildirimleri kurar.
  Future<void> scheduleMaintenanceNotifications(VaultItemModel item) async {
    if (item.dueDate == null) return;
    final l10n = await _loadL10n();

    // Önceki zamanlanmış bildirimleri temizle
    await cancelMaintenanceNotifications(item.id);

    for (final offset in maintenanceNotificationOffsets) {
      final scheduledDate = _calculateScheduledDate(item.dueDate!, offset);

      if (scheduledDate != null) {
        final notificationId = generateNotificationId('maint_${item.id}', offset);
        final bodyText = offset == 0
            ? l10n.notifMaintenanceTodayBody(item.title)
            : l10n.notifMaintenanceSoonBody(item.title, offset);

        await _scheduleNotification(
          id: notificationId,
          title: l10n.notifMaintenanceTitle,
          body: bodyText,
          scheduledDate: scheduledDate,
          channelId: _maintenanceChannelId,
          channelName: l10n.notifMaintenanceChannelName,
          channelDescription: l10n.notifMaintenanceChannelDesc,
          payload: 'maintenance:${item.id}',
        );
      }
    }
  }

  /// Belirtilen periyodik bakım ögesinin tüm zamanlanmış bildirimlerini iptal eder.
  Future<void> cancelMaintenanceNotifications(String itemId) async {
    for (final offset in maintenanceNotificationOffsets) {
      final notificationId = generateNotificationId('maint_$itemId', offset);
      await _notificationsPlugin.cancel(notificationId);
    }
  }

  // ── Genel İptal Yardımcıları ──────────────────────────────────────────────

  /// Belirli bir ID'ye sahip tek bir bildirimi iptal eder.
  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  /// Cihazdaki tüm zamanlanmış bildirimleri iptal eder.
  Future<void> cancelAll() async {
    await _notificationsPlugin.cancelAll();
  }

  // ── ID & Tarih Yardımcıları ───────────────────────────────────────────────

  /// Bir ürün ID'si ve offset günü için benzersiz (unique), 31-bit pozitif integer ID türetir.
  static int generateNotificationId(String itemId, int offsetInDays) {
    final hash = itemId.hashCode ^ (offsetInDays * 10007);
    return hash.abs() % 0x7FFFFFFF;
  }

  /// Hedef tarihten [offsetDays] kadar önceki günün saat 09:00'unu zamanlama tarihi olarak hesaplar.
  /// Eğer hesaplanan tarih geçmişte kalmışsa `null` döner.
  tz.TZDateTime? _calculateScheduledDate(DateTime targetDate, int offsetDays) {
    final targetDay = targetDate.subtract(Duration(days: offsetDays));
    final scheduledDate = tz.TZDateTime(
      tz.local,
      targetDay.year,
      targetDay.month,
      targetDay.day,
      9, // Sabah 09:00'da bildirim gönder
      0,
    );

    final now = tz.TZDateTime.now(tz.local);
    if (scheduledDate.isBefore(now)) {
      return null; // Geçmiş tarihe bildirim kurulmaz
    }
    return scheduledDate;
  }

  /// İç metod: Zamanlanmış bildirimi kuar.
  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    required String channelId,
    required String channelName,
    required String channelDescription,
    String? payload,
  }) async {
    try {
      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelName,
            channelDescription: channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
    } catch (e) {
      debugPrint('Bildirim zamanlanırken hata ($id): $e');
    }
  }
}
