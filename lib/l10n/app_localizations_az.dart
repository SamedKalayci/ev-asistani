// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appName => 'Ev köməkçisi';

  @override
  String get languageSelection => 'Dil seçimi';

  @override
  String get languageSelectionSubtitle => 'Tətbiq dilini dəyişin';

  @override
  String get currencySelection => 'Valyuta';

  @override
  String get currencySelectionSubtitle =>
      'Büdcə və maliyyə ekranları üçün valyuta seçin';

  @override
  String get preferencesAndSettings => 'Üstünlüklər və Tənzimləmələr';

  @override
  String get notificationSettings => 'Bildiriş Tənzimləmələri';

  @override
  String get notificationSettingsSubtitle => 'Sistem bildirişlərini idarə edin';

  @override
  String get about => 'Haqqında';

  @override
  String get aboutSubtitle => 'Ev köməkçisi v1.1.0 (Firebase Aktiv)';

  @override
  String get developerLabel => 'İnkişafçı: Samed Kalaycı';

  @override
  String get aboutDescription => 'Təsvir: Ağıllı ev təşkilatı.';

  @override
  String get allRightsReserved =>
      '© 2026 Ev Köməkçisi. Bütün hüquqlar qorunur.';

  @override
  String get privacyPolicy => 'Məxfilik Siyasəti və Şərtlər';

  @override
  String get privacyPolicySubtitle => 'Hüquqi məlumatları nəzərdən keçirin';

  @override
  String get signOut => 'Çıxış et';

  @override
  String get signOutSubtitle => 'Hesabınızdan təhlükəsiz çıxış edin';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountSubtitle =>
      'Hesabınızı və məlumatlarınızı həmişəlik silin';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get save => 'Yadda saxla';

  @override
  String get confirm => 'Təsdiqlə';

  @override
  String get selectLanguage => 'Dili seçin';

  @override
  String get turkish => 'Türkcə';

  @override
  String get english => 'İngiliscə';

  @override
  String get german => 'Almanca';

  @override
  String get spanish => 'İspanca';

  @override
  String get french => 'Fransızca';

  @override
  String get azerbaijani => 'Azərbaycan dili';

  @override
  String get greek => 'Yunan dili';

  @override
  String get portuguese => 'Portuqal dili';

  @override
  String get navHome => 'Ana Səhifə';

  @override
  String get navInventory => 'İnventar';

  @override
  String get navShopping => 'Alış-veriş';

  @override
  String get navFinance => 'Maliyyə';

  @override
  String get navProfile => 'Profil';

  @override
  String get shoppingListTitle => 'Alış-veriş Siyahısı';

  @override
  String get toBuyTab => 'Alınacaqlar';

  @override
  String get purchasedTab => 'Alınanlar';

  @override
  String get clearCompleted => 'Təmizlə';

  @override
  String get newProductHint => 'Yeni məhsul əlavə et...';

  @override
  String itemsCount(int count) {
    return '$count Məhsul';
  }

  @override
  String get addShoppingItemTitle => 'Siyahıya Məhsul Əlavə Et';

  @override
  String get productNameLabel => 'Məhsulun Adı';

  @override
  String get productNameHint => 'Məsələn: Süd, Çörək, Yumurta...';

  @override
  String get addToListBtn => 'Siyahıya Əlavə Et';

  @override
  String itemAddedToast(String name) {
    return '\"$name\" alış-veriş siyahısına əlavə olundu! 🛒';
  }

  @override
  String get emptyShoppingList => 'Alış-veriş siyahınız boşdur.';

  @override
  String get financeOverviewTab => 'Ümumi Baxış';

  @override
  String get householdWalletTab => 'Ev Pulqabısı';

  @override
  String get accountsTab => 'Hesablar';

  @override
  String get viewSummary => 'Xülasəyə Bax';

  @override
  String get incomeExpenseBalance => 'Gəlir/Xərc Balansı';

  @override
  String get totalIncome => 'Ümumi Gəlir';

  @override
  String get totalExpense => 'Ümumi Xərc';

  @override
  String get personalExpenses => 'Fərdi Xərclər';

  @override
  String get noAccountYet => 'Hələ ki hesab əlavə edilməyib.';

  @override
  String get paymentSchedule => 'Ödəniş Təqvimi';

  @override
  String get realizedPayments => 'Həyata Keçirilənlər';

  @override
  String get accountScheduleHeader => 'Hesab / Təqvim';

  @override
  String get monthlyFreeBudget => 'Qalan Sərbəst Büdcə';

  @override
  String get quickAddExpense => 'Tez Xərc Əlavə Et';

  @override
  String greetingUser(String name) {
    return 'Salam, $name';
  }

  @override
  String get quickAdd => 'Tez Əlavə Et';

  @override
  String get expiringSoonTitle => 'Yararlılıq Müddəti Bitənlər';

  @override
  String get warrantiesExpiringTitle => 'Zəmanəti Bitənlər';

  @override
  String get shoppingSummaryTitle => 'Alış-veriş Siyahısı Xülasəsi';

  @override
  String get viewAll => 'Hamısına Bax';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Təcili Məhsul';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Təcili Zəmanət';
  }

  @override
  String get inventoryTitle => 'Ev İnventarı';

  @override
  String get expirationTab => 'Yararlılıq';

  @override
  String get warrantyTab => 'Zəmanət';

  @override
  String get vaultTab => 'Seyf';

  @override
  String get addExpirationItem => 'Məhsul Əlavə Et';

  @override
  String get addWarrantyItem => 'Zəmanət Əlavə Et';

  @override
  String get periodicMaintenance => 'Dövri Xidmət Təqvimi';

  @override
  String get homeGuideWifi => 'Ev Bələdçisi və Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Evlə bağlı vacib sənədlər və təcili nömrələr şifrələnərək qorunur.';

  @override
  String get myHomeAndFamily => 'Evim və Ailə İdarəetməsi';

  @override
  String get inviteCode => 'Dəvət Kodu';

  @override
  String get familyMembers => 'Ailə Üvləri';

  @override
  String get proMember => 'PRO Üvü';

  @override
  String get proHouseOwner => 'PRO Ev Sahibi';

  @override
  String get houseOwner => 'Ev Sahibi';

  @override
  String get legalSection => 'Hüquqi';

  @override
  String get legalAndInfo => 'Hüquqi & Məlumat';

  @override
  String get accountActions => 'Hesab Əməliyyatları';

  @override
  String get removeAdsTitle => 'Reklamları Sil (Ad-Free)';

  @override
  String memberCount(int count) {
    return '$count Üzv';
  }

  @override
  String get removeAdsSubtitle =>
      'Bütün ailəniz üçün keçid reklamlarını silin.';

  @override
  String get removeAdsActive => 'Reklamsız Versiya Aktivdir ✅';

  @override
  String get specialPriceOffer => 'Xüsusi Qiymət! Sadece bir kofe qiymətinə.';

  @override
  String get buyNow => 'İndi Al';

  @override
  String get restorePurchases => 'Alışları Bərpa Et';

  @override
  String get introPopupTitle => 'Proqramı Reklamsız İşlədin!';

  @override
  String get introPopupDesc =>
      'Birdəfəlik kiçik ödənişlə bütün reklamları həmişəlik ləğv edin.';

  @override
  String get skipForNow => 'Hələlik Keç';

  @override
  String get shoppingListSubtitle =>
      'Alınacaq və alınan məhsulları rahatlıqla izləyin.';

  @override
  String get clearCompletedConfirmTitle => 'Alınanları Təmizlə';

  @override
  String get clearCompletedConfirmDesc =>
      'Bütün alınan məhsullar siyahıdan çıxarılacaq. Davam edilsin?';

  @override
  String get emptyShoppingListDesc =>
      'Çörək, süd, meyvə kimi ehtiyacınız olan məhsulları yuxarıdakı sahədən əlavə edə bilərsiniz.';

  @override
  String get allPurchasedMessage => 'Bütün məhsullar alındı! 🎉';

  @override
  String get delete => 'Sil';

  @override
  String get accountTypeCash => 'Nağd';

  @override
  String get accountTypeBank => 'Bank';

  @override
  String get accountTypeCreditCard => 'Kredit Kartı';

  @override
  String get accountTypeDebtCredit => 'Cari (Borc/Alacaq)';

  @override
  String statementCutoff(String day) {
    return 'Qəbz kəsimi: $day';
  }

  @override
  String get planBudget => 'Büdcəni Planla';

  @override
  String get categoryBudgets => 'Kateqoriya Büdcələri';

  @override
  String get noBudgetsSet => 'Hələ heç bir büdcə hədəfi təyin etməmisiniz.';

  @override
  String get limitExceeded => 'Limit aşıldı!';

  @override
  String get noExpensesPeriod => 'Bu dövrdə xərc yoxdur.';

  @override
  String get expenseHistory => 'Xərc Tarixçəsi';

  @override
  String get noRecordsFound => 'Qeyd tapılmadı.';

  @override
  String get financeManagementPro => 'Maliyyə İdarəetməsi PRO';

  @override
  String get financeProDesc =>
      'Bütün gəlir, xərc və bank hesablarını idarə etmək üçün PRO-ya yüksəldin.';

  @override
  String get expirationTitle => 'Son İstifadə Tarixləri';

  @override
  String get freshnessSubtitle =>
      'Enventarınızdakı məhsulların təravətini izləyin.';

  @override
  String get searchProductLocationHint => 'Məhsul adı və ya məkan axtar...';

  @override
  String get clearExpired => 'Vaxtı Bitənləri Təmizlə';

  @override
  String get noProductsYet => 'Hələ Məhsul Yoxdur';

  @override
  String get noProductsFound => 'Məhsul Tapılmadı';

  @override
  String get addFirstProductDesc =>
      'İlk məhsulu əlavə etmək üçün \"Məhsul Əlavə Et\" düyməsinə basın.';

  @override
  String get noMatchingProductsDesc => 'Axtarışa uyğun məhsul tapılmadı.';

  @override
  String get clearFilters => 'Filtrləri Təmizlə';

  @override
  String get expirationDateLabel => 'Son İstifadə';

  @override
  String get trashAndShopping => 'Zibilə At və Alış-verişə Əlavə Et';

  @override
  String get warrantyTrackingTitle => 'Zəmanət İzləməsi';

  @override
  String get warrantySubtitle => 'Cihazlarınızın zəmanət müddətini izləyin.';

  @override
  String get searchDeviceBrandHint => 'Cihaz, marka və ya mağaza axtar...';

  @override
  String get noWarrantyRecordsYet => 'Hələ Zəmanət Qeydi Yoxdur';

  @override
  String get noWarrantyRecordsFound => 'Zəmanət Qeydi Tapılmadı';

  @override
  String get addFirstWarrantyDesc =>
      'İlk zəmanət qeydini əlavə etmək üçün \"Zəmanət Əlavə Et\" düyməsinə basın.';

  @override
  String get noMatchingWarrantiesDesc => 'Axtarışa uyğun qeyd tapılmadı.';

  @override
  String get documentsAndWarranties => 'Sənədlər və Zəmanətlər';

  @override
  String get serviceAndEmergencyNumbers => 'Servis və Təcili Nömrələr';

  @override
  String get uploadDocument => 'Sənəd Yüklə';

  @override
  String get noDocumentsTitle => 'Sənəd Tapılmadı';

  @override
  String get noDocumentsDesc => 'Vacib sənədlərinizi təhlükəsiz saxlayın.';

  @override
  String get uploadFirstDocument => 'İlk Sənədi Yüklə';

  @override
  String get addNumber => 'Nömrə Əlavə Et';

  @override
  String get noEmergencyContactsTitle => 'Qeydli Nömrə Yoxdur';

  @override
  String get noEmergencyContactsDesc =>
      'Təcili zəng üçün kontakları əlavə edin.';

  @override
  String get addFirstNumber => 'İlk Nömrəni Əlavə Et';

  @override
  String get call => 'Zəng Et';

  @override
  String get copy => 'Kopyala';

  @override
  String get newMaintenanceTask => 'Yeni Baxış Tapşırığı';

  @override
  String get maintenanceTitleLabel => 'Baxış Adı';

  @override
  String get maintenanceTitleHint => 'Məs: Kombi illik baxış';

  @override
  String get descriptionLabel => 'Təsvir / Təfərrüatlar';

  @override
  String get descriptionHint => 'Məs: Filtrlər yuyulacaq.';

  @override
  String get scheduledDateLabel => 'Planlaşdırılan Baxış Tarixi';

  @override
  String get saveTask => 'Tapşırığı Yadda Saxla';

  @override
  String get addHomeInfo => '+ Ev Məlumatı Əlavə Et';

  @override
  String get noGuideTitle => 'Rəhbər Məlumatı Yoxdur';

  @override
  String get noGuideDesc =>
      'Wi-Fi parollarını ailə üzvləri ilə anında paylaşın.';

  @override
  String get deleteItem => 'Sil';

  @override
  String get deleteConfirmDesc => 'həmişəlik silinəcək.';

  @override
  String get addWarranty => 'Zəmanət Əlavə Et';

  @override
  String get addMaintenanceTask => 'Baxış Əlavə Et';

  @override
  String get noMaintenanceTasksTitle => 'Baxış Tapşırığı Yoxdur';

  @override
  String get noMaintenanceTasksDesc =>
      'Xatırlatmalar almaq üçün baxış tapşırıqları əlavə edin.';

  @override
  String get addFirstMaintenanceTask => 'İlk Baxış Tapşırığını Əlavə Et';

  @override
  String get consentByContinuing => 'Davam edərək ';

  @override
  String get consentTermsAndPrivacy => 'İstifadə Şərtləri və Məxfilik Siyasəti';

  @override
  String get consentAcceptSuffix => '-ni qəbul etmiş olursunuz.';

  @override
  String get registerConsentPrefix => '';

  @override
  String get registerConsentSuffix => ' oxudum və qəbul edirəm.';

  @override
  String get registerConsentError =>
      'Davam etmək üçün şərtləri qəbul etməlisiniz.';

  @override
  String get addProduct => 'Məhsul Əlavə Et';

  @override
  String get perMonthSuffix => '/ bu ay';

  @override
  String get freeBudgetDescription =>
      'Aylıq xalis gəlirdən sabit xərclər çıxıldıqdan sonra qalan məbləğ.';

  @override
  String get viewDetails => 'Ətraflı Bax';

  @override
  String get everythingLooksGood => 'Evində hər şey qaydasında görünür.';

  @override
  String get statusAll => 'Hamısı';

  @override
  String get statusExpiredChip => 'Tarixi Keçənlər';

  @override
  String get statusCriticalChip => 'Kritik';

  @override
  String get statusUpcomingChip => 'Yaxınlaşanlar';

  @override
  String get statusSafeChip => 'Təhlükəsiz';

  @override
  String get statusExpired => 'Tarixi Keçib';

  @override
  String get statusToday => 'Bu Gün Son';

  @override
  String daysLeft(int count) {
    return '$count Gün Qaldı';
  }

  @override
  String get budgetPlanDescription =>
      'Aylıq xərc hədəflərinizi təyin edin. İstəmədiyiniz kateqoriyaları boş buraxa bilərsiniz.';

  @override
  String get categoryDiningOut => 'Yemək / İçmək';

  @override
  String get categoryKitchenGrocery => 'Mətbəx & Market';

  @override
  String get categoryHomeBills => 'Ev & Faturalar';

  @override
  String get categoryShoppingPersonal => 'Alış-veriş & Şəxsi';

  @override
  String get categoryTransport => 'Nəqliyyat';

  @override
  String get categoryEntertainmentSubscriptions => 'Əyləncə & Abunəliklər';

  @override
  String get categoryOther => 'Digər';

  @override
  String get saveBudgets => 'Hədəfləri Yadda Saxla';

  @override
  String get limitAmountHint => 'Limit (₺)';

  @override
  String get financialStatus => 'Maliyyə Vəziyyəti';

  @override
  String get periodYearly => 'İllik';

  @override
  String get periodMonthly => 'Aylıq';

  @override
  String get periodWeekly => 'Həftəlik';

  @override
  String get periodDaily => 'Günlük';

  @override
  String get netStatus => 'Net Vəziyyət';

  @override
  String get yearlyNetStatus => 'İllik Net Vəziyyət';

  @override
  String get monthlyNetStatus => 'Aylıq Net Vəziyyət';

  @override
  String get weeklyNetStatus => 'Həftəlik Net Vəziyyət';

  @override
  String get dailyNetStatus => 'Günlük Net Vəziyyət';

  @override
  String get upcomingPendingTransactions =>
      'Gözlənilən Təxirə Salınmış Əməliyyatlar';

  @override
  String get recentTransactions => 'Son Əməliyyatlar';

  @override
  String get futureIncome => 'Gələcək Gəlir';

  @override
  String get upcomingPayment => 'Gözlənilən Ödəniş';

  @override
  String get noTransactionsPeriod => 'Bu dövrdə heç bir əməliyyat yoxdur.';

  @override
  String get budgetPlanUpdated => 'Büdcə hədəfləri yeniləndi!';

  @override
  String get linkAccountTitle => 'Hesabınızı Bağlayın';

  @override
  String get guestModeDesc =>
      'Qonaq rejimindəsiniz. Məlumatlarınızı itirmədən hesabınızı daimi edin.';

  @override
  String get guestModeBottomSheetDesc =>
      'Qonaq rejimindəsiniz. Məlumatlarınızı itirməmək üçün bir giriş üsulu seçərək daimi hesab yaradın.';

  @override
  String get connectionOptions => 'Bağlantı Seçimləri';

  @override
  String get userRoleLabel => 'İstifadəçi';

  @override
  String get anonymousSession => 'Anonim Sessiya';

  @override
  String get notMemberOfFamilyYet => 'Hələ ki bir Ailəyə Bağlı Deyilsiniz';

  @override
  String get notMemberOfHomeYet => 'Hələ ki bir Evə Bağlı Deyilsiniz';

  @override
  String get noHomeSyncDesc =>
      'Məhsul və alış-veriş siyahılarının sinxronizasiyası üçün ev yaradın və ya davət kodu ilə mövcud evə qoşulun.';

  @override
  String get createHome => 'Ev Yaradın';

  @override
  String get enterCode => 'Kodu Daxil Edin';

  @override
  String get createOrJoinHome => 'Ev Yaradın və ya Qoşulun';

  @override
  String get createNewHomeTitle => 'Yeni Ev / Ailə Yaradın';

  @override
  String get createNewHomeDesc =>
      'Evinizə bir ad verin. 1 qısa reklama baxaraq evinizi pulsuz yarada bilərsiniz.';

  @override
  String get homeNameLabel => 'Ev / Ailə Adı';

  @override
  String get homeNameHint => 'Məs: Əliyevlər Ailəsi';

  @override
  String get homeNameRequired => 'Ev adı mütləqdir.';

  @override
  String get roleInHomeLabel => 'Evdəki Rolunuz';

  @override
  String get roleHouseOwner => '👑 Ev Sahibi';

  @override
  String get roleMother => '👨‍👩‍👧 Ana';

  @override
  String get roleFather => '👨‍👩‍👦 Ata';

  @override
  String get roleChild => '👶 Uşaq';

  @override
  String get roleRoommate => '🏠 Ev Yoldaşı';

  @override
  String get roleOtherResident => '🐾 Digər / Sakin';

  @override
  String get noUpcomingExpirationsMessage =>
      'Son istifadə tarixi yaxınlaşan məhsul yoxdur. 👍';

  @override
  String get expirationProductItem => 'Son İstifadə Tarixli Məhsul';

  @override
  String get expirationProductSubtitle =>
      'Soyuducu və ya kilerdəki qida/dərman izlənməsi';

  @override
  String get warrantyDocumentItem => 'Zəmanət Sənədi / Fayl Əlavə Et';

  @override
  String get warrantyDocumentSubtitle =>
      'Məhsul zəmanət sənədləri və məişət texnikası faylları';

  @override
  String get enterQuickExpense => 'Tez Xərc Daxil Et';

  @override
  String get amountLabel => 'Məbləğ';

  @override
  String get amountRequired => 'Zəhmət olmasa məbləğ daxil edin';

  @override
  String get validAmountRequired => 'Düzgün məbləğ daxil edin';

  @override
  String get shortDescriptionLabel => 'Qısa Təsvir';

  @override
  String get shortDescriptionHint => 'Məs: Qəhvə, Market və s.';

  @override
  String get descriptionRequired => 'Təsvir daxil edin';

  @override
  String get categoryLabel => 'Kateqoriya';

  @override
  String get addToPaymentSchedule => 'Ödəniş Təqviminə Əlavə Et';

  @override
  String get editPaymentSchedule => 'Ödəniş Təqvimini Redaktə Et';

  @override
  String get billExpenseOption => 'Qəbz / Xərc';

  @override
  String get incomeCollectionOption => 'Məxaric / Gəlir';

  @override
  String get scheduleTitleLabel => 'Başlıq (məs: İşıq Pulu, Kirayə)';

  @override
  String get titleRequired => 'Zəhmət olmasa başlıq daxil edin';

  @override
  String get dateLabel => 'Tarix';

  @override
  String get bankAccountNameOptional =>
      'Əlaqəli Bank / Hesab Adı (İstəyə Bağlı)';

  @override
  String get markAsPaid => 'Ödənildi Kimi Qeyd Et';

  @override
  String get repeatMonthly => 'Aylıq Təkrarlansın';

  @override
  String get oneTimePaymentNotice => 'Birdəfəlik ödəniş.';

  @override
  String get addToScheduleBtn => 'Təqvimə Əlavə Et';

  @override
  String get addNewDocumentTitle => 'Yeni Sənəd / Fayl Əlavə Et';

  @override
  String get editDocumentTitle => 'Sənədi Redaktə Et';

  @override
  String get documentTitleLabel => 'Sənəd Başlığı';

  @override
  String get documentTitleHint => 'Məs: Çıxarış (Mülkiyyət), Kirayə Müqaviləsi';

  @override
  String get notesDescriptionLabel => 'Təsvir / Qeydlər';

  @override
  String get notesDescriptionHint =>
      'Məs: Sənəd dolabında 2-ci siyirmədə saxlanılır.';

  @override
  String get addFileImage => 'Fayl / Şəkil Əlavə Et';

  @override
  String get selectPhotoDocument => 'Fotoşəkil / Sənəd Seçin';

  @override
  String get saveDocumentBtn => 'Sənədi Yadda Saxla';

  @override
  String get addNewContactTitle => 'Yeni Əlaqə / Servis Nömrəsi Əlavə Et';

  @override
  String get editContactTitle => 'Nömrəni Redaktə Et';

  @override
  String get namePersonLabel => 'Ad / Əlaqəli Şəxs';

  @override
  String get namePersonHint => 'Məs: Usta Həsən, Bina İdarəçiliyi';

  @override
  String get titleCategoryLabel => 'Vəzifə / Kateqoriya';

  @override
  String get titleCategoryHint => 'Məs: Santexnik, Elektrik, Çilingir';

  @override
  String get phoneNumberLabel => 'Telefon Nömrəsi';

  @override
  String get phoneNumberHint => 'Məs: +994 50 123 45 67';

  @override
  String get saveNumberBtn => 'Nömrəni Yadda Saxla';

  @override
  String get summary => 'Xülasə';

  @override
  String get creditCardExpenses => 'Kredit Kartı Xərcləri';

  @override
  String get cashExpenses => 'Nağd Xərclər';

  @override
  String get quickExpenses => 'Cəld Xərclər';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Zəhmət olmasa bir sənəd və ya fotoşəkil seçin.';

  @override
  String get editWarranty => 'Zəmanət Qeydini Redaktə Et';

  @override
  String get productDeviceName => 'Məhsul / Cihaz Adı';

  @override
  String get productDeviceNameHint => 'Məs: Soyuducu, Noutbuk...';

  @override
  String get brand => 'Marka';

  @override
  String get brandHint => 'Məs: Samsung, Apple...';

  @override
  String get store => 'Alınan Mağaza';

  @override
  String get storeHint => 'Məs: Trendyol, Kontakt Home...';

  @override
  String get purchaseDate => 'Alış Tarixi';

  @override
  String get warrantyEndDate => 'Zəmanət Bitmə Tarixi';

  @override
  String get hasInvoice => 'Qəbz / Sənəd Mövcuddur';

  @override
  String get icon => 'İkon';

  @override
  String get optionalNotes => 'Qeydlər (İstəyə Bağlı)';

  @override
  String get optionalNotesHint => 'Əlavə məlumat...';

  @override
  String get invoiceNumberOptional => 'Qəbz Nömrəsi (İstəyə Bağlı)';

  @override
  String get invoiceNumberHint => 'Məs: AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Qəbz Faylını Dəyişdir';

  @override
  String get uploadInvoiceFile => '📸 Qəbz Şəkli / PDF Yüklə';

  @override
  String get saveChanges => 'Dəyişiklikləri Yadda Saxla';

  @override
  String get productNameRequired => 'Məhsul adı mütləqdir.';

  @override
  String get brandRequired => 'Marka mütləqdir.';

  @override
  String get storeRequired => 'Mağaza adı mütləqdir.';

  @override
  String get selectPurchaseDateWarning => 'Zəhmət olmasa alış tarixini seçin.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Zəhmət olmasa zəmanət bitmə tarixini seçin.';

  @override
  String get selectDateHint => 'Tarixi Seçin';

  @override
  String get addNewHomeInfo => 'Yeni Ev Məlumatı Əlavə Et';

  @override
  String get editHomeInfo => 'Ev Məlumatını Redaktə Et';

  @override
  String get categorySelection => 'Kategoriya Seçimi';

  @override
  String get guideTitle => 'Təlimat Başlığı';

  @override
  String get guideTitleHint => 'Məs: Qaz Abunəliyi, Su Kranı, Wi-Fi Parolu';

  @override
  String get importantValueLabel =>
      'Vacib Məlumat / Dəyər (Kopyalamaq üçün Klikləyin)';

  @override
  String get importantValueHint => 'Məs: Abunə No: 123456, Parol: xyz';

  @override
  String get detailedNotesLabel => 'Təsvir / Ətraflı Qeyd';

  @override
  String get detailedNotesHint =>
      'Məs: Sayğac eyvandakı dolabın sağ tərəfindədir.';

  @override
  String get updateInfoBtn => 'Məlumatı Yenilə';

  @override
  String get categoryWifi => '📶 Wi-Fi və Şəbəkə';

  @override
  String get categoryInstallation => '⚡ Quraşdırma və Xidmətlər';

  @override
  String get categoryPasswords => '🔑 Parollar və Kodlar';

  @override
  String get categoryGeneralHome => 'ℹ️ Ümumi Ev Məlumatı';

  @override
  String get themeSelection => 'Tema Seçimi';

  @override
  String get themeSelectionSubtitle =>
      'Tətbiq görünüşünü seçin (Sistem / Açıq / Tünd)';

  @override
  String get themeSystem => 'Sistem (Defolt)';

  @override
  String get themeLight => 'Açıq Tema';

  @override
  String get themeDark => 'Tünd Tema';

  @override
  String get editHomeNameTitle => 'Ev Adını Redaktə Et';

  @override
  String get editHomeNameLabel => 'Ev Adı';

  @override
  String get editHomeNameHint => 'Məs: Əliyevlər Evi';

  @override
  String get homeNameUpdatedToast => 'Ev adı uğurla yeniləndi! 🏠';

  @override
  String get customRoleOption => '✏️ Xüsusi Rol...';

  @override
  String get customRoleHint => 'Rol adını yazın...';

  @override
  String get aboutDeveloper => 'Tərtibatçı: Samed Kalaycı';

  @override
  String get aboutCopyright => '© 2026 Ev Asistanı. Bütün hüquqlar qorunur.';

  @override
  String get addShoppingItemSub =>
      'Çatışmayan ərzaq, təmizlik və ev ehtiyacları';

  @override
  String get guestLoginSuccess => 'Qonaq sessiyanı başladıldı. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Qonaq girişi uğursuz oldu: $error';
  }

  @override
  String get noUpcomingWarranties => 'Yaxınlaşan zəmanət müddəti yoxdur. 👍';

  @override
  String get noUpcomingPayments => 'Yaxınlaşan ödəniş yoxdur. 👍';

  @override
  String get editProduct => 'Məhsulu Redaktə Et';

  @override
  String get locationLabel => 'Məkan';

  @override
  String get locationHint => 'Məs: Soyuducu, Qida anbarı...';

  @override
  String get locationRequired => 'Məkan tələb olunur.';

  @override
  String get additionalNotesHint => 'Əlavə qeydlər əlavə edin...';

  @override
  String get selectExpirationDateWarning =>
      'Zəhmət olmasa son istifadə tarixini seçin.';

  @override
  String get productNameExampleHint => 'Məs: Süd, Yumurta...';

  @override
  String get selectDate => 'Tarix seçin';

  @override
  String get signInBtn => 'Giriş et';

  @override
  String get signInFailed => 'Giriş uğursuz oldu.';

  @override
  String get signUpBtn => 'Qeydiyyatdan keç';

  @override
  String get createAccount => 'Hesab yaradın';

  @override
  String get welcomeToApp => 'Ev Asistanı dünyasına xoş gəlmisiniz';

  @override
  String get smartHomeTagline => 'Evindəki hər şeyi ağıllı idarə et';

  @override
  String get signInWithGoogle => 'Google ilə giriş et';

  @override
  String get signInWithApple => 'Apple ilə giriş et';

  @override
  String get tryAsGuest => 'Qonaq olaraq sınayın (Üzvlüksüz)';

  @override
  String get forgotPassword => 'Şifrəni unutmusunuz?';

  @override
  String get forgotPasswordDesc =>
      'Hesabınızın e-poçt ünvanını daxil edin. Sizə şifrə sıfırlama keçidi göndərəcəyik.';

  @override
  String get emailAddress => 'E-poçt ünvanı';

  @override
  String get passwordLabel => 'Şifrə';

  @override
  String get confirmPasswordLabel => 'Şifrə təkrarı';

  @override
  String get confirmPasswordHint => 'Şifrənizi təsdiqləyin';

  @override
  String get fullNameLabel => 'Adınız Soyadınız';

  @override
  String get fullNameRequired => 'Adınız Soyadınız tələb olunur.';

  @override
  String get passwordRequired => 'Şifrə tələb olunur.';

  @override
  String get confirmPasswordRequired => 'Şifrə təkrarı tələb olunur.';

  @override
  String get passwordsDoNotMatch => 'Şifrələr uyğun gəlmir.';

  @override
  String get emailRequired => 'E-poçt ünvanı tələb olunur.';

  @override
  String get enterValidEmail =>
      'Zəhmət olmasa düzgün e-poçt ünvanı daxil edin.';

  @override
  String get passwordMinLength => 'Şifrə ən azı 6 simvol olmalıdır.';

  @override
  String get dontHaveAccount => 'Hesabınız yoxdur?';

  @override
  String get alreadyHaveAccount => 'Artıq hesabınız var?';

  @override
  String get orDivider => 'və ya';

  @override
  String get send => 'Göndər';

  @override
  String get passwordResetSent =>
      'Şifrə sıfırlama keçidi e-poçtunuza gönderildi! 📧';

  @override
  String get googleLoginSuccess => 'Google hesabınızla giriş edildi. 👋';

  @override
  String get appleLoginSuccess => 'Apple hesabınızla giriş edildi. 👋';

  @override
  String get verificationEmailSent =>
      'E-poçt ünvanınıza təsdiq keçidi gönderildi. Zəhmət olmasa təsdiqləyib daxil olun.';

  @override
  String get emailAlreadyInUse => 'Bu e-poçt ünvanı artıq istifadədədir.';

  @override
  String get weakPassword =>
      'Şifrə çox zəifdir. Ən azı 6 simvol istifadə edin.';

  @override
  String get linkWithGoogle => 'Google ilə bağla';

  @override
  String get linkWithApple => 'Apple ilə bağla';

  @override
  String get linkWithEmail => 'E-poçt ilə bağla';

  @override
  String get connecting => 'Qoşulur...';

  @override
  String get emailHint => 'ornek@gmail.com';

  @override
  String get guestUser => 'Qonaq';

  @override
  String get deleteAccountConfirmDesc =>
      'Hesabınızı və bütün şəxsi məlumatlarınızı silmək istədiyinizdən əminsiniz? Bu əməliyyat geri qaytarıla bilməz.';

  @override
  String get deleteAccountConfirmBtn => 'Bəli, sil';

  @override
  String get deleteAccountReauthNotice =>
      'Təhlükəsizlik səbəbiylə hesabınızı silmək üçün zəhmət olmasa çıxış edib yenidən daxil olun.';

  @override
  String get adFreeActiveTitle => 'Reklamsız Versiya Aktivdir ✨';

  @override
  String get adFreeActiveDesc =>
      'Bütün ailəniz üçün keçid reklamları silindi, zövq alın!';

  @override
  String get activeBadge => 'AKTİV';

  @override
  String get buyAdFreeTitle => 'Reklamsız Versiya Alın';

  @override
  String get buyAdFreeDesc =>
      'Bütün funksiyalar pulsuzdur. İstəyə bağlı abunəliklə bütün ailəniz üçün keçid reklamlarını silin.';

  @override
  String get monthlyYearlyFlexiblePlans => 'Aylıq və İllik Çevik Planlar';

  @override
  String get inspectAndBuyPlans => 'Planları İncələ və Al';

  @override
  String get adFreeTitle => 'Reklamsız Göstəriş';

  @override
  String get adFreeHeaderSubtitle =>
      'Bütün funksiyalar pulsuzdur. Abunəlik istəyə bağlıdır və bütün ailəniz üçün keçid reklamlarını silir.';

  @override
  String get zeroAdsTitle => 'Reklamsız İstifadə';

  @override
  String get zeroAdsSubtitle => 'Keçid reklamları olmadan evinizi idarə edin.';

  @override
  String get allFamilyIncludedTitle => 'Bütün Ailə Üçün Tək Abunəlik';

  @override
  String get allFamilyIncludedSubtitle =>
      'Bütün ailə üzvləri reklamsız istifadə etsin.';

  @override
  String get fasterPageTransitionsTitle => 'Daha Sürətli Səhifə Keçidləri';

  @override
  String get fasterPageTransitionsSubtitle =>
      'Reklam yüklənmələri olmadan tətbiq daha yüngül və sürətli işləyir.';

  @override
  String get annualPlanRecommended => 'İllik Plan (Tövsiyə olunan)';

  @override
  String get save30Percent => '%30 QƏNAƏT';

  @override
  String get annualPlanSubprice => 'İllik ödəniş ilə ən sərfəli qiymət';

  @override
  String get monthlyPlanTitle => 'Aylıq Plan';

  @override
  String get flexibleBadge => 'ÇEVİK';

  @override
  String get cancelAnytimeSubprice => 'İstədiyiniz vaxt asanlıqla ləğv edin';

  @override
  String get switchToAnnualPlan => 'İllik Reklamsız Plana Keçin';

  @override
  String get switchToMonthlyPlan => 'Aylıq Reklamsız Plana Keçin';

  @override
  String get cancelNoticeIos =>
      'İstədiyiniz vaxt App Store / Apple ID tənzimləmələrinizdən ləğv edə bilərsiniz.';

  @override
  String get cancelNoticeAndroid =>
      'İstədiyiniz vaxt Google Play Store tənzimləmələrinizdən ləğv edə bilərsiniz.';

  @override
  String get termsOfUseEula => 'İstifadə Şərtləri (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Bütün ailəniz üçün reklamsız abunəlik aktivləşdirildi!';

  @override
  String get purchasesRestoredToast => '🎉 Alışlar uğurla bərpa olundu!';

  @override
  String get signOutAnonymousTitle => 'Qonaq Hesabından Çıxış Et';

  @override
  String get signOutAnonymousDesc =>
      'Bütün məlumatlarınız və ailə girişiniz itiriləcək. Hesabınızı bağlamadan çıxış etmək istədiyinizdən əminsiniz?';

  @override
  String get signOutConfirmDesc =>
      'Hesabınızdan çıxış etmək istədiyinizdən əminsiniz?';

  @override
  String get linkAccountBtn => 'Hesabı Bağla';

  @override
  String get onboardingSkip => 'Keç';

  @override
  String get onboardingNext => 'İrəli';

  @override
  String get onboardingStart => 'Başla';

  @override
  String get onboardingTitle1 => 'Evinizin Rəqəmsal Köməkçisi';

  @override
  String get onboardingDesc1 =>
      'Bütün ev təşkilatınızı, ehtiyaclarınızı və ailə üzvlərinizi vahid və təhlükəsiz yerdə asanlıqla idarə edin.';

  @override
  String get onboardingTitle2 => 'Zəmanətlər və Sənədlər Təhlükəsizdə';

  @override
  String get onboardingDesc2 =>
      'Zəmanətlərinizi, qəbzlərinizi və vacib sənədlərinizi rəqəmsal kasanızda saxlayın; müddətləri qaçırmayın.';

  @override
  String get onboardingTitle3 => 'Büdcəyə Nəzarət və İsrafın Qarşısı';

  @override
  String get onboardingDesc3 =>
      'Gəlir və xərclərinizi anlıq izləyin, ərzaqların son istifadə tarixlərinə nəzarət edərək israfın qarşısını alın.';

  @override
  String get onboardingTitle4 => 'Ortaq Alış-veriş və Ehtiyac Siyahısı';

  @override
  String get onboardingDesc4 =>
      'Evinizin bütün ehtiyaclarını ailənizlə ortaq siyahıda toplayın; anlıq sinxronlaşaraq heç nəyi unutmayın.';

  @override
  String get manage => 'İdarə et';

  @override
  String get onboardingChip1A => 'Ailə İdarəetməsi';

  @override
  String get onboardingChip1B => 'Canlı Sinxronizasiya';

  @override
  String get onboardingChip2A => 'Rəqəmsal Kasa';

  @override
  String get onboardingChip2B => 'Zəmanət Bildirişləri';

  @override
  String get onboardingChip3A => 'Gəlir / Xərc';

  @override
  String get onboardingChip3B => 'SİT & Sıfır İsraf';

  @override
  String get onboardingChip4A => 'Ortaq Siyahı';

  @override
  String get onboardingChip4B => 'Anlıq Sinxronizasiya';

  @override
  String errorWithDetails(Object error) {
    return 'Error: $error';
  }

  @override
  String operationErrorWithDetails(Object error) {
    return 'An error occurred: $error';
  }

  @override
  String get closeTooltip => 'Close';

  @override
  String get editTooltip => 'Edit';

  @override
  String get removeTooltip => 'Remove';

  @override
  String get viewLabel => 'View';

  @override
  String get changeLabel => 'Change';

  @override
  String get requiredField => 'Required';

  @override
  String get optionalParen => '(Optional)';

  @override
  String get okBtn => 'OK';

  @override
  String get understoodBtn => 'Got It';

  @override
  String get searchHint => 'Search...';

  @override
  String get linkCouldNotOpen => 'Could not open link.';

  @override
  String get permissionRequiredTitle => 'Permission Required';

  @override
  String get goToSettings => 'Go to Settings';

  @override
  String get cameraPermissionRequiredDesc =>
      'Camera permission is required to take photos. Please enable camera access in Settings.';

  @override
  String get galleryPermissionRequiredDesc =>
      'Photo library permission is required. Please enable Photos access in Settings.';

  @override
  String get cameraPermissionDeniedDesc =>
      'Camera permission was permanently denied. Please allow it in Settings.';

  @override
  String get galleryPermissionDeniedDesc =>
      'Photo library permission was permanently denied. Please allow it in Settings.';

  @override
  String imagePickError(Object error) {
    return 'Error selecting image: $error';
  }

  @override
  String filePickError(Object error) {
    return 'Error selecting file: $error';
  }

  @override
  String get cameraOption => '📸 Camera';

  @override
  String get galleryOption => '🖼️ Gallery';

  @override
  String get pdfDocumentOption => '📄 PDF / Document';

  @override
  String get noDateLabel => 'No Date';

  @override
  String daysOverdueCount(int count) {
    return '$count Days Overdue';
  }

  @override
  String daysRemainingCount(int count) {
    return '$count Days Left';
  }

  @override
  String get editProfileHomeTitle => 'Edit Profile & Home Info';

  @override
  String get userAndHomeInfoSection => 'USER & HOME INFORMATION';

  @override
  String get nameNicknameLabel => 'Your Name / Nickname';

  @override
  String get nameExampleHint => 'e.g. John Doe';

  @override
  String get familyRoleLabel => 'Your Role in the Family';

  @override
  String get familyRoleHint => 'e.g. House Owner, Mother, Father...';

  @override
  String get avatarOptionsSection => 'AVATAR OPTIONS';

  @override
  String get saveProfileBtn => 'Save Profile Info';

  @override
  String get enterValidNameWarning => 'Please enter a valid name.';

  @override
  String get profileUpdatedToast =>
      'Your profile information has been updated!';

  @override
  String get deleteAccountSubNotice =>
      'Note: Deleting your account does not cancel active App Store / Google Play subscriptions.';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String accountDeleteFailed(Object error) {
    return 'Could not delete account: $error';
  }

  @override
  String inviteCodeCopiedToast(String code) {
    return 'Invite code ($code) copied to clipboard! 📋';
  }

  @override
  String get joinFamilyTitle => 'Join Family with Invite Code';

  @override
  String get joinFamilyDesc =>
      'Enter the invite code shared by your family member.';

  @override
  String get inviteCodeRequired => 'Invite code is required.';

  @override
  String get inviteCodeInvalid => 'Enter a valid invite code.';

  @override
  String get inviteCodeExampleHint => 'e.g. AB12CD34EF';

  @override
  String get joinBtn => 'Join';

  @override
  String get joinedFamilyToast => 'Successfully joined the family! 🎉';

  @override
  String get noPurchasesToRestore => 'No active purchases found to restore.';

  @override
  String restoreError(Object error) {
    return 'Restore error: $error';
  }

  @override
  String get permissionRequiredAuthTitle => 'Permission Required 🔐';

  @override
  String get manageMembersOwnerOnlyDesc =>
      'Only the house owner (family creator) has permission to manage or remove family members.';

  @override
  String get manageMembersTitle => 'Manage Family Members 👥';

  @override
  String get manageMembersSubtitle =>
      'Tap the remove icon next to a member to remove them from your home group.';

  @override
  String get noOtherMembersDesc =>
      'There are no other members in your home group yet.';

  @override
  String get removeFromFamilyTooltip => 'Remove from Family';

  @override
  String get removeMemberConfirmTitle => 'Remove Member from Family';

  @override
  String removeMemberConfirmDesc(String name) {
    return 'Are you sure you want to remove $name from your home group?';
  }

  @override
  String get confirmRemoveMemberBtn => 'Yes, Remove';

  @override
  String memberRemovedToast(String name) {
    return '👋 $name was removed from the family.';
  }

  @override
  String removeMemberError(Object error) {
    return 'Error removing member: $error';
  }

  @override
  String get googleLinkedToast =>
      '🎉 Your account was successfully linked with Google!';

  @override
  String get appleLinkedToast =>
      '🎉 Your account was successfully linked with Apple!';

  @override
  String linkError(Object error) {
    return 'Linking error: $error';
  }

  @override
  String get invalidEmailShort => 'Invalid email';

  @override
  String get passwordMinHint => 'Password (Min 6 characters)';

  @override
  String get linkBtn => 'Link';

  @override
  String get emailVerificationTitle => 'Email Verification';

  @override
  String get emailVerificationSentBody =>
      'A verification link has been sent to your email address. After confirming your email via the link, you can sign in with email.';

  @override
  String get selectDebtOrCreditWarning =>
      'Please select Receivable or Payable.';

  @override
  String get deleteAccountTitle => 'Delete Account';

  @override
  String deleteAccountItemConfirm(String title) {
    return 'Are you sure you want to delete the account \"$title\"?';
  }

  @override
  String get editAccountTitle => 'Edit Account';

  @override
  String get addNewAccountTitle => 'Add New Account';

  @override
  String get accountTypeLabel => 'Account Type';

  @override
  String get accountNameLabel => 'Account Name (e.g. Wallet, Savings)';

  @override
  String get balanceAmountLabel => 'Balance / Amount';

  @override
  String get bankNameOptionalLabel => 'Bank Name (Optional)';

  @override
  String get limitLabel => 'Limit';

  @override
  String get cutoffDayLabel => 'Cutoff Day (e.g. 29)';

  @override
  String get personTypeLabel => 'Contact Type';

  @override
  String get creditorOption => 'Owed to Me';

  @override
  String get debtorOption => 'I Owe';

  @override
  String get updateAccountBtn => 'Update Account';

  @override
  String get saveAccountBtn => 'Save Account';

  @override
  String get accountPaymentMethodLabel => 'Account / Payment Method';

  @override
  String get unspecifiedOption => 'Unspecified';

  @override
  String get autoInstallmentPayments => 'Automatic Installment Payments';

  @override
  String get quickExpenseCardSubtitle =>
      'Credit card expenses entered via Quick Expense';

  @override
  String get singlePaymentCreditCard => 'Single Payment • Credit Card';

  @override
  String get ccShortBadge => 'CC';

  @override
  String get spentOnCardThisMonth => 'Spent on Credit Card This Month';

  @override
  String get nextMonthStatementNote => 'Will appear on next month\'s statement';

  @override
  String get deleteInstallmentTitle => 'Delete Installment?';

  @override
  String deleteInstallmentDesc(int count) {
    return 'This expense has $count installments. All $count installment records will be deleted. Do you confirm?';
  }

  @override
  String get deleteAllBtn => 'Delete All';

  @override
  String installmentsDeletedToast(String title, int count) {
    return '$title - $count installments deleted.';
  }

  @override
  String get familyOrUserMissingError =>
      'Error: Family or user information not found.';

  @override
  String get creditCardNoFreeBudgetNote =>
      'Credit card expenses do not affect your free budget.';

  @override
  String get installmentCountLabel => 'Installments';

  @override
  String get singlePaymentLabel => 'Single Payment';

  @override
  String installmentsCountOption(int count) {
    return '$count Installments';
  }

  @override
  String get perMonthUnit => 'mo';

  @override
  String get cardNoteOptionalLabel => 'Card Note (optional)';

  @override
  String get recurringPaymentTitle => 'Recurring Payment';

  @override
  String get applyChangeHowDesc => 'How should this change be applied?';

  @override
  String get onlyThisRecordBtn => 'Only This Record';

  @override
  String get allFutureRecurrencesBtn => 'All Future Recurrences';

  @override
  String get deleteRecurringTitle => 'Delete Recurring Record';

  @override
  String deleteRecurringDesc(String title) {
    return 'Payment record \"$title\" will be deleted. How would you like to apply this?';
  }

  @override
  String get deleteAllFutureRecurrencesBtn => 'Delete All Future Recurrences';

  @override
  String get deletePaymentRecordTitle => 'Delete Payment Record';

  @override
  String deletePaymentRecordDesc(String title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get markAsCollected => 'Mark as Collected';

  @override
  String get repeatMonthlyNotice =>
      'Automatically added each month from the selected date.';

  @override
  String get durationMonthsLabel => 'Duration (Months)';

  @override
  String monthsCountOption(int count) {
    return '$count Months';
  }

  @override
  String get months12Option => '12 Months (1 Year)';

  @override
  String get months24MaxOption => '24 Months (2 Years - Max)';

  @override
  String get budgetNameExampleHint => 'e.g. Vacation Fund, Car Maintenance...';

  @override
  String limitWithCurrencyHint(String symbol) {
    return 'Limit ($symbol)';
  }

  @override
  String get warrantyStatusExpired => 'Expired';

  @override
  String get warrantyStatusUpcoming => 'Expiring Soon';

  @override
  String get warrantyStatusActive => 'Active';

  @override
  String yearsMonthsLeft(int years, int months) {
    return '${years}y ${months}m Left';
  }

  @override
  String yearsLeft(int years) {
    return '${years}y Left';
  }

  @override
  String monthsDaysLeft(int months, int days) {
    return '${months}m ${days}d Left';
  }

  @override
  String monthsLeft(int months) {
    return '${months}m Left';
  }

  @override
  String warrantyFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String warrantyFilterActive(int count) {
    return 'Active ($count)';
  }

  @override
  String warrantyFilterUpcoming(int count) {
    return 'Expiring Soon ($count)';
  }

  @override
  String warrantyFilterExpired(int count) {
    return 'Expired ($count)';
  }

  @override
  String get warrantiesLoadError => 'Could not load warranty records.';

  @override
  String get invoiceAvailable => 'Invoice Attached';

  @override
  String get noInvoice => 'No Invoice';

  @override
  String get openInvoice => 'Open Invoice';

  @override
  String get purchaseDateUpper => 'PURCHASE DATE';

  @override
  String get warrantyEndUpper => 'WARRANTY END';

  @override
  String get iconKitchen => 'Fridge / Kitchen';

  @override
  String get iconAppliances => 'Appliances';

  @override
  String get iconVacuum => 'Vacuum';

  @override
  String get iconSmallAppliance => 'Small Appliance';

  @override
  String get iconOther => 'Other';

  @override
  String get iconBeverage => 'Beverage';

  @override
  String get iconDairy => 'Dairy';

  @override
  String get iconPreparedFood => 'Prepared Food';

  @override
  String get iconProcessed => 'Processed';

  @override
  String get noFileOrLinkError => 'No file or link found to display.';

  @override
  String get documentAccessError =>
      'Could not access the document or permission denied.';

  @override
  String get invoiceLinkOpenError => 'Could not open invoice / document link.';

  @override
  String get localFileMissingError =>
      'File not found on device or has been deleted.';

  @override
  String fileOpenError(Object error) {
    return 'Error opening file: $error';
  }

  @override
  String get selectInvoiceOrDocTitle => 'Select Invoice / Document';

  @override
  String get takePhotoOption => '📸 Take Photo';

  @override
  String get chooseFromGalleryOption => '🖼️ Choose from Gallery';

  @override
  String get selectPdfDocOption => '📄 Select PDF / Document';

  @override
  String get invoiceDocumentLabel => 'Invoice / Document';

  @override
  String get invoiceDocumentDefault => 'Invoice Document';

  @override
  String deleteExpiredConfirmDesc(int count) {
    return 'Are you sure you want to permanently delete $count expired items?';
  }

  @override
  String get dataLoadError => 'Could not load data.';

  @override
  String addedToShoppingListToast(String title) {
    return '\"$title\" added to shopping list.';
  }

  @override
  String get fridgeDefaultLocation => 'Fridge';

  @override
  String get generalDefaultBrand => 'General';

  @override
  String get storeDefaultName => 'Store';

  @override
  String get oneUnitLabel => '1 Item';

  @override
  String daysOverdueShort(int count) {
    return '${count}d Overdue';
  }

  @override
  String get todayExclamation => 'Today!';

  @override
  String get periodicMaintenanceTwoLines => 'Periodic\nMaintenance';

  @override
  String get emailVerifiedSuccessToast =>
      'Your email address has been verified! 🎉';

  @override
  String get emailNotVerifiedYetToast =>
      'Email not verified yet. Please check your inbox or spam folder.';

  @override
  String verificationCheckError(Object error) {
    return 'Error checking verification: $error';
  }

  @override
  String get verificationResentToast =>
      'Verification email resent! 📧 Please check your inbox.';

  @override
  String get emailSendFailed => 'Could not send email.';

  @override
  String get tooManyRequestsError =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get verifyEmailTitle => 'Verify Your Email Address';

  @override
  String verifyEmailSentTo(String email) {
    return 'We sent a verification link to $email.';
  }

  @override
  String get verifyEmailSentGeneric =>
      'We sent a verification link to your account.';

  @override
  String get verifyEmailInstruction =>
      'Please click the link in your email to verify your account.';

  @override
  String get iveVerifiedCheckBtn => 'I Verified / Check';

  @override
  String get sendingLabel => 'Sending...';

  @override
  String get resendEmailBtn => 'Resend Email';

  @override
  String get backToLoginBtn => 'Use Another Account / Back to Login';

  @override
  String get registerNameHint => 'John Doe';

  @override
  String get registerPasswordHint => 'At least 6 characters';

  @override
  String get paywallOfferingsNull =>
      'Could not load subscription plans. Please check your connection and try again.';

  @override
  String get paywallNoCurrentOffering =>
      'No active subscription offering found.';

  @override
  String get paywallMissingPackages =>
      'Annual or monthly package details are unavailable.';

  @override
  String paywallPackageError(String details) {
    return 'Plan error: $details';
  }

  @override
  String paymentFailedError(Object error) {
    return 'Payment failed: $error';
  }

  @override
  String restoreFailedError(Object error) {
    return 'Restore failed: $error';
  }

  @override
  String get defaultAnnualPrice => '\$24.99 / Year';

  @override
  String get defaultMonthlyPrice => '\$2.99 / Month';

  @override
  String get vaultPasswordsSubLabel => '🔑 Passwords & Codes';

  @override
  String get vaultWifiSubLabel => '📶 Wi-Fi & Network';

  @override
  String get vaultInstallationSubLabel => '⚡ Utilities & Subscriptions';

  @override
  String get vaultGeneralSubLabel => 'ℹ️ General Home Info';

  @override
  String get contactUpdatedToast => 'Contact updated! ✅';

  @override
  String get contactAddedToast => 'New contact added! ✅';

  @override
  String callFailedCopiedToast(String phone) {
    return 'Could not start call, number copied! 📋 ($phone)';
  }

  @override
  String phoneCopiedToast(String phone) {
    return 'Phone copied: $phone';
  }

  @override
  String contactCopiedToast(String phone) {
    return 'Number copied! 📋 ($phone)';
  }

  @override
  String get docNoFileAttached => 'This document has no attached file.';

  @override
  String docOpenError(Object error) {
    return 'Error opening document: $error';
  }

  @override
  String get docCopiedToast => 'Document details copied to clipboard! 📋';

  @override
  String get openViewTooltip => 'Open / View';

  @override
  String get shareDownloadTooltip => 'Share / Download';

  @override
  String get existingFileLabel => 'Existing file';

  @override
  String get valuePrefix => 'Value: ';

  @override
  String infoCopiedToast(String value) {
    return 'Info copied! 📋 ($value)';
  }

  @override
  String get maintenanceNameRequired => 'Maintenance name is required.';

  @override
  String get maintenanceAddedToast => 'Maintenance task added! 🛠️';

  @override
  String get recipesTitle => 'Recipes';

  @override
  String get recipesSubtitle =>
      'Save your family recipes and send ingredients to your shopping list with one tap.';

  @override
  String get addRecipeBtn => 'Add Recipe';

  @override
  String get recipesLoadError => 'Could not load recipes.';

  @override
  String get searchRecipeHint => 'Search recipes or ingredients...';

  @override
  String get noRecipesYetTitle => 'No Recipes Yet';

  @override
  String get noRecipesFoundTitle => 'No Recipes Found';

  @override
  String get addFirstRecipeDesc =>
      'Tap \"Add Recipe\" to add your first family recipe.';

  @override
  String get selectAtLeastOneIngredient =>
      'Please select at least one ingredient to add to your shopping list.';

  @override
  String ingredientsAddedToShoppingToast(int count) {
    return '$count ingredients added to Shopping List! 🛒';
  }

  @override
  String get deleteRecipeTitle => 'Delete Recipe';

  @override
  String deleteRecipeConfirm(String title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String recipeFetchError(Object error) {
    return 'Could not load recipe: $error';
  }

  @override
  String get recipeNotFound => 'Recipe not found.';

  @override
  String ingredientsCountHeader(int count) {
    return 'Ingredients ($count)';
  }

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get selectAll => 'Select All';

  @override
  String get addIngredientsToShoppingBtn => 'Add Ingredients to Shopping List';

  @override
  String get preparationHeader => 'Preparation';

  @override
  String get noStepsAdded => 'No preparation steps added.';

  @override
  String get prepLabel => 'Prep';

  @override
  String get cookLabel => 'Cook';

  @override
  String get servingsLabel => 'Servings';

  @override
  String get minutesShort => 'min';

  @override
  String servingsUnit(int count) {
    return '$count Servings';
  }

  @override
  String servingsCardUnit(int count) {
    return '$count Servings';
  }

  @override
  String ingredientsCardUnit(int count) {
    return '$count Ingredients';
  }

  @override
  String get addAtLeastOneIngredient => 'Please add at least one ingredient.';

  @override
  String get editRecipeTitle => 'Edit Recipe';

  @override
  String get newRecipeTitle => 'Add New Recipe';

  @override
  String get recipeNameLabel => 'Recipe Name';

  @override
  String get recipeNameHint => 'e.g. Lentil Soup, Roast Chicken...';

  @override
  String get recipeNameRequired => 'Recipe name is required.';

  @override
  String get recipeDescOptional => 'Description (Optional)';

  @override
  String get recipeDescHint => 'Short summary...';

  @override
  String get prepTimeMinLabel => 'Prep (min)';

  @override
  String get cookTimeMinLabel => 'Cook (min)';

  @override
  String get imageUrlOptionalLabel => 'Image URL (Optional)';

  @override
  String get ingredientsLabel => 'Ingredients';

  @override
  String get addIngredientBtn => 'Add Ingredient';

  @override
  String get ingredientNameHint => 'Ingredient (e.g. Flour)';

  @override
  String get ingredientAmountHint => 'Amount (e.g. 2)';

  @override
  String get ingredientUnitHint => 'Unit (cup)';

  @override
  String get preparationStepsHeader => 'Preparation Steps';

  @override
  String get addStepBtn => 'Add Step';

  @override
  String stepDescHint(int step) {
    return 'Step $step instructions...';
  }

  @override
  String get createRecipeBtn => 'Create Recipe';

  @override
  String get recipeCatMain => 'Main Course';

  @override
  String get recipeCatSoup => 'Soup';

  @override
  String get recipeCatDessert => 'Dessert';

  @override
  String get recipeCatSalad => 'Salad';

  @override
  String get recipeCatBreakfast => 'Breakfast';

  @override
  String get recipeCatPastry => 'Pastry';

  @override
  String get recipeCatSnack => 'Snack';

  @override
  String get shoppingListLoadError => 'Could not load shopping list.';

  @override
  String installmentsProgress(int current, int total) {
    return 'Installment $current of $total';
  }

  @override
  String savedInstallmentsToast(int count) {
    return 'Saved as $count installments!';
  }

  @override
  String monthlyInstallmentBreakdown(
    int count,
    String amount,
    String currency,
  ) {
    return '$count × $amount $currency / mo';
  }

  @override
  String pdfTransactionDetailsHeader(int count) {
    return 'Transaction Details ($count Items)';
  }

  @override
  String notifExpExpiredBody(String title, String location) {
    return '$title expires today! ($location)';
  }

  @override
  String notifExpSoonBody(String title, int days, String location) {
    return '$title expires in $days days. ($location)';
  }

  @override
  String notifWarrantyExpiredBody(String name, String brand) {
    return 'Warranty for $name ($brand) expires today!';
  }

  @override
  String notifWarrantySoonBody(String name, String brand, int days) {
    return 'Warranty for $name ($brand) expires in $days days.';
  }

  @override
  String notifMaintenanceTodayBody(String title) {
    return 'Maintenance for $title is due today!';
  }

  @override
  String notifMaintenanceSoonBody(String title, int days) {
    return 'Maintenance for $title is due in $days days.';
  }

  @override
  String inviteCodeNotFoundError(String code) {
    return 'No home found for invite code \"$code\".';
  }

  @override
  String get expenseAddedToast => 'Expense added!';

  @override
  String get cardNoteHint => 'e.g. Visa, Mastercard, Amex...';

  @override
  String get pdfReportTitle => 'Home Assistant - Finance and Cash Flow Report';

  @override
  String get pdfColTitle => 'Title';

  @override
  String get pdfColType => 'Type';

  @override
  String get pdfColCategory => 'Category';

  @override
  String get pdfColAmount => 'Amount';

  @override
  String get pdfColStatus => 'Status';

  @override
  String get pdfColDate => 'Date';

  @override
  String get pdfStatusPaid => 'Paid';

  @override
  String get pdfStatusPending => 'Pending';

  @override
  String get pdfReportFileName => 'Home_Assistant_Finance_Report.pdf';

  @override
  String get incomeLabel => 'Income';

  @override
  String get expenseLabel => 'Expense';

  @override
  String get homeFallbackTitle => 'My Home';

  @override
  String get proCashFlowBannerTitle => 'Upgrade to PRO to View Free Cash Flow';

  @override
  String get proCashFlowBannerSubtitle =>
      'Track your monthly net cash flow and available budget with live charts.';

  @override
  String get notifExpirationChannelName => 'Expiration Date Alerts';

  @override
  String get notifExpirationChannelDesc =>
      'Scheduled alerts for items nearing expiration.';

  @override
  String get notifWarrantyChannelName => 'Warranty Expiration Alerts';

  @override
  String get notifWarrantyChannelDesc =>
      'Scheduled alerts for items nearing warranty expiration.';

  @override
  String get notifMaintenanceChannelName => 'Periodic Maintenance Alerts';

  @override
  String get notifMaintenanceChannelDesc =>
      'Scheduled alerts for upcoming periodic maintenance.';

  @override
  String get notifExpExpiredTitle => '⚠️ Item Expired!';

  @override
  String get notifExpSoonTitle => '⏳ Expiration Approaching!';

  @override
  String get notifWarrantyExpiredTitle => '⚠️ Warranty Expired!';

  @override
  String get notifWarrantySoonTitle => '🛡️ Warranty Expiring Soon!';

  @override
  String get notifMaintenanceTitle => '🛠️ Maintenance Reminder';

  @override
  String get roleOwnerLabel => 'Owner';

  @override
  String get roleAdminLabel => 'Admin';

  @override
  String get roleMemberLabel => 'Member';

  @override
  String get emailNotVerifiedSignInError =>
      'Please verify your email address via the confirmation link first.';

  @override
  String get invalidInviteCodeError => 'Invalid invite code.';

  @override
  String get iconPhone => 'Phone';

  @override
  String get iconAc => 'Air Conditioner';

  @override
  String get iconCamera => 'Camera';

  @override
  String get iconAudio => 'Audio System';

  @override
  String get iconWatch => 'Watch/Wearable';

  @override
  String get iconMeat => 'Meat';

  @override
  String get iconEgg => 'Eggs';

  @override
  String get iconSauce => 'Sauce';

  @override
  String get iconVegetable => 'Vegetables';

  @override
  String get iconBread => 'Bread';

  @override
  String get iconCheese => 'Cheese';

  @override
  String get iconFruit => 'Fruit';

  @override
  String get generateNewInviteCode => 'Generate New Invite Code';

  @override
  String get copyInviteCode => 'Copy Invite Code';

  @override
  String inviteCodeExpiresIn(String time) {
    return 'Expires in $time';
  }

  @override
  String get inviteCodeExpiredLabel => 'Invite code expired';

  @override
  String get noActiveInviteCode =>
      'No active invite code yet. Generate a single-use code valid for 15 minutes.';

  @override
  String get inviteCodeSingleUseHint =>
      'Single-use • Generating a new code invalidates the previous one';

  @override
  String get inviteCodeOwnerOnlyHint =>
      'Only the family owner can generate invite codes.';

  @override
  String get inviteCodeGeneratedToast =>
      'New invite code generated (valid for 15 min).';

  @override
  String get inviteCodeExpiredError =>
      'This invite code has expired. Ask the family owner for a new code.';

  @override
  String get inviteCodeUsedError =>
      'This invite code has already been used. Ask the family owner for a new code.';

  @override
  String get inviteCodeInvalidError =>
      'Invalid invite code. Please check the code and try again.';

  @override
  String get inviteAlreadyInFamilyError =>
      'You are already a member of another family. Please leave your current family first.';

  @override
  String get inviteAlreadyMemberError =>
      'You are already a member of this family.';

  @override
  String get inviteRateLimitedError =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get inviteOwnerOnlyError =>
      'Only the family owner can perform this action.';
}
