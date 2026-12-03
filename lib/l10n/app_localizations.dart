import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_az.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('az'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('pt'),
    Locale('tr'),
  ];

  /// No description provided for @appName.
  ///
  /// In tr, this message translates to:
  /// **'Ev Asistanı'**
  String get appName;

  /// No description provided for @languageSelection.
  ///
  /// In tr, this message translates to:
  /// **'Dil Seçimi'**
  String get languageSelection;

  /// No description provided for @languageSelectionSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama dilini değiştirin (Türkçe / English)'**
  String get languageSelectionSubtitle;

  /// No description provided for @currencySelection.
  ///
  /// In tr, this message translates to:
  /// **'Para Birimi'**
  String get currencySelection;

  /// No description provided for @currencySelectionSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ücret ve bütçe ekranlarında kullanılacak para birimini seçin'**
  String get currencySelectionSubtitle;

  /// No description provided for @preferencesAndSettings.
  ///
  /// In tr, this message translates to:
  /// **'Tercihler ve Ayarlar'**
  String get preferencesAndSettings;

  /// No description provided for @notificationSettings.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Ayarları'**
  String get notificationSettings;

  /// No description provided for @notificationSettingsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sistem bildirim ayarlarını yönetin'**
  String get notificationSettingsSubtitle;

  /// No description provided for @about.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında'**
  String get about;

  /// No description provided for @aboutSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev Asistanı v1.1.0 (Firebase Enabled)'**
  String get aboutSubtitle;

  /// No description provided for @developerLabel.
  ///
  /// In tr, this message translates to:
  /// **'Geliştirici: Samed Kalaycı'**
  String get developerLabel;

  /// No description provided for @aboutDescription.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama: Ev içi düzen ve ortak liste yönetimi uygulaması.'**
  String get aboutDescription;

  /// No description provided for @allRightsReserved.
  ///
  /// In tr, this message translates to:
  /// **'© 2026 Ev Asistanı. Tüm hakları saklıdır.'**
  String get allRightsReserved;

  /// No description provided for @privacyPolicy.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik Politikası ve Kullanım Koşulları'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yasal bilgilendirmeleri ve kullanım şartlarını inceleyin'**
  String get privacyPolicySubtitle;

  /// No description provided for @signOut.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get signOut;

  /// No description provided for @signOutSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınızdan güvenli bir şekilde çıkış yapın'**
  String get signOutSubtitle;

  /// No description provided for @deleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabımı Sil'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kalıcı olarak hesabınızı ve verilerinizi silin'**
  String get deleteAccountSubtitle;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @confirm.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get confirm;

  /// No description provided for @selectLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Dil Seçiniz'**
  String get selectLanguage;

  /// No description provided for @turkish.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe'**
  String get turkish;

  /// No description provided for @english.
  ///
  /// In tr, this message translates to:
  /// **'İngilizce'**
  String get english;

  /// No description provided for @german.
  ///
  /// In tr, this message translates to:
  /// **'Almanca'**
  String get german;

  /// No description provided for @spanish.
  ///
  /// In tr, this message translates to:
  /// **'İspanyolca'**
  String get spanish;

  /// No description provided for @french.
  ///
  /// In tr, this message translates to:
  /// **'Fransızca'**
  String get french;

  /// No description provided for @azerbaijani.
  ///
  /// In tr, this message translates to:
  /// **'Azerice'**
  String get azerbaijani;

  /// No description provided for @greek.
  ///
  /// In tr, this message translates to:
  /// **'Yunanca'**
  String get greek;

  /// No description provided for @portuguese.
  ///
  /// In tr, this message translates to:
  /// **'Portekizce'**
  String get portuguese;

  /// No description provided for @navHome.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get navHome;

  /// No description provided for @navInventory.
  ///
  /// In tr, this message translates to:
  /// **'Envanter'**
  String get navInventory;

  /// No description provided for @navShopping.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş'**
  String get navShopping;

  /// No description provided for @navFinance.
  ///
  /// In tr, this message translates to:
  /// **'Finans'**
  String get navFinance;

  /// No description provided for @navProfile.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @shoppingListTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş Listesi'**
  String get shoppingListTitle;

  /// No description provided for @toBuyTab.
  ///
  /// In tr, this message translates to:
  /// **'Alınacaklar'**
  String get toBuyTab;

  /// No description provided for @purchasedTab.
  ///
  /// In tr, this message translates to:
  /// **'Alınanlar'**
  String get purchasedTab;

  /// No description provided for @clearCompleted.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get clearCompleted;

  /// No description provided for @newProductHint.
  ///
  /// In tr, this message translates to:
  /// **'Yeni ürün ekle...'**
  String get newProductHint;

  /// No description provided for @itemsCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Ürün'**
  String itemsCount(int count);

  /// No description provided for @addShoppingItemTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş Listesine Ürün Ekle'**
  String get addShoppingItemTitle;

  /// No description provided for @productNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ürün Adı'**
  String get productNameLabel;

  /// No description provided for @productNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Süt, Ekmek, Yumurta...'**
  String get productNameHint;

  /// No description provided for @addToListBtn.
  ///
  /// In tr, this message translates to:
  /// **'Listeye Ekle'**
  String get addToListBtn;

  /// No description provided for @itemAddedToast.
  ///
  /// In tr, this message translates to:
  /// **'\"{name}\" alışveriş listesine eklendi! 🛒'**
  String itemAddedToast(String name);

  /// No description provided for @emptyShoppingList.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş listeniz boş.'**
  String get emptyShoppingList;

  /// No description provided for @financeOverviewTab.
  ///
  /// In tr, this message translates to:
  /// **'Genel Bakış'**
  String get financeOverviewTab;

  /// No description provided for @householdWalletTab.
  ///
  /// In tr, this message translates to:
  /// **'Ev Cüzdanı'**
  String get householdWalletTab;

  /// No description provided for @accountsTab.
  ///
  /// In tr, this message translates to:
  /// **'Hesaplar'**
  String get accountsTab;

  /// No description provided for @viewSummary.
  ///
  /// In tr, this message translates to:
  /// **'Özet Gör'**
  String get viewSummary;

  /// No description provided for @incomeExpenseBalance.
  ///
  /// In tr, this message translates to:
  /// **'Gelir/Gider Dengesi'**
  String get incomeExpenseBalance;

  /// No description provided for @totalIncome.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Gelir'**
  String get totalIncome;

  /// No description provided for @totalExpense.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Gider'**
  String get totalExpense;

  /// No description provided for @personalExpenses.
  ///
  /// In tr, this message translates to:
  /// **'Bireysel Harcamalar'**
  String get personalExpenses;

  /// No description provided for @noAccountYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz hesap eklenmedi.'**
  String get noAccountYet;

  /// No description provided for @paymentSchedule.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme Takvimi'**
  String get paymentSchedule;

  /// No description provided for @realizedPayments.
  ///
  /// In tr, this message translates to:
  /// **'Gerçekleşenler'**
  String get realizedPayments;

  /// No description provided for @accountScheduleHeader.
  ///
  /// In tr, this message translates to:
  /// **'Hesap / Takvim'**
  String get accountScheduleHeader;

  /// No description provided for @monthlyFreeBudget.
  ///
  /// In tr, this message translates to:
  /// **'Kalan Serbest Bütçe'**
  String get monthlyFreeBudget;

  /// No description provided for @quickAddExpense.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Gider Ekle'**
  String get quickAddExpense;

  /// No description provided for @greetingUser.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba, {name}'**
  String greetingUser(String name);

  /// No description provided for @quickAdd.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Ekle'**
  String get quickAdd;

  /// No description provided for @expiringSoonTitle.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma Tarihleri Yaklaşıyor'**
  String get expiringSoonTitle;

  /// No description provided for @warrantiesExpiringTitle.
  ///
  /// In tr, this message translates to:
  /// **'Garantisi Bitenler & Yaklaşanlar'**
  String get warrantiesExpiringTitle;

  /// No description provided for @shoppingSummaryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş Listesi Özet'**
  String get shoppingSummaryTitle;

  /// No description provided for @viewAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü Gör'**
  String get viewAll;

  /// No description provided for @urgentExpirationsCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Acil Ürün'**
  String urgentExpirationsCount(int count);

  /// No description provided for @urgentWarrantiesCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Acil Garanti'**
  String urgentWarrantiesCount(int count);

  /// No description provided for @inventoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev Envanteri'**
  String get inventoryTitle;

  /// No description provided for @expirationTab.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma'**
  String get expirationTab;

  /// No description provided for @warrantyTab.
  ///
  /// In tr, this message translates to:
  /// **'Garantiler'**
  String get warrantyTab;

  /// No description provided for @vaultTab.
  ///
  /// In tr, this message translates to:
  /// **'Ev Kasası'**
  String get vaultTab;

  /// No description provided for @addExpirationItem.
  ///
  /// In tr, this message translates to:
  /// **'Ürün Ekle'**
  String get addExpirationItem;

  /// No description provided for @addWarrantyItem.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Ekle'**
  String get addWarrantyItem;

  /// No description provided for @periodicMaintenance.
  ///
  /// In tr, this message translates to:
  /// **'Periyodik Bakım Takvimi'**
  String get periodicMaintenance;

  /// No description provided for @homeGuideWifi.
  ///
  /// In tr, this message translates to:
  /// **'Ev Rehberi & Wi-Fi'**
  String get homeGuideWifi;

  /// No description provided for @digitalVaultSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Evinizle ilgili tüm kritik belgeler, rehberler ve acil durum numaraları şifreli olarak güvenle saklanır.'**
  String get digitalVaultSubtitle;

  /// No description provided for @myHomeAndFamily.
  ///
  /// In tr, this message translates to:
  /// **'Evim & Aile Yönetimi'**
  String get myHomeAndFamily;

  /// No description provided for @inviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu'**
  String get inviteCode;

  /// No description provided for @familyMembers.
  ///
  /// In tr, this message translates to:
  /// **'Aile Üyeleri'**
  String get familyMembers;

  /// No description provided for @proMember.
  ///
  /// In tr, this message translates to:
  /// **'PRO Üye'**
  String get proMember;

  /// No description provided for @proHouseOwner.
  ///
  /// In tr, this message translates to:
  /// **'PRO Ev Sahibi'**
  String get proHouseOwner;

  /// No description provided for @houseOwner.
  ///
  /// In tr, this message translates to:
  /// **'Ev Sahibi'**
  String get houseOwner;

  /// No description provided for @legalSection.
  ///
  /// In tr, this message translates to:
  /// **'Yasal'**
  String get legalSection;

  /// No description provided for @legalAndInfo.
  ///
  /// In tr, this message translates to:
  /// **'Yasal ve Bilgi'**
  String get legalAndInfo;

  /// No description provided for @accountActions.
  ///
  /// In tr, this message translates to:
  /// **'Hesap İşlemleri'**
  String get accountActions;

  /// No description provided for @removeAdsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamları Kaldır (Ad-Free)'**
  String get removeAdsTitle;

  /// No description provided for @memberCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Üye'**
  String memberCount(int count);

  /// No description provided for @removeAdsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm aileniz için geçiş reklamlarını kaldırın.'**
  String get removeAdsSubtitle;

  /// No description provided for @removeAdsActive.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Sürüm Aktif ✅'**
  String get removeAdsActive;

  /// No description provided for @specialPriceOffer.
  ///
  /// In tr, this message translates to:
  /// **'Özel Fiyat! Sadece bir kahve fiyatına.'**
  String get specialPriceOffer;

  /// No description provided for @buyNow.
  ///
  /// In tr, this message translates to:
  /// **'Satın Al'**
  String get buyNow;

  /// No description provided for @restorePurchases.
  ///
  /// In tr, this message translates to:
  /// **'Satın Alımları Geri Yükle'**
  String get restorePurchases;

  /// No description provided for @introPopupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev Asistanı\'nı Reklamsız Kullanın!'**
  String get introPopupTitle;

  /// No description provided for @introPopupDesc.
  ///
  /// In tr, this message translates to:
  /// **'Çok uygun fiyata tek seferlik ödeme yaparak tüm reklamları kalıcı olarak kaldırabilirsiniz.'**
  String get introPopupDesc;

  /// No description provided for @skipForNow.
  ///
  /// In tr, this message translates to:
  /// **'Şimdilik Geç'**
  String get skipForNow;

  /// No description provided for @shoppingListSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Alınacak ve alınan ürünleri kolayca takip edin.'**
  String get shoppingListSubtitle;

  /// No description provided for @clearCompletedConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alınanları Temizle'**
  String get clearCompletedConfirmTitle;

  /// No description provided for @clearCompletedConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'Alınan tüm ürünler listeden kaldırılacak. Devam et?'**
  String get clearCompletedConfirmDesc;

  /// No description provided for @emptyShoppingListDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ekmek, süt, meyve gibi ihtiyacınız olan ürünleri yukarıdaki alandan ekleyebilirsiniz.'**
  String get emptyShoppingListDesc;

  /// No description provided for @allPurchasedMessage.
  ///
  /// In tr, this message translates to:
  /// **'Tüm ürünler alındı! 🎉'**
  String get allPurchasedMessage;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @accountTypeCash.
  ///
  /// In tr, this message translates to:
  /// **'Nakit'**
  String get accountTypeCash;

  /// No description provided for @accountTypeBank.
  ///
  /// In tr, this message translates to:
  /// **'Banka'**
  String get accountTypeBank;

  /// No description provided for @accountTypeCreditCard.
  ///
  /// In tr, this message translates to:
  /// **'Kredi Kartı'**
  String get accountTypeCreditCard;

  /// No description provided for @accountTypeDebtCredit.
  ///
  /// In tr, this message translates to:
  /// **'Cari (Borç/Alacak)'**
  String get accountTypeDebtCredit;

  /// No description provided for @statementCutoff.
  ///
  /// In tr, this message translates to:
  /// **'Fatura kesim: {day}'**
  String statementCutoff(String day);

  /// No description provided for @planBudget.
  ///
  /// In tr, this message translates to:
  /// **'Bütçeni Planla'**
  String get planBudget;

  /// No description provided for @categoryBudgets.
  ///
  /// In tr, this message translates to:
  /// **'Kategori Bütçeleri'**
  String get categoryBudgets;

  /// No description provided for @noBudgetsSet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir bütçe hedefi belirlemediniz. \"Bütçeni Planla\" butonuna tıklayarak başlayın.'**
  String get noBudgetsSet;

  /// No description provided for @limitExceeded.
  ///
  /// In tr, this message translates to:
  /// **'Limit aşıldı!'**
  String get limitExceeded;

  /// No description provided for @noExpensesPeriod.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem hiç harcama yok.'**
  String get noExpensesPeriod;

  /// No description provided for @expenseHistory.
  ///
  /// In tr, this message translates to:
  /// **'Harcama Geçmişi'**
  String get expenseHistory;

  /// No description provided for @noRecordsFound.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt bulunmuyor.'**
  String get noRecordsFound;

  /// No description provided for @financeManagementPro.
  ///
  /// In tr, this message translates to:
  /// **'Finans Yönetimi PRO'**
  String get financeManagementPro;

  /// No description provided for @financeProDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ailenizin tüm gelir, gider, banka hesapları, ödeme takvimi ve nakit akışını kontrol etmek için PRO üyeliğe yükseltin.'**
  String get financeProDesc;

  /// No description provided for @expirationTitle.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma Tarihleri'**
  String get expirationTitle;

  /// No description provided for @freshnessSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Envanterinizdeki ürünlerin tazelik durumunu takip edin.'**
  String get freshnessSubtitle;

  /// No description provided for @searchProductLocationHint.
  ///
  /// In tr, this message translates to:
  /// **'Ürün adı veya konum ara...'**
  String get searchProductLocationHint;

  /// No description provided for @clearExpired.
  ///
  /// In tr, this message translates to:
  /// **'Süresi Dolanları Temizle'**
  String get clearExpired;

  /// No description provided for @noProductsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz Ürün Yok'**
  String get noProductsYet;

  /// No description provided for @noProductsFound.
  ///
  /// In tr, this message translates to:
  /// **'Ürün Bulunamadı'**
  String get noProductsFound;

  /// No description provided for @addFirstProductDesc.
  ///
  /// In tr, this message translates to:
  /// **'İlk ürününüzü eklemek için \"Ürün Ekle\" butonuna basın.'**
  String get addFirstProductDesc;

  /// No description provided for @noMatchingProductsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Arama veya filtreleme kriterlerinize uygun ürün bulunmuyor.'**
  String get noMatchingProductsDesc;

  /// No description provided for @clearFilters.
  ///
  /// In tr, this message translates to:
  /// **'Filtreleri Temizle'**
  String get clearFilters;

  /// No description provided for @expirationDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma'**
  String get expirationDateLabel;

  /// No description provided for @trashAndShopping.
  ///
  /// In tr, this message translates to:
  /// **'Çöpe At & Alışverişe Ekle'**
  String get trashAndShopping;

  /// No description provided for @warrantyTrackingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Takibi'**
  String get warrantyTrackingTitle;

  /// No description provided for @warrantySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Cihazlarınızın ve eşyalarınızın garanti sürelerini takip edin.'**
  String get warrantySubtitle;

  /// No description provided for @searchDeviceBrandHint.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz, marka veya mağaza ara...'**
  String get searchDeviceBrandHint;

  /// No description provided for @noWarrantyRecordsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz Garanti Kaydı Yok'**
  String get noWarrantyRecordsYet;

  /// No description provided for @noWarrantyRecordsFound.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Kaydı Bulunamadı'**
  String get noWarrantyRecordsFound;

  /// No description provided for @addFirstWarrantyDesc.
  ///
  /// In tr, this message translates to:
  /// **'İlk garanti kaydınızı eklemek için \"Garanti Ekle\" butonuna basın.'**
  String get addFirstWarrantyDesc;

  /// No description provided for @noMatchingWarrantiesDesc.
  ///
  /// In tr, this message translates to:
  /// **'Arama veya filtreleme kriterlerinize uygun kayıt bulunmuyor.'**
  String get noMatchingWarrantiesDesc;

  /// No description provided for @documentsAndWarranties.
  ///
  /// In tr, this message translates to:
  /// **'Belgeler & Garantiler'**
  String get documentsAndWarranties;

  /// No description provided for @serviceAndEmergencyNumbers.
  ///
  /// In tr, this message translates to:
  /// **'Servis & Acil Numaralar'**
  String get serviceAndEmergencyNumbers;

  /// No description provided for @uploadDocument.
  ///
  /// In tr, this message translates to:
  /// **'Belge Yükle'**
  String get uploadDocument;

  /// No description provided for @noDocumentsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Belge Bulunmuyor'**
  String get noDocumentsTitle;

  /// No description provided for @noDocumentsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Tapu, sigorta poliçesi veya önemli evraklarınızı Dijital Ev Kasası\'na güvenle kaydedin.'**
  String get noDocumentsDesc;

  /// No description provided for @uploadFirstDocument.
  ///
  /// In tr, this message translates to:
  /// **'İlk Belgeyi Yükle'**
  String get uploadFirstDocument;

  /// No description provided for @addNumber.
  ///
  /// In tr, this message translates to:
  /// **'Numara Ekle'**
  String get addNumber;

  /// No description provided for @noEmergencyContactsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı Numara Bulunmuyor'**
  String get noEmergencyContactsTitle;

  /// No description provided for @noEmergencyContactsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Elektrikçi, tesisatçı veya acil durum kişilerini ekleyerek tek tıkla arama yapın.'**
  String get noEmergencyContactsDesc;

  /// No description provided for @addFirstNumber.
  ///
  /// In tr, this message translates to:
  /// **'İlk Numarayı Ekle'**
  String get addFirstNumber;

  /// No description provided for @call.
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get call;

  /// No description provided for @copy.
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get copy;

  /// No description provided for @newMaintenanceTask.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Periyodik Bakım Görevi'**
  String get newMaintenanceTask;

  /// No description provided for @maintenanceTitleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bakım Adı'**
  String get maintenanceTitleLabel;

  /// No description provided for @maintenanceTitleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Kombi Yıllık Bakım, Klima Filtre Temizliği'**
  String get maintenanceTitleHint;

  /// No description provided for @descriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama / Detaylar'**
  String get descriptionLabel;

  /// No description provided for @descriptionHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Filtreler yıkanacak, servis çağrılacak.'**
  String get descriptionHint;

  /// No description provided for @scheduledDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Planlanan Bakım Tarihi'**
  String get scheduledDateLabel;

  /// No description provided for @saveTask.
  ///
  /// In tr, this message translates to:
  /// **'Görevi Kaydet'**
  String get saveTask;

  /// No description provided for @addHomeInfo.
  ///
  /// In tr, this message translates to:
  /// **'+ Ev Bilgisi Ekle'**
  String get addHomeInfo;

  /// No description provided for @noGuideTitle.
  ///
  /// In tr, this message translates to:
  /// **'Rehber Bilgisi Bulunmuyor'**
  String get noGuideTitle;

  /// No description provided for @noGuideDesc.
  ///
  /// In tr, this message translates to:
  /// **'Wi-Fi şifresi, abonelik numaraları veya vanaların yerini ekleyerek ev halkı ile anlık paylaşın.'**
  String get noGuideDesc;

  /// No description provided for @deleteItem.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get deleteItem;

  /// No description provided for @deleteConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'adlı kayıt kalıcı olarak silinecek.'**
  String get deleteConfirmDesc;

  /// No description provided for @addWarranty.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Ekle'**
  String get addWarranty;

  /// No description provided for @addMaintenanceTask.
  ///
  /// In tr, this message translates to:
  /// **'Bakım Ekle'**
  String get addMaintenanceTask;

  /// No description provided for @noMaintenanceTasksTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bakım Görevi Bulunmuyor'**
  String get noMaintenanceTasksTitle;

  /// No description provided for @noMaintenanceTasksDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kombi bakımı, baca temizliği veya filtre değişimlerini ekleyerek zamanı gelince hatırlatma alın.'**
  String get noMaintenanceTasksDesc;

  /// No description provided for @addFirstMaintenanceTask.
  ///
  /// In tr, this message translates to:
  /// **'İlk Bakım Görevini Ekle'**
  String get addFirstMaintenanceTask;

  /// No description provided for @consentByContinuing.
  ///
  /// In tr, this message translates to:
  /// **'Devam ederek '**
  String get consentByContinuing;

  /// No description provided for @consentTermsAndPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Koşulları ve Gizlilik Politikası'**
  String get consentTermsAndPrivacy;

  /// No description provided for @consentAcceptSuffix.
  ///
  /// In tr, this message translates to:
  /// **'\'nı kabul etmiş olursunuz.'**
  String get consentAcceptSuffix;

  /// No description provided for @registerConsentPrefix.
  ///
  /// In tr, this message translates to:
  /// **''**
  String get registerConsentPrefix;

  /// No description provided for @registerConsentSuffix.
  ///
  /// In tr, this message translates to:
  /// **'\'nı okudum, kabul ediyorum.'**
  String get registerConsentSuffix;

  /// No description provided for @registerConsentError.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için şartları kabul etmelisiniz.'**
  String get registerConsentError;

  /// No description provided for @addProduct.
  ///
  /// In tr, this message translates to:
  /// **'Ürün Ekle'**
  String get addProduct;

  /// No description provided for @perMonthSuffix.
  ///
  /// In tr, this message translates to:
  /// **'/ bu ay'**
  String get perMonthSuffix;

  /// No description provided for @freeBudgetDescription.
  ///
  /// In tr, this message translates to:
  /// **'Aylık net gelirden sabit giderler düşüldükten sonra kalan tutar.'**
  String get freeBudgetDescription;

  /// No description provided for @viewDetails.
  ///
  /// In tr, this message translates to:
  /// **'İncele'**
  String get viewDetails;

  /// No description provided for @everythingLooksGood.
  ///
  /// In tr, this message translates to:
  /// **'Evindeki her şey yolunda görünüyor.'**
  String get everythingLooksGood;

  /// No description provided for @statusAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get statusAll;

  /// No description provided for @statusExpiredChip.
  ///
  /// In tr, this message translates to:
  /// **'Süresi Dolanlar'**
  String get statusExpiredChip;

  /// No description provided for @statusCriticalChip.
  ///
  /// In tr, this message translates to:
  /// **'Kritik'**
  String get statusCriticalChip;

  /// No description provided for @statusUpcomingChip.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşanlar'**
  String get statusUpcomingChip;

  /// No description provided for @statusSafeChip.
  ///
  /// In tr, this message translates to:
  /// **'Güvenli'**
  String get statusSafeChip;

  /// No description provided for @statusExpired.
  ///
  /// In tr, this message translates to:
  /// **'Tarihi Geçti'**
  String get statusExpired;

  /// No description provided for @statusToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün Son'**
  String get statusToday;

  /// No description provided for @daysLeft.
  ///
  /// In tr, this message translates to:
  /// **'{count} Gün Kaldı'**
  String daysLeft(int count);

  /// No description provided for @budgetPlanDescription.
  ///
  /// In tr, this message translates to:
  /// **'Aylık harcama hedeflerinizi belirleyin. İstemediğiniz kategorileri boş bırakabilirsiniz.'**
  String get budgetPlanDescription;

  /// No description provided for @categoryDiningOut.
  ///
  /// In tr, this message translates to:
  /// **'Yeme / İçme'**
  String get categoryDiningOut;

  /// No description provided for @categoryKitchenGrocery.
  ///
  /// In tr, this message translates to:
  /// **'Mutfak & Market'**
  String get categoryKitchenGrocery;

  /// No description provided for @categoryHomeBills.
  ///
  /// In tr, this message translates to:
  /// **'Ev & Faturalar'**
  String get categoryHomeBills;

  /// No description provided for @categoryShoppingPersonal.
  ///
  /// In tr, this message translates to:
  /// **'Alışveriş & Kişisel'**
  String get categoryShoppingPersonal;

  /// No description provided for @categoryTransport.
  ///
  /// In tr, this message translates to:
  /// **'Ulaşım'**
  String get categoryTransport;

  /// No description provided for @categoryEntertainmentSubscriptions.
  ///
  /// In tr, this message translates to:
  /// **'Eğlence & Abonelikler'**
  String get categoryEntertainmentSubscriptions;

  /// No description provided for @categoryOther.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get categoryOther;

  /// No description provided for @saveBudgets.
  ///
  /// In tr, this message translates to:
  /// **'Hedefleri Kaydet'**
  String get saveBudgets;

  /// No description provided for @limitAmountHint.
  ///
  /// In tr, this message translates to:
  /// **'Limit (₺)'**
  String get limitAmountHint;

  /// No description provided for @financialStatus.
  ///
  /// In tr, this message translates to:
  /// **'Finansal Durum'**
  String get financialStatus;

  /// No description provided for @periodYearly.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık'**
  String get periodYearly;

  /// No description provided for @periodMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Aylık'**
  String get periodMonthly;

  /// No description provided for @periodWeekly.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık'**
  String get periodWeekly;

  /// No description provided for @periodDaily.
  ///
  /// In tr, this message translates to:
  /// **'Günlük'**
  String get periodDaily;

  /// No description provided for @netStatus.
  ///
  /// In tr, this message translates to:
  /// **'Net Durum'**
  String get netStatus;

  /// No description provided for @yearlyNetStatus.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık Net Durum'**
  String get yearlyNetStatus;

  /// No description provided for @monthlyNetStatus.
  ///
  /// In tr, this message translates to:
  /// **'Aylık Net Durum'**
  String get monthlyNetStatus;

  /// No description provided for @weeklyNetStatus.
  ///
  /// In tr, this message translates to:
  /// **'Haftalık Net Durum'**
  String get weeklyNetStatus;

  /// No description provided for @dailyNetStatus.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Net Durum'**
  String get dailyNetStatus;

  /// No description provided for @upcomingPendingTransactions.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan Bekleyen İşlemler'**
  String get upcomingPendingTransactions;

  /// No description provided for @recentTransactions.
  ///
  /// In tr, this message translates to:
  /// **'Son İşlemler'**
  String get recentTransactions;

  /// No description provided for @futureIncome.
  ///
  /// In tr, this message translates to:
  /// **'Gelecek Gelir'**
  String get futureIncome;

  /// No description provided for @upcomingPayment.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan Ödeme'**
  String get upcomingPayment;

  /// No description provided for @noTransactionsPeriod.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönemde gerçekleşen işlem yok.'**
  String get noTransactionsPeriod;

  /// No description provided for @budgetPlanUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Bütçe hedefleri güncellendi!'**
  String get budgetPlanUpdated;

  /// No description provided for @linkAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınızı Bağlayın'**
  String get linkAccountTitle;

  /// No description provided for @guestModeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Misafir modundasınız. Verilerinizi kaybetmeden hesabınızı kalıcı yapın.'**
  String get guestModeDesc;

  /// No description provided for @guestModeBottomSheetDesc.
  ///
  /// In tr, this message translates to:
  /// **'Misafir modundasınız. Verilerinizi kaybetmemek için bir giriş yöntemi seçerek kalıcı bir hesap oluşturun.'**
  String get guestModeBottomSheetDesc;

  /// No description provided for @connectionOptions.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı Seçenekleri'**
  String get connectionOptions;

  /// No description provided for @userRoleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcı'**
  String get userRoleLabel;

  /// No description provided for @anonymousSession.
  ///
  /// In tr, this message translates to:
  /// **'Anonim Oturum'**
  String get anonymousSession;

  /// No description provided for @notMemberOfFamilyYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz Bir Aileye Bağlı Değilsiniz'**
  String get notMemberOfFamilyYet;

  /// No description provided for @notMemberOfHomeYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz Bir Eve Dahil Değilsiniz'**
  String get notMemberOfHomeYet;

  /// No description provided for @noHomeSyncDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ortak ürün ve alışveriş listesi senkronizasyonu için bir ev oluşturun veya var olan bir eve davet kodu ile katılın.'**
  String get noHomeSyncDesc;

  /// No description provided for @createHome.
  ///
  /// In tr, this message translates to:
  /// **'Ev Oluştur'**
  String get createHome;

  /// No description provided for @enterCode.
  ///
  /// In tr, this message translates to:
  /// **'Kodu Gir'**
  String get enterCode;

  /// No description provided for @createOrJoinHome.
  ///
  /// In tr, this message translates to:
  /// **'Ev Oluştur veya Katıl'**
  String get createOrJoinHome;

  /// No description provided for @createNewHomeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Ev / Aile Oluştur'**
  String get createNewHomeTitle;

  /// No description provided for @createNewHomeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Evinize bir isim verin. 1 kısa reklam izleyerek evinizi ücretsiz oluşturabilirsiniz.'**
  String get createNewHomeDesc;

  /// No description provided for @homeNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ev / Aile Adı'**
  String get homeNameLabel;

  /// No description provided for @homeNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Yılmaz Ailesi'**
  String get homeNameHint;

  /// No description provided for @homeNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Ev adı zorunludur.'**
  String get homeNameRequired;

  /// No description provided for @roleInHomeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Evdeki Rolünüz'**
  String get roleInHomeLabel;

  /// No description provided for @roleHouseOwner.
  ///
  /// In tr, this message translates to:
  /// **'👑 Ev Sahibi'**
  String get roleHouseOwner;

  /// No description provided for @roleMother.
  ///
  /// In tr, this message translates to:
  /// **'👨‍👩‍👧 Anne'**
  String get roleMother;

  /// No description provided for @roleFather.
  ///
  /// In tr, this message translates to:
  /// **'👨‍👩‍👦 Baba'**
  String get roleFather;

  /// No description provided for @roleChild.
  ///
  /// In tr, this message translates to:
  /// **'👶 Çocuk'**
  String get roleChild;

  /// No description provided for @roleRoommate.
  ///
  /// In tr, this message translates to:
  /// **'🏠 Ev Arkadaşı'**
  String get roleRoommate;

  /// No description provided for @roleOtherResident.
  ///
  /// In tr, this message translates to:
  /// **'🐾 Diğer/Ev Sakini'**
  String get roleOtherResident;

  /// No description provided for @noUpcomingExpirationsMessage.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan son kullanma tarihi bulunan ürün yok. 👍'**
  String get noUpcomingExpirationsMessage;

  /// No description provided for @expirationProductItem.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma Tarihli Ürün'**
  String get expirationProductItem;

  /// No description provided for @expirationProductSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Buzdolabı veya kilerdeki gıda/ilaç takibi'**
  String get expirationProductSubtitle;

  /// No description provided for @warrantyDocumentItem.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Belgesi / Evrak Ekle'**
  String get warrantyDocumentItem;

  /// No description provided for @warrantyDocumentSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ürün garanti belgeleri ve cihaz evrakları'**
  String get warrantyDocumentSubtitle;

  /// No description provided for @enterQuickExpense.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Harcama Gir'**
  String get enterQuickExpense;

  /// No description provided for @amountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get amountLabel;

  /// No description provided for @amountRequired.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen tutar girin'**
  String get amountRequired;

  /// No description provided for @validAmountRequired.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir tutar girin'**
  String get validAmountRequired;

  /// No description provided for @shortDescriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kısa Açıklama'**
  String get shortDescriptionLabel;

  /// No description provided for @shortDescriptionHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Kahve, Market vs.'**
  String get shortDescriptionHint;

  /// No description provided for @descriptionRequired.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama girin'**
  String get descriptionRequired;

  /// No description provided for @categoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get categoryLabel;

  /// No description provided for @addToPaymentSchedule.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme Takvimine Ekle'**
  String get addToPaymentSchedule;

  /// No description provided for @editPaymentSchedule.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme Takvimini Düzenle'**
  String get editPaymentSchedule;

  /// No description provided for @billExpenseOption.
  ///
  /// In tr, this message translates to:
  /// **'Fatura / Gider'**
  String get billExpenseOption;

  /// No description provided for @incomeCollectionOption.
  ///
  /// In tr, this message translates to:
  /// **'Tahsilat / Gelir'**
  String get incomeCollectionOption;

  /// No description provided for @scheduleTitleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Başlık (örn: Elektrik Faturası, Kira)'**
  String get scheduleTitleLabel;

  /// No description provided for @titleRequired.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen başlık girin'**
  String get titleRequired;

  /// No description provided for @dateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tarih'**
  String get dateLabel;

  /// No description provided for @bankAccountNameOptional.
  ///
  /// In tr, this message translates to:
  /// **'İlgili Banka / Hesap Adı (Opsiyonel)'**
  String get bankAccountNameOptional;

  /// No description provided for @markAsPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi Olarak İşaretle'**
  String get markAsPaid;

  /// No description provided for @repeatMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Aylık Tekrarlansın'**
  String get repeatMonthly;

  /// No description provided for @oneTimePaymentNotice.
  ///
  /// In tr, this message translates to:
  /// **'Tek seferlik ödeme.'**
  String get oneTimePaymentNotice;

  /// No description provided for @addToScheduleBtn.
  ///
  /// In tr, this message translates to:
  /// **'Takvime Ekle'**
  String get addToScheduleBtn;

  /// No description provided for @addNewDocumentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Belge / Evrak Ekle'**
  String get addNewDocumentTitle;

  /// No description provided for @editDocumentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Belgeyi Düzenle'**
  String get editDocumentTitle;

  /// No description provided for @documentTitleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Belge Başlığı'**
  String get documentTitleLabel;

  /// No description provided for @documentTitleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Tapu Senedi, Kira Sözleşmesi'**
  String get documentTitleHint;

  /// No description provided for @notesDescriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama / Notlar'**
  String get notesDescriptionLabel;

  /// No description provided for @notesDescriptionHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Dosya dolabında 2. gözde saklanıyor.'**
  String get notesDescriptionHint;

  /// No description provided for @addFileImage.
  ///
  /// In tr, this message translates to:
  /// **'Dosya / Görsel Ekle'**
  String get addFileImage;

  /// No description provided for @selectPhotoDocument.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf / Belge Seç'**
  String get selectPhotoDocument;

  /// No description provided for @saveDocumentBtn.
  ///
  /// In tr, this message translates to:
  /// **'Belgeyi Kaydet'**
  String get saveDocumentBtn;

  /// No description provided for @addNewContactTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni İletişim / Servis Numarası Ekle'**
  String get addNewContactTitle;

  /// No description provided for @editContactTitle.
  ///
  /// In tr, this message translates to:
  /// **'Numarayı Düzenle'**
  String get editContactTitle;

  /// No description provided for @namePersonLabel.
  ///
  /// In tr, this message translates to:
  /// **'İsim / Kişi Adı'**
  String get namePersonLabel;

  /// No description provided for @namePersonHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Tesisatçı Ahmet Usta, Site Yönetimi'**
  String get namePersonHint;

  /// No description provided for @titleCategoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Unvan / Kategori'**
  String get titleCategoryLabel;

  /// No description provided for @titleCategoryHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Su Tesisatı, Elektrik, Çilingir, Yönetim'**
  String get titleCategoryHint;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In tr, this message translates to:
  /// **'Telefon Numarası'**
  String get phoneNumberLabel;

  /// No description provided for @phoneNumberHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: 0555 123 45 67'**
  String get phoneNumberHint;

  /// No description provided for @saveNumberBtn.
  ///
  /// In tr, this message translates to:
  /// **'Numarayı Kaydet'**
  String get saveNumberBtn;

  /// No description provided for @summary.
  ///
  /// In tr, this message translates to:
  /// **'Özet'**
  String get summary;

  /// No description provided for @creditCardExpenses.
  ///
  /// In tr, this message translates to:
  /// **'Kart Harcamaları'**
  String get creditCardExpenses;

  /// No description provided for @cashExpenses.
  ///
  /// In tr, this message translates to:
  /// **'Nakit Harcamaları'**
  String get cashExpenses;

  /// No description provided for @quickExpenses.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Harcamalar'**
  String get quickExpenses;

  /// No description provided for @pleaseSelectDocumentOrPhoto.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen bir belge veya fotoğraf seçin.'**
  String get pleaseSelectDocumentOrPhoto;

  /// No description provided for @editWarranty.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Kaydını Düzenle'**
  String get editWarranty;

  /// No description provided for @productDeviceName.
  ///
  /// In tr, this message translates to:
  /// **'Ürün / Cihaz Adı'**
  String get productDeviceName;

  /// No description provided for @productDeviceNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Buzdolabı, Laptop...'**
  String get productDeviceNameHint;

  /// No description provided for @brand.
  ///
  /// In tr, this message translates to:
  /// **'Marka'**
  String get brand;

  /// No description provided for @brandHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Samsung, Apple...'**
  String get brandHint;

  /// No description provided for @store.
  ///
  /// In tr, this message translates to:
  /// **'Satın Alınan Mağaza'**
  String get store;

  /// No description provided for @storeHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: MediaMarkt, Trendyol...'**
  String get storeHint;

  /// No description provided for @purchaseDate.
  ///
  /// In tr, this message translates to:
  /// **'Alış Tarihi'**
  String get purchaseDate;

  /// No description provided for @warrantyEndDate.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Bitiş Tarihi'**
  String get warrantyEndDate;

  /// No description provided for @hasInvoice.
  ///
  /// In tr, this message translates to:
  /// **'Fatura / Belge Mevcut'**
  String get hasInvoice;

  /// No description provided for @icon.
  ///
  /// In tr, this message translates to:
  /// **'İkon'**
  String get icon;

  /// No description provided for @optionalNotes.
  ///
  /// In tr, this message translates to:
  /// **'Notlar (İsteğe Bağlı)'**
  String get optionalNotes;

  /// No description provided for @optionalNotesHint.
  ///
  /// In tr, this message translates to:
  /// **'Ek bilgi...'**
  String get optionalNotesHint;

  /// No description provided for @invoiceNumberOptional.
  ///
  /// In tr, this message translates to:
  /// **'Fatura Numarası (İsteğe Bağlı)'**
  String get invoiceNumberOptional;

  /// No description provided for @invoiceNumberHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: AMZ-2024-12345'**
  String get invoiceNumberHint;

  /// No description provided for @changeInvoiceFile.
  ///
  /// In tr, this message translates to:
  /// **'Fatura Dosyasını Değiştir'**
  String get changeInvoiceFile;

  /// No description provided for @uploadInvoiceFile.
  ///
  /// In tr, this message translates to:
  /// **'📸 Fatura Görseli / PDF Yükle'**
  String get uploadInvoiceFile;

  /// No description provided for @saveChanges.
  ///
  /// In tr, this message translates to:
  /// **'Değişiklikleri Kaydet'**
  String get saveChanges;

  /// No description provided for @productNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Ürün adı zorunludur.'**
  String get productNameRequired;

  /// No description provided for @brandRequired.
  ///
  /// In tr, this message translates to:
  /// **'Marka zorunludur.'**
  String get brandRequired;

  /// No description provided for @storeRequired.
  ///
  /// In tr, this message translates to:
  /// **'Mağaza adı zorunludur.'**
  String get storeRequired;

  /// No description provided for @selectPurchaseDateWarning.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen alış tarihini seçin.'**
  String get selectPurchaseDateWarning;

  /// No description provided for @selectWarrantyEndDateWarning.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen garanti bitiş tarihini seçin.'**
  String get selectWarrantyEndDateWarning;

  /// No description provided for @selectDateHint.
  ///
  /// In tr, this message translates to:
  /// **'Tarih Seçiniz'**
  String get selectDateHint;

  /// No description provided for @addNewHomeInfo.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Ev Bilgisi Ekle'**
  String get addNewHomeInfo;

  /// No description provided for @editHomeInfo.
  ///
  /// In tr, this message translates to:
  /// **'Ev Bilgisini Düzenle'**
  String get editHomeInfo;

  /// No description provided for @categorySelection.
  ///
  /// In tr, this message translates to:
  /// **'Kategori Seçimi'**
  String get categorySelection;

  /// No description provided for @guideTitle.
  ///
  /// In tr, this message translates to:
  /// **'Rehber Başlığı'**
  String get guideTitle;

  /// No description provided for @guideTitleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Doğalgaz Aboneliği, Su Vanası, Wi-Fi Şifresi'**
  String get guideTitleHint;

  /// No description provided for @importantValueLabel.
  ///
  /// In tr, this message translates to:
  /// **'Önemli Bilgi / Değer (Tek Tıkla Kopyalanabilir)'**
  String get importantValueLabel;

  /// No description provided for @importantValueHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Abone No: 123456, Şifre: xyz123, Mavi Vana'**
  String get importantValueHint;

  /// No description provided for @detailedNotesLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama / Detaylı Not'**
  String get detailedNotesLabel;

  /// No description provided for @detailedNotesHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Sayaç balkondaki dolabın sağ iç kısmındadır.'**
  String get detailedNotesHint;

  /// No description provided for @updateInfoBtn.
  ///
  /// In tr, this message translates to:
  /// **'Bilgiyi Güncelle'**
  String get updateInfoBtn;

  /// No description provided for @categoryWifi.
  ///
  /// In tr, this message translates to:
  /// **'📶 Wi-Fi & Ağ'**
  String get categoryWifi;

  /// No description provided for @categoryInstallation.
  ///
  /// In tr, this message translates to:
  /// **'⚡ Tesisat & Abonelik'**
  String get categoryInstallation;

  /// No description provided for @categoryPasswords.
  ///
  /// In tr, this message translates to:
  /// **'🔑 Şifre & Kodlar'**
  String get categoryPasswords;

  /// No description provided for @categoryGeneralHome.
  ///
  /// In tr, this message translates to:
  /// **'ℹ️ Genel Ev Bilgisi'**
  String get categoryGeneralHome;

  /// No description provided for @themeSelection.
  ///
  /// In tr, this message translates to:
  /// **'Tema Seçimi'**
  String get themeSelection;

  /// No description provided for @themeSelectionSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama görünümünü seçin (Sistem / Açık / Koyu)'**
  String get themeSelectionSubtitle;

  /// No description provided for @themeSystem.
  ///
  /// In tr, this message translates to:
  /// **'Sistem (Varsayılan)'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In tr, this message translates to:
  /// **'Açık Tema'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In tr, this message translates to:
  /// **'Koyu Tema'**
  String get themeDark;

  /// No description provided for @editHomeNameTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev Adını Düzenle'**
  String get editHomeNameTitle;

  /// No description provided for @editHomeNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ev Adı'**
  String get editHomeNameLabel;

  /// No description provided for @editHomeNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Kalaycı Home, Güneş Apt. No:4'**
  String get editHomeNameHint;

  /// No description provided for @homeNameUpdatedToast.
  ///
  /// In tr, this message translates to:
  /// **'Ev adı başarıyla güncellendi! 🏠'**
  String get homeNameUpdatedToast;

  /// No description provided for @customRoleOption.
  ///
  /// In tr, this message translates to:
  /// **'✏️ Özel Rol...'**
  String get customRoleOption;

  /// No description provided for @customRoleHint.
  ///
  /// In tr, this message translates to:
  /// **'Rol adını yazın (örn. Amca, Misafir)...'**
  String get customRoleHint;

  /// No description provided for @aboutDeveloper.
  ///
  /// In tr, this message translates to:
  /// **'Geliştirici: Samed Kalaycı'**
  String get aboutDeveloper;

  /// No description provided for @aboutCopyright.
  ///
  /// In tr, this message translates to:
  /// **'© 2026 Ev Asistanı. Tüm hakları saklıdır.'**
  String get aboutCopyright;

  /// No description provided for @addShoppingItemSub.
  ///
  /// In tr, this message translates to:
  /// **'Eksilen gıda, temizlik ve ev ihtiyaçları'**
  String get addShoppingItemSub;

  /// No description provided for @guestLoginSuccess.
  ///
  /// In tr, this message translates to:
  /// **'Misafir oturumu ile giriş yapıldı. 👋'**
  String get guestLoginSuccess;

  /// No description provided for @guestLoginFailed.
  ///
  /// In tr, this message translates to:
  /// **'Misafir girişi başarısız: {error}'**
  String guestLoginFailed(String error);

  /// No description provided for @noUpcomingWarranties.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan garanti bitişi bulunmuyor. 👍'**
  String get noUpcomingWarranties;

  /// No description provided for @noUpcomingPayments.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan ödeme bulunmuyor. 👍'**
  String get noUpcomingPayments;

  /// No description provided for @editProduct.
  ///
  /// In tr, this message translates to:
  /// **'Ürünü Düzenle'**
  String get editProduct;

  /// No description provided for @locationLabel.
  ///
  /// In tr, this message translates to:
  /// **'Konum'**
  String get locationLabel;

  /// No description provided for @locationHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Buzdolabı, Kiler...'**
  String get locationHint;

  /// No description provided for @locationRequired.
  ///
  /// In tr, this message translates to:
  /// **'Konum zorunludur.'**
  String get locationRequired;

  /// No description provided for @additionalNotesHint.
  ///
  /// In tr, this message translates to:
  /// **'Ek bilgi ekleyin...'**
  String get additionalNotesHint;

  /// No description provided for @selectExpirationDateWarning.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen son kullanma tarihini seçin.'**
  String get selectExpirationDateWarning;

  /// No description provided for @productNameExampleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Süt, Yumurta...'**
  String get productNameExampleHint;

  /// No description provided for @selectDate.
  ///
  /// In tr, this message translates to:
  /// **'Tarih Seçiniz'**
  String get selectDate;

  /// No description provided for @signInBtn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get signInBtn;

  /// No description provided for @signInFailed.
  ///
  /// In tr, this message translates to:
  /// **'Giriş yapılamadı.'**
  String get signInFailed;

  /// No description provided for @signUpBtn.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get signUpBtn;

  /// No description provided for @createAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap Oluştur'**
  String get createAccount;

  /// No description provided for @welcomeToApp.
  ///
  /// In tr, this message translates to:
  /// **'Ev Asistanı dünyasına hoş geldiniz'**
  String get welcomeToApp;

  /// No description provided for @smartHomeTagline.
  ///
  /// In tr, this message translates to:
  /// **'Evindeki her şeyi akıllıca yönet'**
  String get smartHomeTagline;

  /// No description provided for @signInWithGoogle.
  ///
  /// In tr, this message translates to:
  /// **'Google ile Giriş Yap'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In tr, this message translates to:
  /// **'Apple ile Giriş Yap'**
  String get signInWithApple;

  /// No description provided for @tryAsGuest.
  ///
  /// In tr, this message translates to:
  /// **'Misafir Olarak Deneyin (Üyeliksiz)'**
  String get tryAsGuest;

  /// No description provided for @forgotPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi Unuttum'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordDesc.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınıza ait e-posta adresini girin. Size bir şifre sıfırlama bağlantısı göndereceğiz.'**
  String get forgotPasswordDesc;

  /// No description provided for @emailAddress.
  ///
  /// In tr, this message translates to:
  /// **'E-posta Adresi'**
  String get emailAddress;

  /// No description provided for @passwordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre Tekrarı'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In tr, this message translates to:
  /// **'Şifrenizi doğrulayın'**
  String get confirmPasswordHint;

  /// No description provided for @fullNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adınız Soyadınız'**
  String get fullNameLabel;

  /// No description provided for @fullNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Adınız Soyadınız zorunludur.'**
  String get fullNameRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In tr, this message translates to:
  /// **'Şifre zorunludur.'**
  String get passwordRequired;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In tr, this message translates to:
  /// **'Şifre tekrarı zorunludur.'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler birbiriyle eşleşmiyor.'**
  String get passwordsDoNotMatch;

  /// No description provided for @emailRequired.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresi zorunludur.'**
  String get emailRequired;

  /// No description provided for @enterValidEmail.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen geçerli bir e-posta adresi girin.'**
  String get enterValidEmail;

  /// No description provided for @passwordMinLength.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az 6 karakter olmalıdır.'**
  String get passwordMinLength;

  /// No description provided for @dontHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız yok mu?'**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabınız var mı?'**
  String get alreadyHaveAccount;

  /// No description provided for @orDivider.
  ///
  /// In tr, this message translates to:
  /// **'veya'**
  String get orDivider;

  /// No description provided for @send.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get send;

  /// No description provided for @passwordResetSent.
  ///
  /// In tr, this message translates to:
  /// **'Şifre sıfırlama bağlantısı e-postanıza gönderildi! 📧'**
  String get passwordResetSent;

  /// No description provided for @googleLoginSuccess.
  ///
  /// In tr, this message translates to:
  /// **'Google hesabınızla giriş yapıldı. 👋'**
  String get googleLoginSuccess;

  /// No description provided for @appleLoginSuccess.
  ///
  /// In tr, this message translates to:
  /// **'Apple hesabınızla giriş yapıldı. 👋'**
  String get appleLoginSuccess;

  /// No description provided for @verificationEmailSent.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresinize onay bağlantısı gönderildi. Lütfen e-postanızı onaylayıp giriş yapın.'**
  String get verificationEmailSent;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta adresi zaten kullanımda.'**
  String get emailAlreadyInUse;

  /// No description provided for @weakPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre çok zayıf. En az 6 karakter kullanın.'**
  String get weakPassword;

  /// No description provided for @linkWithGoogle.
  ///
  /// In tr, this message translates to:
  /// **'Google ile Bağla'**
  String get linkWithGoogle;

  /// No description provided for @linkWithApple.
  ///
  /// In tr, this message translates to:
  /// **'Apple ile Bağla'**
  String get linkWithApple;

  /// No description provided for @linkWithEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta ile Bağla'**
  String get linkWithEmail;

  /// No description provided for @connecting.
  ///
  /// In tr, this message translates to:
  /// **'Bağlanıyor...'**
  String get connecting;

  /// No description provided for @emailHint.
  ///
  /// In tr, this message translates to:
  /// **'ornek@gmail.com'**
  String get emailHint;

  /// No description provided for @guestUser.
  ///
  /// In tr, this message translates to:
  /// **'Misafir'**
  String get guestUser;

  /// No description provided for @deleteAccountConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınızı ve tüm kişisel verilerinizi silmek istediğinize emin misiniz? Bu işlem geri alınamaz.'**
  String get deleteAccountConfirmDesc;

  /// No description provided for @deleteAccountConfirmBtn.
  ///
  /// In tr, this message translates to:
  /// **'Evet, Sil'**
  String get deleteAccountConfirmBtn;

  /// No description provided for @deleteAccountReauthNotice.
  ///
  /// In tr, this message translates to:
  /// **'Güvenlik nedeniyle hesabınızı silmek için lütfen çıkış yapıp tekrar giriş yapın.'**
  String get deleteAccountReauthNotice;

  /// No description provided for @adFreeActiveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Gösterim Aktif ✨'**
  String get adFreeActiveTitle;

  /// No description provided for @adFreeActiveDesc.
  ///
  /// In tr, this message translates to:
  /// **'Tüm aileniz için geçiş reklamları kaldırıldı, keyfini çıkarın!'**
  String get adFreeActiveDesc;

  /// No description provided for @activeBadge.
  ///
  /// In tr, this message translates to:
  /// **'AKTİF'**
  String get activeBadge;

  /// No description provided for @buyAdFreeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Gösterim Satın Al'**
  String get buyAdFreeTitle;

  /// No description provided for @buyAdFreeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Tüm özellikler ücretsizdir. İsteğe bağlı abonelikle tüm aileniz için geçiş reklamlarını kaldırın.'**
  String get buyAdFreeDesc;

  /// No description provided for @monthlyYearlyFlexiblePlans.
  ///
  /// In tr, this message translates to:
  /// **'Aylık & Yıllık Esnek Planlar'**
  String get monthlyYearlyFlexiblePlans;

  /// No description provided for @inspectAndBuyPlans.
  ///
  /// In tr, this message translates to:
  /// **'Planları İncele & Satın Al'**
  String get inspectAndBuyPlans;

  /// No description provided for @adFreeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Gösterim'**
  String get adFreeTitle;

  /// No description provided for @adFreeHeaderSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm özellikler ücretsizdir. Abonelik isteğe bağlıdır ve tüm aileniz için geçiş reklamlarını kaldırır.'**
  String get adFreeHeaderSubtitle;

  /// No description provided for @zeroAdsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklamsız Kullanım'**
  String get zeroAdsTitle;

  /// No description provided for @zeroAdsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Geçiş reklamları olmadan evinizi yönetin.'**
  String get zeroAdsSubtitle;

  /// No description provided for @allFamilyIncludedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm Aile İçin Tek Abonelik'**
  String get allFamilyIncludedTitle;

  /// No description provided for @allFamilyIncludedSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tüm aile üyeleri reklamsız kullansın.'**
  String get allFamilyIncludedSubtitle;

  /// No description provided for @fasterPageTransitionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Daha Hızlı Sayfa Geçişleri'**
  String get fasterPageTransitionsTitle;

  /// No description provided for @fasterPageTransitionsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Reklam yüklemeleri olmadan uygulama daha hafif ve hızlı çalışır.'**
  String get fasterPageTransitionsSubtitle;

  /// No description provided for @annualPlanRecommended.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık Plan (Önerilen)'**
  String get annualPlanRecommended;

  /// No description provided for @save30Percent.
  ///
  /// In tr, this message translates to:
  /// **'%30 TASARRUF'**
  String get save30Percent;

  /// No description provided for @annualPlanSubprice.
  ///
  /// In tr, this message translates to:
  /// **'En avantajlı fiyat ile yıllık ödeme'**
  String get annualPlanSubprice;

  /// No description provided for @monthlyPlanTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aylık Plan'**
  String get monthlyPlanTitle;

  /// No description provided for @flexibleBadge.
  ///
  /// In tr, this message translates to:
  /// **'ESNEK'**
  String get flexibleBadge;

  /// No description provided for @cancelAnytimeSubprice.
  ///
  /// In tr, this message translates to:
  /// **'İstediğin zaman kolayca iptal et'**
  String get cancelAnytimeSubprice;

  /// No description provided for @switchToAnnualPlan.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık Reklamsız Plana Geç'**
  String get switchToAnnualPlan;

  /// No description provided for @switchToMonthlyPlan.
  ///
  /// In tr, this message translates to:
  /// **'Aylık Reklamsız Plana Geç'**
  String get switchToMonthlyPlan;

  /// No description provided for @cancelNoticeIos.
  ///
  /// In tr, this message translates to:
  /// **'İstediğiniz zaman App Store / Apple ID ayarlarınızdan iptal edebilirsiniz.'**
  String get cancelNoticeIos;

  /// No description provided for @cancelNoticeAndroid.
  ///
  /// In tr, this message translates to:
  /// **'İstediğiniz zaman Google Play Store ayarlarınızdan iptal edebilirsiniz.'**
  String get cancelNoticeAndroid;

  /// No description provided for @termsOfUseEula.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Koşulları (EULA)'**
  String get termsOfUseEula;

  /// No description provided for @adFreeActivatedToast.
  ///
  /// In tr, this message translates to:
  /// **'🎉 Tüm aileniz için reklamsız abonelik aktifleştirildi!'**
  String get adFreeActivatedToast;

  /// No description provided for @purchasesRestoredToast.
  ///
  /// In tr, this message translates to:
  /// **'🎉 Satın alımları başarıyla geri yüklendi!'**
  String get purchasesRestoredToast;

  /// No description provided for @signOutAnonymousTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anonim Hesaptan Çıkış Yap'**
  String get signOutAnonymousTitle;

  /// No description provided for @signOutAnonymousDesc.
  ///
  /// In tr, this message translates to:
  /// **'Tüm verileriniz ve aile erişiminiz kaybolacaktır. Hesabınızı bağlamadan çıkış yapmak istediğinize emin misiniz?'**
  String get signOutAnonymousDesc;

  /// No description provided for @signOutConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınızdan çıkış yapmak istediğinize emin misiniz?'**
  String get signOutConfirmDesc;

  /// No description provided for @linkAccountBtn.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Bağla'**
  String get linkAccountBtn;

  /// No description provided for @onboardingSkip.
  ///
  /// In tr, this message translates to:
  /// **'Geç'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In tr, this message translates to:
  /// **'İleri'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In tr, this message translates to:
  /// **'Hemen Başla'**
  String get onboardingStart;

  /// No description provided for @onboardingTitle1.
  ///
  /// In tr, this message translates to:
  /// **'Evinizin Dijital Asistanı'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In tr, this message translates to:
  /// **'Tüm ev organizasyonunuzu, ihtiyaçlarınızı ve aile bireylerinizi tek bir güvenli çatı altında kolayca yönetin.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In tr, this message translates to:
  /// **'Garantiler & Evraklar Güvende'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz garantilerinizi, faturalarınızı ve önemli evraklarınızı dijital kasanızda saklayın; garanti bitişlerini kaçırmayın.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In tr, this message translates to:
  /// **'Bütçeni Koru, İsrafı Önle'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In tr, this message translates to:
  /// **'Gelir ve giderlerinizi anlık takip edin, gıdalarınızın son kullanma tarihlerini izleyerek israfın önüne geçin.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In tr, this message translates to:
  /// **'Ortak Alışveriş & İhtiyaç Listesi'**
  String get onboardingTitle4;

  /// No description provided for @onboardingDesc4.
  ///
  /// In tr, this message translates to:
  /// **'Evinizin tüm ihtiyaçlarını ailenizle ortak listede toplayın; markette hiçbir şeyi unutmayın ve anlık senkronize olun.'**
  String get onboardingDesc4;

  /// No description provided for @manage.
  ///
  /// In tr, this message translates to:
  /// **'Yönet'**
  String get manage;

  /// No description provided for @onboardingChip1A.
  ///
  /// In tr, this message translates to:
  /// **'Aile Yönetimi'**
  String get onboardingChip1A;

  /// No description provided for @onboardingChip1B.
  ///
  /// In tr, this message translates to:
  /// **'Canlı Senkronizasyon'**
  String get onboardingChip1B;

  /// No description provided for @onboardingChip2A.
  ///
  /// In tr, this message translates to:
  /// **'Dijital Kasa'**
  String get onboardingChip2A;

  /// No description provided for @onboardingChip2B.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Bildirimleri'**
  String get onboardingChip2B;

  /// No description provided for @onboardingChip3A.
  ///
  /// In tr, this message translates to:
  /// **'Gelir / Gider'**
  String get onboardingChip3A;

  /// No description provided for @onboardingChip3B.
  ///
  /// In tr, this message translates to:
  /// **'SKT & Sıfır İsraf'**
  String get onboardingChip3B;

  /// No description provided for @onboardingChip4A.
  ///
  /// In tr, this message translates to:
  /// **'Ortak Liste'**
  String get onboardingChip4A;

  /// No description provided for @onboardingChip4B.
  ///
  /// In tr, this message translates to:
  /// **'Anlık Senkronize'**
  String get onboardingChip4B;

  /// No description provided for @errorWithDetails.
  ///
  /// In tr, this message translates to:
  /// **'Hata: {error}'**
  String errorWithDetails(Object error);

  /// No description provided for @operationErrorWithDetails.
  ///
  /// In tr, this message translates to:
  /// **'İşlem sırasında hata oluştu: {error}'**
  String operationErrorWithDetails(Object error);

  /// No description provided for @closeTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get closeTooltip;

  /// No description provided for @editTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get editTooltip;

  /// No description provided for @removeTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Kaldır'**
  String get removeTooltip;

  /// No description provided for @viewLabel.
  ///
  /// In tr, this message translates to:
  /// **'Görüntüle'**
  String get viewLabel;

  /// No description provided for @changeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Değiştir'**
  String get changeLabel;

  /// No description provided for @requiredField.
  ///
  /// In tr, this message translates to:
  /// **'Gerekli'**
  String get requiredField;

  /// No description provided for @optionalParen.
  ///
  /// In tr, this message translates to:
  /// **'(İsteğe bağlı)'**
  String get optionalParen;

  /// No description provided for @okBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get okBtn;

  /// No description provided for @understoodBtn.
  ///
  /// In tr, this message translates to:
  /// **'Anladım'**
  String get understoodBtn;

  /// No description provided for @searchHint.
  ///
  /// In tr, this message translates to:
  /// **'Ara...'**
  String get searchHint;

  /// No description provided for @linkCouldNotOpen.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı açılamadı.'**
  String get linkCouldNotOpen;

  /// No description provided for @permissionRequiredTitle.
  ///
  /// In tr, this message translates to:
  /// **'İzin Gerekli'**
  String get permissionRequiredTitle;

  /// No description provided for @goToSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlara Git'**
  String get goToSettings;

  /// No description provided for @cameraPermissionRequiredDesc.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çekebilmek için kamera izni gereklidir. Lütfen Ayarlar\'dan kamera iznini etkinleştirin.'**
  String get cameraPermissionRequiredDesc;

  /// No description provided for @galleryPermissionRequiredDesc.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye erişim izni gereklidir. Lütfen Ayarlar\'dan Fotoğraflar iznini etkinleştirin.'**
  String get galleryPermissionRequiredDesc;

  /// No description provided for @cameraPermissionDeniedDesc.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çekebilmek için kamera izni kalıcı olarak reddedilmiş. Lütfen ayarlardan izin verin.'**
  String get cameraPermissionDeniedDesc;

  /// No description provided for @galleryPermissionDeniedDesc.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye erişim izni kalıcı olarak reddedilmiş. Lütfen ayarlardan izin verin.'**
  String get galleryPermissionDeniedDesc;

  /// No description provided for @imagePickError.
  ///
  /// In tr, this message translates to:
  /// **'Görsel seçilirken hata oluştu: {error}'**
  String imagePickError(Object error);

  /// No description provided for @filePickError.
  ///
  /// In tr, this message translates to:
  /// **'Dosya seçilirken hata oluştu: {error}'**
  String filePickError(Object error);

  /// No description provided for @cameraOption.
  ///
  /// In tr, this message translates to:
  /// **'📸 Kamera'**
  String get cameraOption;

  /// No description provided for @galleryOption.
  ///
  /// In tr, this message translates to:
  /// **'🖼️ Galeri'**
  String get galleryOption;

  /// No description provided for @pdfDocumentOption.
  ///
  /// In tr, this message translates to:
  /// **'📄 PDF / Belge'**
  String get pdfDocumentOption;

  /// No description provided for @noDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tarih Yok'**
  String get noDateLabel;

  /// No description provided for @daysOverdueCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Gün Geçti'**
  String daysOverdueCount(int count);

  /// No description provided for @daysRemainingCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} Gün Kaldı'**
  String daysRemainingCount(int count);

  /// No description provided for @editProfileHomeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil ve Ev Bilgilerini Düzenle'**
  String get editProfileHomeTitle;

  /// No description provided for @userAndHomeInfoSection.
  ///
  /// In tr, this message translates to:
  /// **'KULLANICI VE EV BİLGİLERİ'**
  String get userAndHomeInfoSection;

  /// No description provided for @nameNicknameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adınız / Takma Adınız'**
  String get nameNicknameLabel;

  /// No description provided for @nameExampleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Ahmet Yılmaz'**
  String get nameExampleHint;

  /// No description provided for @familyRoleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Aile İçi Rolünüz'**
  String get familyRoleLabel;

  /// No description provided for @familyRoleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Ev Sahibi, Anne, Baba, Ağabey...'**
  String get familyRoleHint;

  /// No description provided for @avatarOptionsSection.
  ///
  /// In tr, this message translates to:
  /// **'AVATAR SEÇENEKLERİ'**
  String get avatarOptionsSection;

  /// No description provided for @saveProfileBtn.
  ///
  /// In tr, this message translates to:
  /// **'Profil Bilgilerini Kaydet'**
  String get saveProfileBtn;

  /// No description provided for @enterValidNameWarning.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen geçerli bir isim girin.'**
  String get enterValidNameWarning;

  /// No description provided for @profileUpdatedToast.
  ///
  /// In tr, this message translates to:
  /// **'Profil bilgileriniz güncellendi!'**
  String get profileUpdatedToast;

  /// No description provided for @deleteAccountSubNotice.
  ///
  /// In tr, this message translates to:
  /// **'Not: Hesabınızı silmek aktif App Store / Google Play aboneliklerinizi iptal etmez.'**
  String get deleteAccountSubNotice;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mevcut Parolanız'**
  String get currentPasswordLabel;

  /// No description provided for @accountDeleteFailed.
  ///
  /// In tr, this message translates to:
  /// **'Hesap silinemedi: {error}'**
  String accountDeleteFailed(Object error);

  /// No description provided for @inviteCodeCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodu ({code}) panoya kopyalandı! 📋'**
  String inviteCodeCopiedToast(String code);

  /// No description provided for @joinFamilyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu İle Aileye Katıl'**
  String get joinFamilyTitle;

  /// No description provided for @joinFamilyDesc.
  ///
  /// In tr, this message translates to:
  /// **'Aile üyenizin sizinle paylaştığı davet kodunu girin.'**
  String get joinFamilyDesc;

  /// No description provided for @inviteCodeRequired.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodu zorunludur.'**
  String get inviteCodeRequired;

  /// No description provided for @inviteCodeInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Geçerli bir davet kodu girin.'**
  String get inviteCodeInvalid;

  /// No description provided for @inviteCodeExampleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: AB12CD34EF'**
  String get inviteCodeExampleHint;

  /// No description provided for @joinBtn.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get joinBtn;

  /// No description provided for @joinedFamilyToast.
  ///
  /// In tr, this message translates to:
  /// **'Aileye başarıyla katıldınız! 🎉'**
  String get joinedFamilyToast;

  /// No description provided for @noPurchasesToRestore.
  ///
  /// In tr, this message translates to:
  /// **'Geri yüklenecek etkin bir satın alma bulunamadı.'**
  String get noPurchasesToRestore;

  /// No description provided for @restoreError.
  ///
  /// In tr, this message translates to:
  /// **'Geri yükleme hatası: {error}'**
  String restoreError(Object error);

  /// No description provided for @permissionRequiredAuthTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yetki Gerekli 🔐'**
  String get permissionRequiredAuthTitle;

  /// No description provided for @manageMembersOwnerOnlyDesc.
  ///
  /// In tr, this message translates to:
  /// **'Aile üyelerini yönetme ve gruptan çıkarma yetkisi sadece ev sahibine (aile kurucusuna) aittir.'**
  String get manageMembersOwnerOnlyDesc;

  /// No description provided for @manageMembersTitle.
  ///
  /// In tr, this message translates to:
  /// **'Aile Üyelerini Yönet 👥'**
  String get manageMembersTitle;

  /// No description provided for @manageMembersSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev grubunuzdan çıkarmak istediğiniz üyenin yanındaki sil butonuna dokunabilirsiniz.'**
  String get manageMembersSubtitle;

  /// No description provided for @noOtherMembersDesc.
  ///
  /// In tr, this message translates to:
  /// **'Ev grubunuzda henüz başka üye bulunmuyor.'**
  String get noOtherMembersDesc;

  /// No description provided for @removeFromFamilyTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Aileden Çıkar'**
  String get removeFromFamilyTooltip;

  /// No description provided for @removeMemberConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Üyeyi Aileden Çıkar'**
  String get removeMemberConfirmTitle;

  /// No description provided for @removeMemberConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'{name} kişisini ev grubunuzdan çıkarmak istediğinizden emin misiniz?'**
  String removeMemberConfirmDesc(String name);

  /// No description provided for @confirmRemoveMemberBtn.
  ///
  /// In tr, this message translates to:
  /// **'Evet, Çıkar'**
  String get confirmRemoveMemberBtn;

  /// No description provided for @memberRemovedToast.
  ///
  /// In tr, this message translates to:
  /// **'👋 {name} aileden çıkarıldı.'**
  String memberRemovedToast(String name);

  /// No description provided for @removeMemberError.
  ///
  /// In tr, this message translates to:
  /// **'Üye çıkarılırken hata oluştu: {error}'**
  String removeMemberError(Object error);

  /// No description provided for @googleLinkedToast.
  ///
  /// In tr, this message translates to:
  /// **'🎉 Hesabınız başarıyla Google ile bağlandı!'**
  String get googleLinkedToast;

  /// No description provided for @appleLinkedToast.
  ///
  /// In tr, this message translates to:
  /// **'🎉 Hesabınız başarıyla Apple ile bağlandı!'**
  String get appleLinkedToast;

  /// No description provided for @linkError.
  ///
  /// In tr, this message translates to:
  /// **'Bağlama hatası: {error}'**
  String linkError(Object error);

  /// No description provided for @invalidEmailShort.
  ///
  /// In tr, this message translates to:
  /// **'Geçersiz e-posta'**
  String get invalidEmailShort;

  /// No description provided for @passwordMinHint.
  ///
  /// In tr, this message translates to:
  /// **'Parola (En az 6 karakter)'**
  String get passwordMinHint;

  /// No description provided for @linkBtn.
  ///
  /// In tr, this message translates to:
  /// **'Bağla'**
  String get linkBtn;

  /// No description provided for @emailVerificationTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-posta Doğrulama'**
  String get emailVerificationTitle;

  /// No description provided for @emailVerificationSentBody.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresinize onay linki gönderildi. Bağlantıya tıklayıp e-postanızı onayladıktan sonra e-posta ile giriş yapabilirsiniz.'**
  String get emailVerificationSentBody;

  /// No description provided for @selectDebtOrCreditWarning.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen Alacak veya Borç durumunu seçin.'**
  String get selectDebtOrCreditWarning;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Sil'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountItemConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" hesabını silmek istediğinize emin misiniz?'**
  String deleteAccountItemConfirm(String title);

  /// No description provided for @editAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Düzenle'**
  String get editAccountTitle;

  /// No description provided for @addNewAccountTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Hesap Ekle'**
  String get addNewAccountTitle;

  /// No description provided for @accountTypeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hesap Türü'**
  String get accountTypeLabel;

  /// No description provided for @accountNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hesap Adı (örn: Cüzdan, Ahmet Amca)'**
  String get accountNameLabel;

  /// No description provided for @balanceAmountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bakiye / Tutar'**
  String get balanceAmountLabel;

  /// No description provided for @bankNameOptionalLabel.
  ///
  /// In tr, this message translates to:
  /// **'Banka Adı (Opsiyonel)'**
  String get bankNameOptionalLabel;

  /// No description provided for @limitLabel.
  ///
  /// In tr, this message translates to:
  /// **'Limit'**
  String get limitLabel;

  /// No description provided for @cutoffDayLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kesim Günü (örn: 29)'**
  String get cutoffDayLabel;

  /// No description provided for @personTypeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kişi Türü'**
  String get personTypeLabel;

  /// No description provided for @creditorOption.
  ///
  /// In tr, this message translates to:
  /// **'Alacaklıyım'**
  String get creditorOption;

  /// No description provided for @debtorOption.
  ///
  /// In tr, this message translates to:
  /// **'Borçluyum'**
  String get debtorOption;

  /// No description provided for @updateAccountBtn.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Güncelle'**
  String get updateAccountBtn;

  /// No description provided for @saveAccountBtn.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Kaydet'**
  String get saveAccountBtn;

  /// No description provided for @accountPaymentMethodLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hesap / Ödeme Yöntemi'**
  String get accountPaymentMethodLabel;

  /// No description provided for @unspecifiedOption.
  ///
  /// In tr, this message translates to:
  /// **'Belirtilmemiş'**
  String get unspecifiedOption;

  /// No description provided for @autoInstallmentPayments.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik Taksit Ödemeleri'**
  String get autoInstallmentPayments;

  /// No description provided for @quickExpenseCardSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Gider\'den girilen kredi kartı harcamaları'**
  String get quickExpenseCardSubtitle;

  /// No description provided for @singlePaymentCreditCard.
  ///
  /// In tr, this message translates to:
  /// **'Peşin • Kredi Kartı'**
  String get singlePaymentCreditCard;

  /// No description provided for @ccShortBadge.
  ///
  /// In tr, this message translates to:
  /// **'KK'**
  String get ccShortBadge;

  /// No description provided for @spentOnCardThisMonth.
  ///
  /// In tr, this message translates to:
  /// **'Bu Ay Kredi Kartıyla Harcanan'**
  String get spentOnCardThisMonth;

  /// No description provided for @nextMonthStatementNote.
  ///
  /// In tr, this message translates to:
  /// **'Gelecek ay ekstrene yansıyacak'**
  String get nextMonthStatementNote;

  /// No description provided for @deleteInstallmentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Taksit Silinsin mi?'**
  String get deleteInstallmentTitle;

  /// No description provided for @deleteInstallmentDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bu harcama {count} taksitli. Tüm {count} taksit kaydı silinecek. Onaylıyor musunuz?'**
  String deleteInstallmentDesc(int count);

  /// No description provided for @deleteAllBtn.
  ///
  /// In tr, this message translates to:
  /// **'Hepsini Sil'**
  String get deleteAllBtn;

  /// No description provided for @installmentsDeletedToast.
  ///
  /// In tr, this message translates to:
  /// **'{title} - {count} taksit silindi.'**
  String installmentsDeletedToast(String title, int count);

  /// No description provided for @familyOrUserMissingError.
  ///
  /// In tr, this message translates to:
  /// **'Hata: Aile veya kullanıcı bilgisi bulunamadı.'**
  String get familyOrUserMissingError;

  /// No description provided for @creditCardNoFreeBudgetNote.
  ///
  /// In tr, this message translates to:
  /// **'Kredi kartı harcamaları serbest bütçenizi etkilemez.'**
  String get creditCardNoFreeBudgetNote;

  /// No description provided for @installmentCountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Taksit Sayısı'**
  String get installmentCountLabel;

  /// No description provided for @singlePaymentLabel.
  ///
  /// In tr, this message translates to:
  /// **'Peşin'**
  String get singlePaymentLabel;

  /// No description provided for @installmentsCountOption.
  ///
  /// In tr, this message translates to:
  /// **'{count} Taksit'**
  String installmentsCountOption(int count);

  /// No description provided for @perMonthUnit.
  ///
  /// In tr, this message translates to:
  /// **'ay'**
  String get perMonthUnit;

  /// No description provided for @cardNoteOptionalLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kart Notu (opsiyonel)'**
  String get cardNoteOptionalLabel;

  /// No description provided for @recurringPaymentTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlayan Ödeme'**
  String get recurringPaymentTitle;

  /// No description provided for @applyChangeHowDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bu değişiklik nasıl uygulansın?'**
  String get applyChangeHowDesc;

  /// No description provided for @onlyThisRecordBtn.
  ///
  /// In tr, this message translates to:
  /// **'Sadece Bu Kaydı'**
  String get onlyThisRecordBtn;

  /// No description provided for @allFutureRecurrencesBtn.
  ///
  /// In tr, this message translates to:
  /// **'Gelecek Tüm Tekrarları'**
  String get allFutureRecurrencesBtn;

  /// No description provided for @deleteRecurringTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlayan Kaydı Sil'**
  String get deleteRecurringTitle;

  /// No description provided for @deleteRecurringDesc.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" ödeme kaydı silinecek. Nasıl uygulamak istersiniz?'**
  String deleteRecurringDesc(String title);

  /// No description provided for @deleteAllFutureRecurrencesBtn.
  ///
  /// In tr, this message translates to:
  /// **'Gelecek Tüm Tekrarları Sil'**
  String get deleteAllFutureRecurrencesBtn;

  /// No description provided for @deletePaymentRecordTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme Kaydını Sil'**
  String get deletePaymentRecordTitle;

  /// No description provided for @deletePaymentRecordDesc.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" kaydını silmek istediğinize emin misiniz?'**
  String deletePaymentRecordDesc(String title);

  /// No description provided for @markAsCollected.
  ///
  /// In tr, this message translates to:
  /// **'Tahsil Edildi Olarak İşaretle'**
  String get markAsCollected;

  /// No description provided for @repeatMonthlyNotice.
  ///
  /// In tr, this message translates to:
  /// **'Seçilen tarihten itibaren her ay otomatik eklenir.'**
  String get repeatMonthlyNotice;

  /// No description provided for @durationMonthsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kaç Ay Sürecek?'**
  String get durationMonthsLabel;

  /// No description provided for @monthsCountOption.
  ///
  /// In tr, this message translates to:
  /// **'{count} Ay'**
  String monthsCountOption(int count);

  /// No description provided for @months12Option.
  ///
  /// In tr, this message translates to:
  /// **'12 Ay (1 Yıl)'**
  String get months12Option;

  /// No description provided for @months24MaxOption.
  ///
  /// In tr, this message translates to:
  /// **'24 Ay (2 Yıl - Maks)'**
  String get months24MaxOption;

  /// No description provided for @budgetNameExampleHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Tatil Fonu, Araç Bakımı...'**
  String get budgetNameExampleHint;

  /// No description provided for @limitWithCurrencyHint.
  ///
  /// In tr, this message translates to:
  /// **'Limit ({symbol})'**
  String limitWithCurrencyHint(String symbol);

  /// No description provided for @warrantyStatusExpired.
  ///
  /// In tr, this message translates to:
  /// **'Süresi Doldu'**
  String get warrantyStatusExpired;

  /// No description provided for @warrantyStatusUpcoming.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşıyor'**
  String get warrantyStatusUpcoming;

  /// No description provided for @warrantyStatusActive.
  ///
  /// In tr, this message translates to:
  /// **'Aktif'**
  String get warrantyStatusActive;

  /// No description provided for @yearsMonthsLeft.
  ///
  /// In tr, this message translates to:
  /// **'{years} Yıl, {months} Ay Kaldı'**
  String yearsMonthsLeft(int years, int months);

  /// No description provided for @yearsLeft.
  ///
  /// In tr, this message translates to:
  /// **'{years} Yıl Kaldı'**
  String yearsLeft(int years);

  /// No description provided for @monthsDaysLeft.
  ///
  /// In tr, this message translates to:
  /// **'{months} Ay, {days} Gün Kaldı'**
  String monthsDaysLeft(int months, int days);

  /// No description provided for @monthsLeft.
  ///
  /// In tr, this message translates to:
  /// **'{months} Ay Kaldı'**
  String monthsLeft(int months);

  /// No description provided for @warrantyFilterAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü ({count})'**
  String warrantyFilterAll(int count);

  /// No description provided for @warrantyFilterActive.
  ///
  /// In tr, this message translates to:
  /// **'Aktif ({count})'**
  String warrantyFilterActive(int count);

  /// No description provided for @warrantyFilterUpcoming.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşanlar ({count})'**
  String warrantyFilterUpcoming(int count);

  /// No description provided for @warrantyFilterExpired.
  ///
  /// In tr, this message translates to:
  /// **'Süresi Dolanlar ({count})'**
  String warrantyFilterExpired(int count);

  /// No description provided for @warrantiesLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Garanti kayıtları yüklenemedi.'**
  String get warrantiesLoadError;

  /// No description provided for @invoiceAvailable.
  ///
  /// In tr, this message translates to:
  /// **'Fatura Mevcut'**
  String get invoiceAvailable;

  /// No description provided for @noInvoice.
  ///
  /// In tr, this message translates to:
  /// **'Fatura Yok'**
  String get noInvoice;

  /// No description provided for @openInvoice.
  ///
  /// In tr, this message translates to:
  /// **'Faturayı Aç'**
  String get openInvoice;

  /// No description provided for @purchaseDateUpper.
  ///
  /// In tr, this message translates to:
  /// **'ALIŞ TARİHİ'**
  String get purchaseDateUpper;

  /// No description provided for @warrantyEndUpper.
  ///
  /// In tr, this message translates to:
  /// **'GARANTİ BİTİŞ'**
  String get warrantyEndUpper;

  /// No description provided for @iconKitchen.
  ///
  /// In tr, this message translates to:
  /// **'Buzdolabı/Mutfak'**
  String get iconKitchen;

  /// No description provided for @iconAppliances.
  ///
  /// In tr, this message translates to:
  /// **'Beyaz Eşya'**
  String get iconAppliances;

  /// No description provided for @iconVacuum.
  ///
  /// In tr, this message translates to:
  /// **'Süpürge'**
  String get iconVacuum;

  /// No description provided for @iconSmallAppliance.
  ///
  /// In tr, this message translates to:
  /// **'Küçük Ev Aleti'**
  String get iconSmallAppliance;

  /// No description provided for @iconOther.
  ///
  /// In tr, this message translates to:
  /// **'Diğer'**
  String get iconOther;

  /// No description provided for @iconBeverage.
  ///
  /// In tr, this message translates to:
  /// **'İçecek'**
  String get iconBeverage;

  /// No description provided for @iconDairy.
  ///
  /// In tr, this message translates to:
  /// **'Süt Ürünleri'**
  String get iconDairy;

  /// No description provided for @iconPreparedFood.
  ///
  /// In tr, this message translates to:
  /// **'Hazır Yemek'**
  String get iconPreparedFood;

  /// No description provided for @iconProcessed.
  ///
  /// In tr, this message translates to:
  /// **'İşlenmiş'**
  String get iconProcessed;

  /// No description provided for @noFileOrLinkError.
  ///
  /// In tr, this message translates to:
  /// **'Görüntülenecek dosya veya bağlantı bulunamadı.'**
  String get noFileOrLinkError;

  /// No description provided for @documentAccessError.
  ///
  /// In tr, this message translates to:
  /// **'Belgeye erişilemedi veya yetkiniz yok.'**
  String get documentAccessError;

  /// No description provided for @invoiceLinkOpenError.
  ///
  /// In tr, this message translates to:
  /// **'Fatura / Belge bağlantısı açılamadı.'**
  String get invoiceLinkOpenError;

  /// No description provided for @localFileMissingError.
  ///
  /// In tr, this message translates to:
  /// **'Cihazdaki dosya bulunamadı veya silinmiş.'**
  String get localFileMissingError;

  /// No description provided for @fileOpenError.
  ///
  /// In tr, this message translates to:
  /// **'Dosya açılırken hata oluştu: {error}'**
  String fileOpenError(Object error);

  /// No description provided for @selectInvoiceOrDocTitle.
  ///
  /// In tr, this message translates to:
  /// **'Fatura / Belge Görseli Seç'**
  String get selectInvoiceOrDocTitle;

  /// No description provided for @takePhotoOption.
  ///
  /// In tr, this message translates to:
  /// **'📸 Kamera ile Çek'**
  String get takePhotoOption;

  /// No description provided for @chooseFromGalleryOption.
  ///
  /// In tr, this message translates to:
  /// **'🖼️ Galeriden Seç'**
  String get chooseFromGalleryOption;

  /// No description provided for @selectPdfDocOption.
  ///
  /// In tr, this message translates to:
  /// **'📄 PDF / Belge Seç'**
  String get selectPdfDocOption;

  /// No description provided for @invoiceDocumentLabel.
  ///
  /// In tr, this message translates to:
  /// **'Fatura / Belge'**
  String get invoiceDocumentLabel;

  /// No description provided for @invoiceDocumentDefault.
  ///
  /// In tr, this message translates to:
  /// **'Fatura Belgesi'**
  String get invoiceDocumentDefault;

  /// No description provided for @deleteExpiredConfirmDesc.
  ///
  /// In tr, this message translates to:
  /// **'Süresi dolmuş {count} ürünü kalıcı olarak silmek istediğinizden emin misiniz?'**
  String deleteExpiredConfirmDesc(int count);

  /// No description provided for @dataLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Veriler yüklenemedi.'**
  String get dataLoadError;

  /// No description provided for @addedToShoppingListToast.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" alışveriş listesine eklendi.'**
  String addedToShoppingListToast(String title);

  /// No description provided for @fridgeDefaultLocation.
  ///
  /// In tr, this message translates to:
  /// **'Buzdolabı'**
  String get fridgeDefaultLocation;

  /// No description provided for @generalDefaultBrand.
  ///
  /// In tr, this message translates to:
  /// **'Genel'**
  String get generalDefaultBrand;

  /// No description provided for @storeDefaultName.
  ///
  /// In tr, this message translates to:
  /// **'Mağaza'**
  String get storeDefaultName;

  /// No description provided for @oneUnitLabel.
  ///
  /// In tr, this message translates to:
  /// **'1 Adet'**
  String get oneUnitLabel;

  /// No description provided for @daysOverdueShort.
  ///
  /// In tr, this message translates to:
  /// **'{count} Günü Geçti'**
  String daysOverdueShort(int count);

  /// No description provided for @todayExclamation.
  ///
  /// In tr, this message translates to:
  /// **'Bugün!'**
  String get todayExclamation;

  /// No description provided for @periodicMaintenanceTwoLines.
  ///
  /// In tr, this message translates to:
  /// **'Periyodik Bakım\nTakibi'**
  String get periodicMaintenanceTwoLines;

  /// No description provided for @emailVerifiedSuccessToast.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresiniz başarıyla doğrulandı! 🎉'**
  String get emailVerifiedSuccessToast;

  /// No description provided for @emailNotVerifiedYetToast.
  ///
  /// In tr, this message translates to:
  /// **'E-posta henüz doğrulanmamış. Lütfen gelen kutunuzu veya spam klasörünüzü kontrol edin.'**
  String get emailNotVerifiedYetToast;

  /// No description provided for @verificationCheckError.
  ///
  /// In tr, this message translates to:
  /// **'Kontrol sırasında hata oluştu: {error}'**
  String verificationCheckError(Object error);

  /// No description provided for @verificationResentToast.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama e-postası tekrar gönderildi! 📧 Gelen kutunuzu kontrol edin.'**
  String get verificationResentToast;

  /// No description provided for @emailSendFailed.
  ///
  /// In tr, this message translates to:
  /// **'E-posta gönderilemedi.'**
  String get emailSendFailed;

  /// No description provided for @tooManyRequestsError.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla istek atıldı. Lütfen biraz bekleyip tekrar deneyin.'**
  String get tooManyRequestsError;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-posta Adresinizi Doğrulayın'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailSentTo.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine bir doğrulama bağlantısı gönderdik.'**
  String verifyEmailSentTo(String email);

  /// No description provided for @verifyEmailSentGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınıza bir doğrulama bağlantısı gönderdik.'**
  String get verifyEmailSentGeneric;

  /// No description provided for @verifyEmailInstruction.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen e-postanızdaki bağlantıya tıklayarak hesabınızı onaylayın.'**
  String get verifyEmailInstruction;

  /// No description provided for @iveVerifiedCheckBtn.
  ///
  /// In tr, this message translates to:
  /// **'Doğruladım / Kontrol Et'**
  String get iveVerifiedCheckBtn;

  /// No description provided for @sendingLabel.
  ///
  /// In tr, this message translates to:
  /// **'Gönderiliyor...'**
  String get sendingLabel;

  /// No description provided for @resendEmailBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Mail Gönder'**
  String get resendEmailBtn;

  /// No description provided for @backToLoginBtn.
  ///
  /// In tr, this message translates to:
  /// **'Farklı Hesap / Giriş Ekranına Dön'**
  String get backToLoginBtn;

  /// No description provided for @registerNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Ahmet Yılmaz'**
  String get registerNameHint;

  /// No description provided for @registerPasswordHint.
  ///
  /// In tr, this message translates to:
  /// **'En az 6 karakter'**
  String get registerPasswordHint;

  /// No description provided for @paywallOfferingsNull.
  ///
  /// In tr, this message translates to:
  /// **'Abonelik paketleri yüklenemedi. Lütfen bağlantınızı kontrol edip tekrar deneyin.'**
  String get paywallOfferingsNull;

  /// No description provided for @paywallNoCurrentOffering.
  ///
  /// In tr, this message translates to:
  /// **'Aktif bir abonelik paketi bulunamadı.'**
  String get paywallNoCurrentOffering;

  /// No description provided for @paywallMissingPackages.
  ///
  /// In tr, this message translates to:
  /// **'Yıllık veya aylık paket bilgisi alınamadı.'**
  String get paywallMissingPackages;

  /// No description provided for @paywallPackageError.
  ///
  /// In tr, this message translates to:
  /// **'Paket hatası: {details}'**
  String paywallPackageError(String details);

  /// No description provided for @paymentFailedError.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme gerçekleştirilemedi: {error}'**
  String paymentFailedError(Object error);

  /// No description provided for @restoreFailedError.
  ///
  /// In tr, this message translates to:
  /// **'Geri yükleme işlemi başarısız: {error}'**
  String restoreFailedError(Object error);

  /// No description provided for @defaultAnnualPrice.
  ///
  /// In tr, this message translates to:
  /// **'₺249.99 / Yıl'**
  String get defaultAnnualPrice;

  /// No description provided for @defaultMonthlyPrice.
  ///
  /// In tr, this message translates to:
  /// **'₺29.99 / Ay'**
  String get defaultMonthlyPrice;

  /// No description provided for @vaultPasswordsSubLabel.
  ///
  /// In tr, this message translates to:
  /// **'🔑 Şifre & Kodlar'**
  String get vaultPasswordsSubLabel;

  /// No description provided for @vaultWifiSubLabel.
  ///
  /// In tr, this message translates to:
  /// **'📶 Wi-Fi & Ağ'**
  String get vaultWifiSubLabel;

  /// No description provided for @vaultInstallationSubLabel.
  ///
  /// In tr, this message translates to:
  /// **'⚡ Tesisat & Abonelik'**
  String get vaultInstallationSubLabel;

  /// No description provided for @vaultGeneralSubLabel.
  ///
  /// In tr, this message translates to:
  /// **'ℹ️ Genel Ev Bilgisi'**
  String get vaultGeneralSubLabel;

  /// No description provided for @contactUpdatedToast.
  ///
  /// In tr, this message translates to:
  /// **'Numara güncellendi! ✅'**
  String get contactUpdatedToast;

  /// No description provided for @contactAddedToast.
  ///
  /// In tr, this message translates to:
  /// **'Yeni numara eklendi! ✅'**
  String get contactAddedToast;

  /// No description provided for @callFailedCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Arama başlatılamadı, telefon kopyalandı! 📋 ({phone})'**
  String callFailedCopiedToast(String phone);

  /// No description provided for @phoneCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Telefon kopyalandı: {phone}'**
  String phoneCopiedToast(String phone);

  /// No description provided for @contactCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Numara kopyalandı! 📋 ({phone})'**
  String contactCopiedToast(String phone);

  /// No description provided for @docNoFileAttached.
  ///
  /// In tr, this message translates to:
  /// **'Bu belgeye ait ekli bir dosya bulunmuyor.'**
  String get docNoFileAttached;

  /// No description provided for @docOpenError.
  ///
  /// In tr, this message translates to:
  /// **'Belge açılırken hata oluştu: {error}'**
  String docOpenError(Object error);

  /// No description provided for @docCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Belge bilgileri panoya kopyalandı! 📋'**
  String get docCopiedToast;

  /// No description provided for @openViewTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Aç / Görüntüle'**
  String get openViewTooltip;

  /// No description provided for @shareDownloadTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş / İndir'**
  String get shareDownloadTooltip;

  /// No description provided for @existingFileLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mevcut dosya'**
  String get existingFileLabel;

  /// No description provided for @valuePrefix.
  ///
  /// In tr, this message translates to:
  /// **'Değer: '**
  String get valuePrefix;

  /// No description provided for @infoCopiedToast.
  ///
  /// In tr, this message translates to:
  /// **'Bilgi kopyalandı! 📋 ({value})'**
  String infoCopiedToast(String value);

  /// No description provided for @maintenanceNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Bakım adı zorunludur.'**
  String get maintenanceNameRequired;

  /// No description provided for @maintenanceAddedToast.
  ///
  /// In tr, this message translates to:
  /// **'Bakım görevi eklendi! 🛠️'**
  String get maintenanceAddedToast;

  /// No description provided for @recipesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yemek Tarifleri'**
  String get recipesTitle;

  /// No description provided for @recipesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Ailenizin tariflerini saklayın, tek tıkla malzemeleri alışveriş listesine aktarın.'**
  String get recipesSubtitle;

  /// No description provided for @addRecipeBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tarif Ekle'**
  String get addRecipeBtn;

  /// No description provided for @recipesLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Tarifler yüklenemedi.'**
  String get recipesLoadError;

  /// No description provided for @searchRecipeHint.
  ///
  /// In tr, this message translates to:
  /// **'Tarif veya malzeme ara...'**
  String get searchRecipeHint;

  /// No description provided for @noRecipesYetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Henüz Tarif Eklenmedi'**
  String get noRecipesYetTitle;

  /// No description provided for @noRecipesFoundTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tarif Bulunamadı'**
  String get noRecipesFoundTitle;

  /// No description provided for @addFirstRecipeDesc.
  ///
  /// In tr, this message translates to:
  /// **'İlk aile tarifinizi eklemek için \"Tarif Ekle\" butonuna dokunun.'**
  String get addFirstRecipeDesc;

  /// No description provided for @selectAtLeastOneIngredient.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen alışveriş listesine eklenecek en az bir malzeme seçin.'**
  String get selectAtLeastOneIngredient;

  /// No description provided for @ingredientsAddedToShoppingToast.
  ///
  /// In tr, this message translates to:
  /// **'{count} malzeme Alışveriş Listesine eklendi! 🛒'**
  String ingredientsAddedToShoppingToast(int count);

  /// No description provided for @deleteRecipeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tarifi Sil'**
  String get deleteRecipeTitle;

  /// No description provided for @deleteRecipeConfirm.
  ///
  /// In tr, this message translates to:
  /// **'\"{title}\" tarifini silmek istediğinize emin misiniz?'**
  String deleteRecipeConfirm(String title);

  /// No description provided for @recipeFetchError.
  ///
  /// In tr, this message translates to:
  /// **'Tarif bilgisi alınamadı: {error}'**
  String recipeFetchError(Object error);

  /// No description provided for @recipeNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Tarif bulunamadı.'**
  String get recipeNotFound;

  /// No description provided for @ingredientsCountHeader.
  ///
  /// In tr, this message translates to:
  /// **'Malzemeler ({count})'**
  String ingredientsCountHeader(int count);

  /// No description provided for @deselectAll.
  ///
  /// In tr, this message translates to:
  /// **'Seçimleri Kaldır'**
  String get deselectAll;

  /// No description provided for @selectAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü Seç'**
  String get selectAll;

  /// No description provided for @addIngredientsToShoppingBtn.
  ///
  /// In tr, this message translates to:
  /// **'Malzemeleri Alışveriş Listesine Ekle'**
  String get addIngredientsToShoppingBtn;

  /// No description provided for @preparationHeader.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlanışı'**
  String get preparationHeader;

  /// No description provided for @noStepsAdded.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlanış adımları eklenmemiş.'**
  String get noStepsAdded;

  /// No description provided for @prepLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlama'**
  String get prepLabel;

  /// No description provided for @cookLabel.
  ///
  /// In tr, this message translates to:
  /// **'Pişirme'**
  String get cookLabel;

  /// No description provided for @servingsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Porsiyon'**
  String get servingsLabel;

  /// No description provided for @minutesShort.
  ///
  /// In tr, this message translates to:
  /// **'dk'**
  String get minutesShort;

  /// No description provided for @servingsUnit.
  ///
  /// In tr, this message translates to:
  /// **'{count} Kişi'**
  String servingsUnit(int count);

  /// No description provided for @servingsCardUnit.
  ///
  /// In tr, this message translates to:
  /// **'{count} Kişilik'**
  String servingsCardUnit(int count);

  /// No description provided for @ingredientsCardUnit.
  ///
  /// In tr, this message translates to:
  /// **'{count} Malzeme'**
  String ingredientsCardUnit(int count);

  /// No description provided for @addAtLeastOneIngredient.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen en az bir malzeme ekleyin.'**
  String get addAtLeastOneIngredient;

  /// No description provided for @editRecipeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tarifi Düzenle'**
  String get editRecipeTitle;

  /// No description provided for @newRecipeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Tarif Ekle'**
  String get newRecipeTitle;

  /// No description provided for @recipeNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tarif Adı'**
  String get recipeNameLabel;

  /// No description provided for @recipeNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Mercimek Çorbası, Karnıyarık...'**
  String get recipeNameHint;

  /// No description provided for @recipeNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Tarif adı zorunludur.'**
  String get recipeNameRequired;

  /// No description provided for @recipeDescOptional.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama (İsteğe Bağlı)'**
  String get recipeDescOptional;

  /// No description provided for @recipeDescHint.
  ///
  /// In tr, this message translates to:
  /// **'Kısa bilgi...'**
  String get recipeDescHint;

  /// No description provided for @prepTimeMinLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlama (dk)'**
  String get prepTimeMinLabel;

  /// No description provided for @cookTimeMinLabel.
  ///
  /// In tr, this message translates to:
  /// **'Pişirme (dk)'**
  String get cookTimeMinLabel;

  /// No description provided for @imageUrlOptionalLabel.
  ///
  /// In tr, this message translates to:
  /// **'Görsel URL (İsteğe Bağlı)'**
  String get imageUrlOptionalLabel;

  /// No description provided for @ingredientsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Malzemeler'**
  String get ingredientsLabel;

  /// No description provided for @addIngredientBtn.
  ///
  /// In tr, this message translates to:
  /// **'Malzeme Ekle'**
  String get addIngredientBtn;

  /// No description provided for @ingredientNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Malzeme adı (örn: Un)'**
  String get ingredientNameHint;

  /// No description provided for @ingredientAmountHint.
  ///
  /// In tr, this message translates to:
  /// **'Miktar (örn: 2)'**
  String get ingredientAmountHint;

  /// No description provided for @ingredientUnitHint.
  ///
  /// In tr, this message translates to:
  /// **'Birim (su bardağı)'**
  String get ingredientUnitHint;

  /// No description provided for @preparationStepsHeader.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlanış Adımları'**
  String get preparationStepsHeader;

  /// No description provided for @addStepBtn.
  ///
  /// In tr, this message translates to:
  /// **'Adım Ekle'**
  String get addStepBtn;

  /// No description provided for @stepDescHint.
  ///
  /// In tr, this message translates to:
  /// **'{step}. Adım açıklaması...'**
  String stepDescHint(int step);

  /// No description provided for @createRecipeBtn.
  ///
  /// In tr, this message translates to:
  /// **'Tarifi Oluştur'**
  String get createRecipeBtn;

  /// No description provided for @recipeCatMain.
  ///
  /// In tr, this message translates to:
  /// **'Ana Yemek'**
  String get recipeCatMain;

  /// No description provided for @recipeCatSoup.
  ///
  /// In tr, this message translates to:
  /// **'Çorba'**
  String get recipeCatSoup;

  /// No description provided for @recipeCatDessert.
  ///
  /// In tr, this message translates to:
  /// **'Tatlı'**
  String get recipeCatDessert;

  /// No description provided for @recipeCatSalad.
  ///
  /// In tr, this message translates to:
  /// **'Salata'**
  String get recipeCatSalad;

  /// No description provided for @recipeCatBreakfast.
  ///
  /// In tr, this message translates to:
  /// **'Kahvaltılık'**
  String get recipeCatBreakfast;

  /// No description provided for @recipeCatPastry.
  ///
  /// In tr, this message translates to:
  /// **'Hamur İşi'**
  String get recipeCatPastry;

  /// No description provided for @recipeCatSnack.
  ///
  /// In tr, this message translates to:
  /// **'Atıştırmalık'**
  String get recipeCatSnack;

  /// No description provided for @shoppingListLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Liste yüklenemedi.'**
  String get shoppingListLoadError;

  /// No description provided for @installmentsProgress.
  ///
  /// In tr, this message translates to:
  /// **'{current}. taksit / {total} taksit'**
  String installmentsProgress(int current, int total);

  /// No description provided for @savedInstallmentsToast.
  ///
  /// In tr, this message translates to:
  /// **'{count} taksit olarak kaydedildi!'**
  String savedInstallmentsToast(int count);

  /// No description provided for @monthlyInstallmentBreakdown.
  ///
  /// In tr, this message translates to:
  /// **'{count} × {amount} {currency} / ay'**
  String monthlyInstallmentBreakdown(int count, String amount, String currency);

  /// No description provided for @pdfTransactionDetailsHeader.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Detayları ({count} Kalem)'**
  String pdfTransactionDetailsHeader(int count);

  /// No description provided for @notifExpExpiredBody.
  ///
  /// In tr, this message translates to:
  /// **'{title} ürününün son kullanma tarihi bugün doluyor! ({location})'**
  String notifExpExpiredBody(String title, String location);

  /// No description provided for @notifExpSoonBody.
  ///
  /// In tr, this message translates to:
  /// **'{title} ürününün son kullanma tarihine {days} gün kaldı. ({location})'**
  String notifExpSoonBody(String title, int days, String location);

  /// No description provided for @notifWarrantyExpiredBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} ({brand}) ürününün garantisi bugün doluyor!'**
  String notifWarrantyExpiredBody(String name, String brand);

  /// No description provided for @notifWarrantySoonBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} ({brand}) ürününün garantisinin bitmesine {days} gün kaldı.'**
  String notifWarrantySoonBody(String name, String brand, int days);

  /// No description provided for @notifMaintenanceTodayBody.
  ///
  /// In tr, this message translates to:
  /// **'{title} için bakım günü bugün!'**
  String notifMaintenanceTodayBody(String title);

  /// No description provided for @notifMaintenanceSoonBody.
  ///
  /// In tr, this message translates to:
  /// **'{title} periyodik bakıma {days} gün kaldı.'**
  String notifMaintenanceSoonBody(String title, int days);

  /// No description provided for @inviteCodeNotFoundError.
  ///
  /// In tr, this message translates to:
  /// **'Girdiğiniz \"{code}\" davet koduna ait bir ev bulunamadı.'**
  String inviteCodeNotFoundError(String code);

  /// No description provided for @expenseAddedToast.
  ///
  /// In tr, this message translates to:
  /// **'Harcama eklendi!'**
  String get expenseAddedToast;

  /// No description provided for @cardNoteHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Bonus, World, QNB...'**
  String get cardNoteHint;

  /// No description provided for @pdfReportTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ev Asistanı - Finans ve Nakit Akış Raporu'**
  String get pdfReportTitle;

  /// No description provided for @pdfColTitle.
  ///
  /// In tr, this message translates to:
  /// **'İşlem Başlığı'**
  String get pdfColTitle;

  /// No description provided for @pdfColType.
  ///
  /// In tr, this message translates to:
  /// **'Tür'**
  String get pdfColType;

  /// No description provided for @pdfColCategory.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get pdfColCategory;

  /// No description provided for @pdfColAmount.
  ///
  /// In tr, this message translates to:
  /// **'Tutar'**
  String get pdfColAmount;

  /// No description provided for @pdfColStatus.
  ///
  /// In tr, this message translates to:
  /// **'Durum'**
  String get pdfColStatus;

  /// No description provided for @pdfColDate.
  ///
  /// In tr, this message translates to:
  /// **'Tarih'**
  String get pdfColDate;

  /// No description provided for @pdfStatusPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi'**
  String get pdfStatusPaid;

  /// No description provided for @pdfStatusPending.
  ///
  /// In tr, this message translates to:
  /// **'Bekliyor'**
  String get pdfStatusPending;

  /// No description provided for @pdfReportFileName.
  ///
  /// In tr, this message translates to:
  /// **'Ev_Asistani_Finans_Raporu.pdf'**
  String get pdfReportFileName;

  /// No description provided for @incomeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Gelir'**
  String get incomeLabel;

  /// No description provided for @expenseLabel.
  ///
  /// In tr, this message translates to:
  /// **'Gider'**
  String get expenseLabel;

  /// No description provided for @homeFallbackTitle.
  ///
  /// In tr, this message translates to:
  /// **'Evim'**
  String get homeFallbackTitle;

  /// No description provided for @proCashFlowBannerTitle.
  ///
  /// In tr, this message translates to:
  /// **'Serbest Nakit Akışını Görmek İçin PRO\'ya Geç'**
  String get proCashFlowBannerTitle;

  /// No description provided for @proCashFlowBannerSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Aylık net nakit akışınızı ve kullanılabilir bütçenizi anlık grafiklerle takip edin.'**
  String get proCashFlowBannerSubtitle;

  /// No description provided for @notifExpirationChannelName.
  ///
  /// In tr, this message translates to:
  /// **'Son Kullanma Tarihi Uyarıları'**
  String get notifExpirationChannelName;

  /// No description provided for @notifExpirationChannelDesc.
  ///
  /// In tr, this message translates to:
  /// **'Son kullanma tarihi yaklaşan ürünler için zamanlanmış uyarılar.'**
  String get notifExpirationChannelDesc;

  /// No description provided for @notifWarrantyChannelName.
  ///
  /// In tr, this message translates to:
  /// **'Garanti Bitiş Uyarıları'**
  String get notifWarrantyChannelName;

  /// No description provided for @notifWarrantyChannelDesc.
  ///
  /// In tr, this message translates to:
  /// **'Garanti süresi dolmak üzere olan ürünler için zamanlanmış uyarılar.'**
  String get notifWarrantyChannelDesc;

  /// No description provided for @notifMaintenanceChannelName.
  ///
  /// In tr, this message translates to:
  /// **'Periyodik Bakım Uyarıları'**
  String get notifMaintenanceChannelName;

  /// No description provided for @notifMaintenanceChannelDesc.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan periyodik bakımlar için zamanlanmış uyarılar.'**
  String get notifMaintenanceChannelDesc;

  /// No description provided for @notifExpExpiredTitle.
  ///
  /// In tr, this message translates to:
  /// **'⚠️ Son Kullanma Tarihi Doldu!'**
  String get notifExpExpiredTitle;

  /// No description provided for @notifExpSoonTitle.
  ///
  /// In tr, this message translates to:
  /// **'⏳ SKT Yaklaşıyor!'**
  String get notifExpSoonTitle;

  /// No description provided for @notifWarrantyExpiredTitle.
  ///
  /// In tr, this message translates to:
  /// **'⚠️ Garanti Süresi Bitti!'**
  String get notifWarrantyExpiredTitle;

  /// No description provided for @notifWarrantySoonTitle.
  ///
  /// In tr, this message translates to:
  /// **'🛡️ Garanti Bitişi Yaklaşıyor!'**
  String get notifWarrantySoonTitle;

  /// No description provided for @notifMaintenanceTitle.
  ///
  /// In tr, this message translates to:
  /// **'🛠️ Periyodik Bakım Hatırlatıcısı'**
  String get notifMaintenanceTitle;

  /// No description provided for @roleOwnerLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ev Sahibi'**
  String get roleOwnerLabel;

  /// No description provided for @roleAdminLabel.
  ///
  /// In tr, this message translates to:
  /// **'Yönetici'**
  String get roleAdminLabel;

  /// No description provided for @roleMemberLabel.
  ///
  /// In tr, this message translates to:
  /// **'Üye'**
  String get roleMemberLabel;

  /// No description provided for @emailNotVerifiedSignInError.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen önce e-posta adresinize gönderilen onay bağlantısına tıklayın.'**
  String get emailNotVerifiedSignInError;

  /// No description provided for @invalidInviteCodeError.
  ///
  /// In tr, this message translates to:
  /// **'Geçersiz davet kodu.'**
  String get invalidInviteCodeError;

  /// No description provided for @iconPhone.
  ///
  /// In tr, this message translates to:
  /// **'Telefon'**
  String get iconPhone;

  /// No description provided for @iconAc.
  ///
  /// In tr, this message translates to:
  /// **'Klima'**
  String get iconAc;

  /// No description provided for @iconCamera.
  ///
  /// In tr, this message translates to:
  /// **'Kamera'**
  String get iconCamera;

  /// No description provided for @iconAudio.
  ///
  /// In tr, this message translates to:
  /// **'Ses Sistemi'**
  String get iconAudio;

  /// No description provided for @iconWatch.
  ///
  /// In tr, this message translates to:
  /// **'Saat/Wearable'**
  String get iconWatch;

  /// No description provided for @iconMeat.
  ///
  /// In tr, this message translates to:
  /// **'Et'**
  String get iconMeat;

  /// No description provided for @iconEgg.
  ///
  /// In tr, this message translates to:
  /// **'Yumurta'**
  String get iconEgg;

  /// No description provided for @iconSauce.
  ///
  /// In tr, this message translates to:
  /// **'Sos'**
  String get iconSauce;

  /// No description provided for @iconVegetable.
  ///
  /// In tr, this message translates to:
  /// **'Sebze'**
  String get iconVegetable;

  /// No description provided for @iconBread.
  ///
  /// In tr, this message translates to:
  /// **'Ekmek'**
  String get iconBread;

  /// No description provided for @iconCheese.
  ///
  /// In tr, this message translates to:
  /// **'Peynir'**
  String get iconCheese;

  /// No description provided for @iconFruit.
  ///
  /// In tr, this message translates to:
  /// **'Meyve'**
  String get iconFruit;

  /// No description provided for @generateNewInviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Davet Kodu Oluştur'**
  String get generateNewInviteCode;

  /// No description provided for @copyInviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodunu Kopyala'**
  String get copyInviteCode;

  /// No description provided for @inviteCodeExpiresIn.
  ///
  /// In tr, this message translates to:
  /// **'Kalan süre: {time}'**
  String inviteCodeExpiresIn(String time);

  /// No description provided for @inviteCodeExpiredLabel.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodunun süresi doldu'**
  String get inviteCodeExpiredLabel;

  /// No description provided for @noActiveInviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Henüz aktif davet kodu yok. 15 dakika geçerli tek kullanımlık kod oluşturun.'**
  String get noActiveInviteCode;

  /// No description provided for @inviteCodeSingleUseHint.
  ///
  /// In tr, this message translates to:
  /// **'Tek kullanımlıktır • Yeni kod eskisini geçersiz kılar'**
  String get inviteCodeSingleUseHint;

  /// No description provided for @inviteCodeOwnerOnlyHint.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodunu yalnızca aile sahibi oluşturabilir.'**
  String get inviteCodeOwnerOnlyHint;

  /// No description provided for @inviteCodeGeneratedToast.
  ///
  /// In tr, this message translates to:
  /// **'Yeni davet kodu oluşturuldu (15 dk geçerli).'**
  String get inviteCodeGeneratedToast;

  /// No description provided for @inviteCodeExpiredError.
  ///
  /// In tr, this message translates to:
  /// **'Bu davet kodunun süresi dolmuş. Aile sahibinden yeni bir kod isteyin.'**
  String get inviteCodeExpiredError;

  /// No description provided for @inviteCodeUsedError.
  ///
  /// In tr, this message translates to:
  /// **'Bu davet kodu daha önce kullanılmış. Aile sahibinden yeni bir kod isteyin.'**
  String get inviteCodeUsedError;

  /// No description provided for @inviteCodeInvalidError.
  ///
  /// In tr, this message translates to:
  /// **'Geçersiz davet kodu. Kodu kontrol edip tekrar deneyin.'**
  String get inviteCodeInvalidError;

  /// No description provided for @inviteAlreadyInFamilyError.
  ///
  /// In tr, this message translates to:
  /// **'Zaten başka bir ailenin üyesisiniz. Önce mevcut aileden ayrılın.'**
  String get inviteAlreadyInFamilyError;

  /// No description provided for @inviteAlreadyMemberError.
  ///
  /// In tr, this message translates to:
  /// **'Zaten bu ailenin üyesisiniz.'**
  String get inviteAlreadyMemberError;

  /// No description provided for @inviteRateLimitedError.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla deneme yaptınız. Lütfen biraz bekleyip tekrar deneyin.'**
  String get inviteRateLimitedError;

  /// No description provided for @inviteOwnerOnlyError.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlemi yalnızca aile sahibi yapabilir.'**
  String get inviteOwnerOnlyError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'az',
    'de',
    'el',
    'en',
    'es',
    'fr',
    'pt',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'az':
      return AppLocalizationsAz();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'pt':
      return AppLocalizationsPt();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
