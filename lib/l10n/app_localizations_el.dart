// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'Βοηθός Σπιτιού';

  @override
  String get languageSelection => 'Επιλογή Γλώσσας';

  @override
  String get languageSelectionSubtitle => 'Αλλαγή γλώσσας εφαρμογής';

  @override
  String get currencySelection => 'Νόμισμα';

  @override
  String get currencySelectionSubtitle =>
      'Επιλογή νομίσματος για οθόνες προϋπολογισμού και οικονομικών';

  @override
  String get preferencesAndSettings => 'Προτιμήσεις & Ρυθμίσεις';

  @override
  String get notificationSettings => 'Ρυθμίσεις Ειδοποιήσεων';

  @override
  String get notificationSettingsSubtitle =>
      'Διαχείριση ειδοποιήσεων συστήματος';

  @override
  String get about => 'Σχετικά';

  @override
  String get aboutSubtitle => 'Βοηθός Σπιτιού v1.1.0 (Firebase Ενεργό)';

  @override
  String get developerLabel => 'Προγραμματιστής: Samed Kalaycı';

  @override
  String get aboutDescription => 'Περιγραφή: Έξυπνη οργάνωση σπιτιού.';

  @override
  String get allRightsReserved =>
      '© 2026 Βοηθός Σπιτιού. Με επιφύλαξη παντός δικαιώματος.';

  @override
  String get privacyPolicy => 'Πολιτική Απορρήτου & Όροι';

  @override
  String get privacyPolicySubtitle => 'Δείτε νομικές πληροφορίες και όρους';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get signOutSubtitle => 'Ασφαλής αποσύνδεση από το λογαριασμό';

  @override
  String get deleteAccount => 'Διαγραφή Λογαριασμού';

  @override
  String get deleteAccountSubtitle =>
      'Μόνιμη διαγραφή λογαριασμού και δεδομένων';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get confirm => 'Επιβεβαίωση';

  @override
  String get selectLanguage => 'Επιλέξτε Γλώσσα';

  @override
  String get turkish => 'Τουρκικά';

  @override
  String get english => 'Αγγλικά';

  @override
  String get german => 'Γερμανικά';

  @override
  String get spanish => 'Ισπανικά';

  @override
  String get french => 'Γαλλικά';

  @override
  String get azerbaijani => 'Αζερμπαϊτζανικά';

  @override
  String get greek => 'Ελληνικά';

  @override
  String get portuguese => 'Πορτογαλικά';

  @override
  String get navHome => 'Αρχική';

  @override
  String get navInventory => 'Απογραφή';

  @override
  String get navShopping => 'Αγορές';

  @override
  String get navFinance => 'Οικονομικά';

  @override
  String get navProfile => 'Προφίλ';

  @override
  String get shoppingListTitle => 'Λίστα Αγορών';

  @override
  String get toBuyTab => 'Προς Αγορά';

  @override
  String get purchasedTab => 'Αγορασμένα';

  @override
  String get clearCompleted => 'Καθαρισμός';

  @override
  String get newProductHint => 'Προσθήκη νέου προϊόντος...';

  @override
  String itemsCount(int count) {
    return '$count Προϊόντα';
  }

  @override
  String get addShoppingItemTitle => 'Προσθήκη στη Λίστα Αγορών';

  @override
  String get productNameLabel => 'Όνομα Προϊόντος';

  @override
  String get productNameHint => 'π.χ. Γάλα, Ψωμί, Αυγά...';

  @override
  String get addToListBtn => 'Προσθήκη στη Λίστα';

  @override
  String itemAddedToast(String name) {
    return 'Το \"$name\" προστέθηκε στη λίστα! 🛒';
  }

  @override
  String get emptyShoppingList => 'Η λίστα αγορών είναι άδεια.';

  @override
  String get financeOverviewTab => 'Επισκόπηση';

  @override
  String get householdWalletTab => 'Πορτοφόλι Σπιτιού';

  @override
  String get accountsTab => 'Λογαριασμοί';

  @override
  String get viewSummary => 'Προβολή Σύνοψης';

  @override
  String get incomeExpenseBalance => 'Υπόλοιπο Εσόδων/Εξόδων';

  @override
  String get totalIncome => 'Συνολικά Έσοδα';

  @override
  String get totalExpense => 'Συνολικά Έξοδα';

  @override
  String get personalExpenses => 'Προσωπικά Έξοδα';

  @override
  String get noAccountYet => 'Δεν έχει προστεθεί λογαριασμός ακόμη.';

  @override
  String get paymentSchedule => 'Πρόγραμμα Πληρωμών';

  @override
  String get realizedPayments => 'Ολοκληρωμένα';

  @override
  String get accountScheduleHeader => 'Λογαριασμός / Πρόγραμμα';

  @override
  String get monthlyFreeBudget => 'Υπόλοιπο Διαθέσιμο Budget';

  @override
  String get quickAddExpense => 'Γρήγορη Προσθήκη Εξόδου';

  @override
  String greetingUser(String name) {
    return 'Γεια σου, $name';
  }

  @override
  String get quickAdd => 'Γρήγορη Προσθήκη';

  @override
  String get expiringSoonTitle => 'Προϊόντα που Λήγουν Σύντομα';

  @override
  String get warrantiesExpiringTitle => 'Εγγυήσεις που Λήγουν';

  @override
  String get shoppingSummaryTitle => 'Σύνοψη Λίστας Αγορών';

  @override
  String get viewAll => 'Προβολή Όλων';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Επείγοντα Προϊόντα';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Επείγουσες Εγγυήσεις';
  }

  @override
  String get inventoryTitle => 'Απογραφή Σπιτιού';

  @override
  String get expirationTab => 'Ημερομηνία Λήξης';

  @override
  String get warrantyTab => 'Εγγυήσεις';

  @override
  String get vaultTab => 'Χρηματοκιβώτιο';

  @override
  String get addExpirationItem => 'Προσθήκη Προϊόντος';

  @override
  String get addWarrantyItem => 'Προσθήκη Εγγύησης';

  @override
  String get periodicMaintenance => 'Πρόγραμμα Συντήρησης';

  @override
  String get homeGuideWifi => 'Οδηγός Σπιτιού & Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Σημαντικά έγγραφα και τηλέφωνα ανάγκης είναι κρυπτογραφημένα.';

  @override
  String get myHomeAndFamily => 'Το Σπίτι μου & Οικογένεια';

  @override
  String get inviteCode => 'Κωδικός Πρόσκλησης';

  @override
  String get familyMembers => 'Μέλη Οικογένειας';

  @override
  String get proMember => 'Μέλος PRO';

  @override
  String get proHouseOwner => 'Ιδιοκτήτης PRO';

  @override
  String get houseOwner => 'Ιδιοκτήτης Σπιτιού';

  @override
  String get legalSection => 'Νομικά';

  @override
  String get legalAndInfo => 'Νομικά & Πληροφορίες';

  @override
  String get accountActions => 'Ενέργειες Λογαριασμού';

  @override
  String get removeAdsTitle => 'Αφαίρεση Διαφημίσεων';

  @override
  String memberCount(int count) {
    return '$count Μέλος';
  }

  @override
  String get removeAdsSubtitle =>
      'Αφαιρέστε τις παρενθετικές διαφημίσεις για όλη την οικογένειά σας.';

  @override
  String get removeAdsActive => 'Έκδοση Χωρίς Διαφημίσεις Ενεργή ✅';

  @override
  String get specialPriceOffer => 'Ειδική Τιμή! Στην τιμή ενός καφέ.';

  @override
  String get buyNow => 'Αγορά Τώρα';

  @override
  String get restorePurchases => 'Επαναφορά αγορών';

  @override
  String get introPopupTitle =>
      'Χρησιμοποιήστε την Εφαρμογή Χωρίς Διαφημίσεις!';

  @override
  String get introPopupDesc =>
      'Αφαιρέστε μόνιμα όλες τις διαφημίσεις με μία μικρή εφάπαξ πληρωμή.';

  @override
  String get skipForNow => 'Παράκαμψη προς το παρόν';

  @override
  String get shoppingListSubtitle =>
      'Παρακολουθήστε εύκολα τα προς αγορά και τα αγορασμένα είδη.';

  @override
  String get clearCompletedConfirmTitle => 'Εκκαθάριση αγορασμένων';

  @override
  String get clearCompletedConfirmDesc =>
      'Όλα τα αγορασμένα είδη θα αφαιρεθούν από τη λίστα. Συνέχεια;';

  @override
  String get emptyShoppingListDesc =>
      'Μπορείτε να προσθέσετε προϊόντα που χρειάζεστε όπως ψωμί, γάλα ή φρούτα από το παραπάνω πεδίο.';

  @override
  String get allPurchasedMessage => 'Όλα τα είδη αγοράστηκαν! 🎉';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get accountTypeCash => 'Μετρητά';

  @override
  String get accountTypeBank => 'Τράπεζα';

  @override
  String get accountTypeCreditCard => 'Πιστωτική Κάρτα';

  @override
  String get accountTypeDebtCredit => 'Λογαριασμός (Χρέος/Πίστωση)';

  @override
  String statementCutoff(String day) {
    return 'Ημερομηνία έκδοσης: $day';
  }

  @override
  String get planBudget => 'Προγραμματισμός Προϋπολογισμού';

  @override
  String get categoryBudgets => 'Προϋπολογισμοί Κατηγοριών';

  @override
  String get noBudgetsSet => 'Δεν έχετε ορίσει ακόμα στόχο προϋπολογισμού.';

  @override
  String get limitExceeded => 'Υπέρβαση ορίου!';

  @override
  String get noExpensesPeriod => 'Καμία δαπάνη για αυτή την περίοδο.';

  @override
  String get expenseHistory => 'Ιστορικό Δαπανών';

  @override
  String get noRecordsFound => 'Δεν βρέθηκαν εγγραφές.';

  @override
  String get financeManagementPro => 'Διαχείριση Οικονομικών PRO';

  @override
  String get financeProDesc =>
      'Αναβαθμίστε σε PRO για να διαχειρίζεστε όλα τα έσοδα, έξοδα και λογαριασμούς.';

  @override
  String get expirationTitle => 'Ημερομηνίες Λήξης';

  @override
  String get freshnessSubtitle =>
      'Παρακολουθήστε τη φρεσκάδα των ειδών στο αποθετήριό σας.';

  @override
  String get searchProductLocationHint => 'Αναζήτηση προϊόντος ή τοποθεσίας...';

  @override
  String get clearExpired => 'Εκκαθάριση ληγμένων ειδών';

  @override
  String get noProductsYet => 'Δεν υπάρχουν ακόμα προϊόντα';

  @override
  String get noProductsFound => 'Δεν βρέθηκαν προϊόντα';

  @override
  String get addFirstProductDesc => 'Πατήστε \"Προσθήκη Προϊόντος\".';

  @override
  String get noMatchingProductsDesc =>
      'Δεν βρέθηκαν προϊόντα που να ταιριάζουν.';

  @override
  String get clearFilters => 'Εκκαθάριση Φίλτρων';

  @override
  String get expirationDateLabel => 'Ημερομηνία Λήξης';

  @override
  String get trashAndShopping => 'Απόρριψη & Προσθήκη στις Αγορές';

  @override
  String get warrantyTrackingTitle => 'Παρακολούθηση Εγγυήσεων';

  @override
  String get warrantySubtitle =>
      'Παρακολουθήστε τις περιόδους εγγύησης των συσκευών σας.';

  @override
  String get searchDeviceBrandHint =>
      'Αναζήτηση συσκευής, μάρκας ή καταστήματος...';

  @override
  String get noWarrantyRecordsYet => 'Δεν υπάρχουν εγγραφές εγγύησης';

  @override
  String get noWarrantyRecordsFound => 'Δεν βρέθηκαν εγγραφές εγγύησης';

  @override
  String get addFirstWarrantyDesc => 'Πατήστε \"Προσθήκη Εγγύησης\".';

  @override
  String get noMatchingWarrantiesDesc =>
      'Δεν βρέθηκαν εγγραφές που να ταιριάζουν.';

  @override
  String get documentsAndWarranties => 'Έγγραφα & Εγγυήσεις';

  @override
  String get serviceAndEmergencyNumbers => 'Σέρβις & Αριθμοί Έκτακτης Ανάγκης';

  @override
  String get uploadDocument => 'Μεταφόρτωση Εγγράφου';

  @override
  String get noDocumentsTitle => 'Δεν βρέθηκαν έγγραφα';

  @override
  String get noDocumentsDesc =>
      'Αποθηκεύστε έγγραφα με ασφάλεια στο ψηφιακό θησαυροφυλάκιο.';

  @override
  String get uploadFirstDocument => 'Μεταφόρτωση Πρώτου Εγγράφου';

  @override
  String get addNumber => 'Προσθήκη Αριθμού';

  @override
  String get noEmergencyContactsTitle => 'Δεν υπάρχουν αποθηκευμένοι αριθμοί';

  @override
  String get noEmergencyContactsDesc => 'Προσθέστε επαφές έκτακτης ανάγκης.';

  @override
  String get addFirstNumber => 'Προσθήκη Πρώτου Αριθμού';

  @override
  String get call => 'Κλήση';

  @override
  String get copy => 'Αντιγραφή';

  @override
  String get newMaintenanceTask => 'Νέα Εργασία Συντήρησης';

  @override
  String get maintenanceTitleLabel => 'Όνομα Συντήρησης';

  @override
  String get maintenanceTitleHint => 'π.χ. Ετήσια συντήρηση λέβητα';

  @override
  String get descriptionLabel => 'Περιγραφή / Λεπτομέρειες';

  @override
  String get descriptionHint => 'π.χ. Καθαρισμός φίλτρων.';

  @override
  String get scheduledDateLabel => 'Προγραμματισμένη Ημερομηνία';

  @override
  String get saveTask => 'Αποθήκευση Εργασίας';

  @override
  String get addHomeInfo => '+ Προσθήκη Πληροφοριών Σπιτιού';

  @override
  String get noGuideTitle => 'Δεν βρέθηκαν πληροφορίες οδηγού';

  @override
  String get noGuideDesc => 'Μοιραστείτε κωδικούς Wi-Fi με την οικογένεια.';

  @override
  String get deleteItem => 'Διαγραφή';

  @override
  String get deleteConfirmDesc => 'θα διαγραφεί οριστικά.';

  @override
  String get addWarranty => 'Προσθήκη Εγγύησης';

  @override
  String get addMaintenanceTask => 'Προσθήκη Συντήρησης';

  @override
  String get noMaintenanceTasksTitle => 'Δεν υπάρχουν εργασίες συντήρησης';

  @override
  String get noMaintenanceTasksDesc =>
      'Προσθέστε εργασίες συντήρησης για υπενθυμίσεις.';

  @override
  String get addFirstMaintenanceTask => 'Προσθήκη Πρώτης Εργασίας Συντήρησης';

  @override
  String get consentByContinuing => 'Συνεχίζοντας, αποδέχεστε τους ';

  @override
  String get consentTermsAndPrivacy =>
      'Όρους Χρήσης και την Πολιτική Απορρήτου';

  @override
  String get consentAcceptSuffix => ' μας.';

  @override
  String get registerConsentPrefix => 'Έχω διαβάσει και αποδέχομαι τους ';

  @override
  String get registerConsentSuffix => '.';

  @override
  String get registerConsentError =>
      'Πρέπει να αποδεχτείτε τους όρους για να συνεχίσετε.';

  @override
  String get addProduct => 'Προσθήκη Προϊόντος';

  @override
  String get perMonthSuffix => '/ αυτόν τον μήνα';

  @override
  String get freeBudgetDescription =>
      'Το ποσό που απομένει από το μηνιαίο καθαρό εισόδημα μετά την αφαίρεση των πάγιων εξόδων.';

  @override
  String get viewDetails => 'Προβολή λεπτομερειών';

  @override
  String get everythingLooksGood =>
      'Όλα φαίνεται να πηγαίνουν καλά στο σπίτι σου.';

  @override
  String get statusAll => 'Όλα';

  @override
  String get statusExpiredChip => 'Ληγμένα';

  @override
  String get statusCriticalChip => 'Κρίσιμα';

  @override
  String get statusUpcomingChip => 'Επερχόμενα';

  @override
  String get statusSafeChip => 'Ασφαλή';

  @override
  String get statusExpired => 'Έληξε';

  @override
  String get statusToday => 'Τελευταία μέρα σήμερα';

  @override
  String daysLeft(int count) {
    return '$count Ημέρες απομένουν';
  }

  @override
  String get budgetPlanDescription =>
      'Ορίστε τους μηνιαίους στόχους δαπανών σας. Μπορείτε να αφήσετε κενές τις ανεπιθύμητες κατηγορίες.';

  @override
  String get categoryDiningOut => 'Φαγητό έξω';

  @override
  String get categoryKitchenGrocery => 'Κουζίνα & Σούπερ Μάρκετ';

  @override
  String get categoryHomeBills => 'Σπίτι & Λογαριασμοί';

  @override
  String get categoryShoppingPersonal => 'Ψώνια & Προσωπικά';

  @override
  String get categoryTransport => 'Μεταφορές';

  @override
  String get categoryEntertainmentSubscriptions => 'Ψυχαγωγία & Συνδρομές';

  @override
  String get categoryOther => 'Άλλο';

  @override
  String get saveBudgets => 'Αποθήκευση Στόχων';

  @override
  String get limitAmountHint => 'Όριο (₺)';

  @override
  String get financialStatus => 'Χρηματοοικονομική Κατάσταση';

  @override
  String get periodYearly => 'Ετήσια';

  @override
  String get periodMonthly => 'Μηνιαία';

  @override
  String get periodWeekly => 'Εβδομαδιαία';

  @override
  String get periodDaily => 'Ημερήσια';

  @override
  String get netStatus => 'Καθαρές Δαπάνες';

  @override
  String get yearlyNetStatus => 'Ετήσια Καθαρή Κατάσταση';

  @override
  String get monthlyNetStatus => 'Μηνιαία Καθαρή Κατάσταση';

  @override
  String get weeklyNetStatus => 'Εβδομαδιαία Καθαρή Κατάσταση';

  @override
  String get dailyNetStatus => 'Ημερήσια Καθαρή Κατάσταση';

  @override
  String get upcomingPendingTransactions => 'Επερχόμενες Εκκρεμείς Συναλλαγές';

  @override
  String get recentTransactions => 'Πρόσφατες Συναλλαγές';

  @override
  String get futureIncome => 'Μελλοντικό Εισόδημα';

  @override
  String get upcomingPayment => 'Επερχόμενη Πληρωμή';

  @override
  String get noTransactionsPeriod =>
      'Δεν υπάρχουν συναλλαγές σε αυτήν την περίοδο.';

  @override
  String get budgetPlanUpdated => 'Οι στόχοι του προϋπολογισμού ενημερώθηκαν!';

  @override
  String get linkAccountTitle => 'Σύνδεση του Λογαριασμού σας';

  @override
  String get guestModeDesc =>
      'Βρίσκεστε σε λειτουργία επισκέπτη. Κάντε το λογαριασμό σας μόνιμο χωρίς να χάσετε δεδομένα.';

  @override
  String get guestModeBottomSheetDesc =>
      'Βρίσκεστε σε λειτουργία επισκέπτη. Επιλέξτε μια μέθοδο σύνδεσης για να δημιουργήσετε μόνιμο λογαριασμό.';

  @override
  String get connectionOptions => 'Επιλογές Σύνδεσης';

  @override
  String get userRoleLabel => 'Χρήστης';

  @override
  String get anonymousSession => 'Ανώνυμη Συνεδρία';

  @override
  String get notMemberOfFamilyYet => 'Δεν έχετε συνδεθεί ακόμα σε οικογένεια';

  @override
  String get notMemberOfHomeYet => 'Δεν έχετε συνδεθεί ακόμα σε σπίτι';

  @override
  String get noHomeSyncDesc =>
      'Δημιουργήστε ένα σπίτι ή συνδεθείτε σε ένα υπάρχον με κωδικό πρόσκλησης για συγχρονισμό.';

  @override
  String get createHome => 'Δημιουργία Σπιτιού';

  @override
  String get enterCode => 'Εισαγωγή Κωδικού';

  @override
  String get createOrJoinHome => 'Δημιουργία ή Σύνδεση σε Σπίτι';

  @override
  String get createNewHomeTitle => 'Δημιουργία Νέου Σπιτιού / Οικογένειας';

  @override
  String get createNewHomeDesc =>
      'Δώστε ένα όνομα στο σπίτι σας. Μπορείτε να το δημιουργήσετε δωρεάν βλέποντας 1 σύντομη διαφήμιση.';

  @override
  String get homeNameLabel => 'Όνομα Σπιτιού / Οικογένειας';

  @override
  String get homeNameHint => 'π.χ. Οικογένεια Παπαδόπουλου';

  @override
  String get homeNameRequired => 'Το όνομα σπιτιού είναι υποχρεωτικό.';

  @override
  String get roleInHomeLabel => 'Ο Ρόλος σας στο Σπίτι';

  @override
  String get roleHouseOwner => '👑 Ιδιοκτήτης Σπιτιού';

  @override
  String get roleMother => '👨‍👩‍👧 Μητέρα';

  @override
  String get roleFather => '👨‍👩‍👦 Πατέρας';

  @override
  String get roleChild => '👶 Παιδί';

  @override
  String get roleRoommate => '🏠 Συγκάτοικος';

  @override
  String get roleOtherResident => '🐾 Άλλος / Κάτοικος';

  @override
  String get noUpcomingExpirationsMessage =>
      'Δεν υπάρχουν προϊόντα με κοντινή ημερομηνία λήξης. 👍';

  @override
  String get expirationProductItem => 'Προϊόν με Ημερομηνία Λήξης';

  @override
  String get expirationProductSubtitle =>
      'Παρακολούθηση τροφίμων/φαρμάκων στο ψυγείο ή το ντουλάπι';

  @override
  String get warrantyDocumentItem => 'Προσθήκη Εγγράφου / Αρχείου Εγγύησης';

  @override
  String get warrantyDocumentSubtitle =>
      'Έγγραφα εγγύησης προϊόντων και αρχεία συσκευών';

  @override
  String get enterQuickExpense => 'Γρήγορη Εισαγωγή Εξόδου';

  @override
  String get amountLabel => 'Ποσό';

  @override
  String get amountRequired => 'Παρακαλώ εισάγετε ένα ποσό';

  @override
  String get validAmountRequired => 'Παρακαλώ εισάγετε ένα έγκυρο ποσό';

  @override
  String get shortDescriptionLabel => 'Σύντομη Περιγραφή';

  @override
  String get shortDescriptionHint => 'π.χ. Καφές, Σούπερ Μάρκετ κλπ.';

  @override
  String get descriptionRequired => 'Εισάγετε μια περιγραφή';

  @override
  String get categoryLabel => 'Κατηγορία';

  @override
  String get addToPaymentSchedule => 'Προσθήκη στο Πρόγραμμα Πληρωμών';

  @override
  String get editPaymentSchedule => 'Επεξεργασία Προγράμματος Πληρωμών';

  @override
  String get billExpenseOption => 'Λογαριασμός / Έξοδο';

  @override
  String get incomeCollectionOption => 'Έσοδο / Είσπραξη';

  @override
  String get scheduleTitleLabel =>
      'Τίτλος (π.χ. Λογαριασμός Ρεύματος, Ενοίκιο)';

  @override
  String get titleRequired => 'Παρακαλώ εισάγετε έναν τίτλο';

  @override
  String get dateLabel => 'Ημερομηνία';

  @override
  String get bankAccountNameOptional =>
      'Συνδεδεμένη Τράπεζα / Όνομα Λογαριασμού (Προαιρετικό)';

  @override
  String get markAsPaid => 'Σήμανση ως Πληρωμένο';

  @override
  String get repeatMonthly => 'Μηνιαία Επανάληψη';

  @override
  String get oneTimePaymentNotice => 'Εφάπαξ πληρωμή.';

  @override
  String get addToScheduleBtn => 'Προσθήκη στο Πρόγραμμα';

  @override
  String get addNewDocumentTitle => 'Προσθήκη Νέου Εγγράφου / Αρχείου';

  @override
  String get editDocumentTitle => 'Επεξεργασία Εγγράφου';

  @override
  String get documentTitleLabel => 'Τίτλος Εγγράφου';

  @override
  String get documentTitleHint => 'π.χ. Τίτλος Ιδιοκτησίας, Μισθωτήριο';

  @override
  String get notesDescriptionLabel => 'Περιγραφή / Σημειώσεις';

  @override
  String get notesDescriptionHint =>
      'π.χ. Αποθηκευμένο στο 2ο συρτάρι της αρχειοθήκης.';

  @override
  String get addFileImage => 'Προσθήκη Αρχείου / Εικόνας';

  @override
  String get selectPhotoDocument => 'Επιλογή Φωτογραφίας / Εγγράφου';

  @override
  String get saveDocumentBtn => 'Αποθήκευση Εγγράφου';

  @override
  String get addNewContactTitle => 'Προσθήκη Νέας Επαφής / Αριθμού Σέρβις';

  @override
  String get editContactTitle => 'Επεξεργασία Αριθμού';

  @override
  String get namePersonLabel => 'Όνομα / Πρόσωπο Επαφής';

  @override
  String get namePersonHint => 'π.χ. Υδραυλικός Γιώργος, Διαχείριση Κτιρίου';

  @override
  String get titleCategoryLabel => 'Τίτλος / Κατηγορία';

  @override
  String get titleCategoryHint => 'π.χ. Υδραυλικά, Ηλεκτρολογικά, Κλειδαράς';

  @override
  String get phoneNumberLabel => 'Αριθμός Τηλεφώνου';

  @override
  String get phoneNumberHint => 'π.χ. +30 691 234 5678';

  @override
  String get saveNumberBtn => 'Αποθήκευση Αριθμού';

  @override
  String get summary => 'Σύνοψη';

  @override
  String get creditCardExpenses => 'Έξοδα Πιστωτικής Κάρτας';

  @override
  String get cashExpenses => 'Έξοδα με Μετρητά';

  @override
  String get quickExpenses => 'Γρήγορα Έξοδα';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Παρακαλώ επιλέξτε ένα έγγραφο ή φωτογραφία.';

  @override
  String get editWarranty => 'Επεξεργασία Εγγραφής Εγγύησης';

  @override
  String get productDeviceName => 'Όνομα Προϊόντος / Συσκευής';

  @override
  String get productDeviceNameHint => 'π.χ. Ψυγείο, Φορητός Υπολογιστής...';

  @override
  String get brand => 'Μάρκα';

  @override
  String get brandHint => 'π.χ. Samsung, Apple...';

  @override
  String get store => 'Κατάστημα Αγοράς';

  @override
  String get storeHint => 'π.χ. Κωτσόβολος, Amazon...';

  @override
  String get purchaseDate => 'Ημερομηνία Αγοράς';

  @override
  String get warrantyEndDate => 'Ημερομηνία Λήξης Εγγύησης';

  @override
  String get hasInvoice => 'Διαθέσιμο Τιμολόγιο / Έγγραφο';

  @override
  String get icon => 'Εικονίδιο';

  @override
  String get optionalNotes => 'Σημειώσεις (Προαιρετικό)';

  @override
  String get optionalNotesHint => 'Επιπλέον πληροφορίες...';

  @override
  String get invoiceNumberOptional => 'Αριθμός Τιμολογίου (Προαιρετικό)';

  @override
  String get invoiceNumberHint => 'π.χ. AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Αλλαγή Αρχείου Τιμολογίου';

  @override
  String get uploadInvoiceFile => '📸 Βάλτε Εικόνα Τιμολογίου / PDF';

  @override
  String get saveChanges => 'Αποθήκευση Αλλαγών';

  @override
  String get productNameRequired => 'Το όνομα προϊόντος είναι υποχρεωτικό.';

  @override
  String get brandRequired => 'Η μάρκα είναι υποχρεωτική.';

  @override
  String get storeRequired => 'Το όνομα καταστήματος είναι υποχρεωτικό.';

  @override
  String get selectPurchaseDateWarning =>
      'Παρακαλώ επιλέξτε ημερομηνία αγοράς.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Παρακαλώ επιλέξτε ημερομηνία λήξης εγγύησης.';

  @override
  String get selectDateHint => 'Επιλογή Ημερομηνίας';

  @override
  String get addNewHomeInfo => 'Προσθήκη Νέων Πληροφοριών Σπιτιού';

  @override
  String get editHomeInfo => 'Επεξεργασία Πληροφοριών Σπιτιού';

  @override
  String get categorySelection => 'Επιλογή Κατηγορίας';

  @override
  String get guideTitle => 'Τίτλος Οδηγού';

  @override
  String get guideTitleHint =>
      'π.χ. Συνδρομή Αερίου, Βαλβίδα Νερού, Κωδικός Wi-Fi';

  @override
  String get importantValueLabel =>
      'Σημαντική Πληροφορία / Τιμή (Κλικ για Αντιγραφή)';

  @override
  String get importantValueHint => 'π.χ. Αρ. Συνδρομής: 123456, Κωδικός: xyz';

  @override
  String get detailedNotesLabel => 'Περιγραφή / Λεπτομερής Σημείωση';

  @override
  String get detailedNotesHint =>
      'π.χ. Ο μετρητής είναι στο ντουλάπι του μπαλκονιού δεξιά.';

  @override
  String get updateInfoBtn => 'Ενημέρωση Πληροφοριών';

  @override
  String get categoryWifi => '📶 Wi-Fi & Δίκτυο';

  @override
  String get categoryInstallation => '⚡ Εγκατάσταση & Υπηρεσίες';

  @override
  String get categoryPasswords => '🔑 Κωδικοί & Πρόσβαση';

  @override
  String get categoryGeneralHome => 'ℹ️ Γενικές Πληροφορίες Σπιτιού';

  @override
  String get themeSelection => 'Επιλογή Θέματος';

  @override
  String get themeSelectionSubtitle =>
      'Επιλέξτε εμφάνιση εφαρμογής (Σύστημα / Φωτεινό / Σκούρο)';

  @override
  String get themeSystem => 'Σύστημα (Προεπιλογή)';

  @override
  String get themeLight => 'Φωτεινό Θέμα';

  @override
  String get themeDark => 'Σκούρο Θέμα';

  @override
  String get editHomeNameTitle => 'Επεξεργασία Ονόματος Σπιτιού';

  @override
  String get editHomeNameLabel => 'Όνομα Σπιτιού';

  @override
  String get editHomeNameHint => 'π.χ. Σπίτι Παπαδόπουλου';

  @override
  String get homeNameUpdatedToast =>
      'Το όνομα σπιτιού ενημερώθηκε επιτυχώς! 🏠';

  @override
  String get customRoleOption => '✏️ Προσαρμοσμένος Ρόλος...';

  @override
  String get customRoleHint => 'Πληκτρολογήστε ρόλο...';

  @override
  String get aboutDeveloper => 'Δημιουργός: Samed Kalaycı';

  @override
  String get aboutCopyright =>
      '© 2026 Ev Asistanı. Με την επιφύλαξη παντός δικαιώματος.';

  @override
  String get addShoppingItemSub => 'Τρόφιμα, καθαρισμός και οικιακές ανάγκες';

  @override
  String get guestLoginSuccess => 'Η συνεδρία επισκέπτη ξεκίνησε. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Σύνδεση επισκέπτη απέτυχε: $error';
  }

  @override
  String get noUpcomingWarranties =>
      'Δεν υπάρχουν προσεχείς λήξεις εγγύησης. 👍';

  @override
  String get noUpcomingPayments => 'Δεν υπάρχουν προσεχείς πληρωμές. 👍';

  @override
  String get editProduct => 'Επεξεργασία προϊόντος';

  @override
  String get locationLabel => 'Τοποθεσία';

  @override
  String get locationHint => 'Π.χ.: Ψυγείο, Τροφοθήκη...';

  @override
  String get locationRequired => 'Η τοποθεσία είναι υποχρεωτική.';

  @override
  String get additionalNotesHint => 'Προσθήκη επιπλέον σημειώσεων...';

  @override
  String get selectExpirationDateWarning =>
      'Παρακαλώ επιλέξτε ημερομηνία λήξης.';

  @override
  String get productNameExampleHint => 'Π.χ.: Γάλα, Αυγά...';

  @override
  String get selectDate => 'Επιλέξτε ημερομηνία';

  @override
  String get signInBtn => 'Σύνδεση';

  @override
  String get signInFailed => 'Η σύνδεση απέτυχε.';

  @override
  String get signUpBtn => 'Εγγραφή';

  @override
  String get createAccount => 'Δημιουργία λογαριασμού';

  @override
  String get welcomeToApp => 'Καλώς ορίσατε στο Home Assistant';

  @override
  String get smartHomeTagline => 'Διαχειριστείτε το σπίτι σας έξυπνα';

  @override
  String get signInWithGoogle => 'Σύνδεση με Google';

  @override
  String get signInWithApple => 'Σύνδεση με Apple';

  @override
  String get tryAsGuest => 'Δοκιμάστε ως επισκέπτης';

  @override
  String get forgotPassword => 'Ξεχάσατε τον κωδικό πρόσβασης;';

  @override
  String get forgotPasswordDesc =>
      'Εισάγετε το email σας. Θα σας στείλουμε ένα σύνδεσμο επαναφοράς.';

  @override
  String get emailAddress => 'Διεύθυνση Email';

  @override
  String get passwordLabel => 'Κωδικός πρόσβασης';

  @override
  String get confirmPasswordLabel => 'Επιβεβαίωση κωδικού';

  @override
  String get confirmPasswordHint => 'Επιβεβαιώστε τον κωδικό σας';

  @override
  String get fullNameLabel => 'Ονοματεπώνυμο';

  @override
  String get fullNameRequired => 'Το ονοματεπώνυμο είναι υποχρεωτικό.';

  @override
  String get passwordRequired => 'Ο κωδικός πρόσβασης είναι υποχρεωτικός.';

  @override
  String get confirmPasswordRequired =>
      'Η επιβεβαίωση κωδικού είναι υποχρεωτική.';

  @override
  String get passwordsDoNotMatch => 'Οι κωδικοί πρόσβασης δεν ταιριάζουν.';

  @override
  String get emailRequired => 'Η διεύθυνση email είναι υποχρεωτική.';

  @override
  String get enterValidEmail => 'Παρακαλώ εισάγετε μια έγκυρη διεύθυνση email.';

  @override
  String get passwordMinLength =>
      'Ο κωδικός πρέπει να έχει τουλάχιστον 6 χαρακτήρες.';

  @override
  String get dontHaveAccount => 'Δεν έχετε λογαριασμό;';

  @override
  String get alreadyHaveAccount => 'Έχετε ήδη λογαριασμό;';

  @override
  String get orDivider => 'ή';

  @override
  String get send => 'Αποστολή';

  @override
  String get passwordResetSent =>
      'Ο σύνδεσμος επαναφοράς εστάλη στο email σας! 📧';

  @override
  String get googleLoginSuccess => 'Σύνδεση με Google επιτυχής. 👋';

  @override
  String get appleLoginSuccess => 'Σύνδεση με Apple επιτυχής. 👋';

  @override
  String get verificationEmailSent =>
      'Εστάλη σύνδεσμος επιβεβαίωσης. Παρακαλώ επιβεβαιώστε το email σας.';

  @override
  String get emailAlreadyInUse => 'Αυτή η διεύθυνση email χρησιμοποιείται ήδη.';

  @override
  String get weakPassword =>
      'Ο κωδικός είναι πολύ αδύναμος. Χρησιμοποιήστε τουλάχιστον 6 χαρακτήρες.';

  @override
  String get linkWithGoogle => 'Σύνδεση με Google';

  @override
  String get linkWithApple => 'Σύνδεση με Apple';

  @override
  String get linkWithEmail => 'Σύνδεση με Email';

  @override
  String get connecting => 'Σύνδεση...';

  @override
  String get emailHint => 'paradeigma@gmail.com';

  @override
  String get guestUser => 'Επισκέπτης';

  @override
  String get deleteAccountConfirmDesc =>
      'Είστε βέβαιοι ότι θέλετε να διαγράψετε το λογαριασμό σας και όλα τα προσωπικά σας δεδομένα; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get deleteAccountConfirmBtn => 'Ναι, διαγραφή';

  @override
  String get deleteAccountReauthNotice =>
      'Για λόγους ασφαλείας, παρακαλώ αποσυνδεθείτε και συνδεθείτε ξανά για να διαγράψετε το λογαριασμό σας.';

  @override
  String get adFreeActiveTitle => 'Έκδοση χωρίς διαφημίσεις ενεργή ✨';

  @override
  String get adFreeActiveDesc =>
      'Οι παρενθετικές διαφημίσεις αφαιρέθηκαν για όλη την οικογένειά σας. Απολαύστε το!';

  @override
  String get activeBadge => 'ΕΝΕΡΓΟ';

  @override
  String get buyAdFreeTitle => 'Αγορά έκδοσης χωρίς διαφημίσεις';

  @override
  String get buyAdFreeDesc =>
      'Όλες οι λειτουργίες είναι δωρεάν. Αφαιρέστε προαιρετικά τις παρενθετικές διαφημίσεις για όλη την οικογένεια.';

  @override
  String get monthlyYearlyFlexiblePlans => 'Μηνιαία & Ετήσια Ευέλικτα Σχέδια';

  @override
  String get inspectAndBuyPlans => 'Προβολή σχεδίων & αγορά';

  @override
  String get adFreeTitle => 'Έκδοση χωρίς διαφημίσεις';

  @override
  String get adFreeHeaderSubtitle =>
      'Όλες οι λειτουργίες είναι δωρεάν. Η συνδρομή είναι προαιρετική και αφαιρεί τις παρενθετικές διαφημίσεις για όλη την οικογένεια.';

  @override
  String get zeroAdsTitle => 'Χρήση Χωρίς Διαφημίσεις';

  @override
  String get zeroAdsSubtitle =>
      'Διαχειριστείτε το σπίτι σας χωρίς παρενθετικές διαφημίσεις.';

  @override
  String get allFamilyIncludedTitle => 'Μία Συνδρομή για Όλη την Οικογένεια';

  @override
  String get allFamilyIncludedSubtitle =>
      'Όλα τα μέλη της οικογένειας απολαμβάνουν χρήση χωρίς διαφημίσεις.';

  @override
  String get fasterPageTransitionsTitle => 'Ταχύτερες μεταβάσεις σελίδων';

  @override
  String get fasterPageTransitionsSubtitle =>
      'Η εφαρμογή εκτελείται πιο γρήγορα χωρίς τη φόρτωση διαφημίσεων.';

  @override
  String get annualPlanRecommended => 'Ετήσιο σχέδιο (Συνιστάται)';

  @override
  String get save30Percent => 'ΕΞΟΙΚΟΝΟΜΗΣΤΕ 30%';

  @override
  String get annualPlanSubprice => 'Καλύτερη τιμή με ετήσια πληρωμή';

  @override
  String get monthlyPlanTitle => 'Μηνιαίο σχέδιο';

  @override
  String get flexibleBadge => 'ΕΥΕΛΙΚΤΟ';

  @override
  String get cancelAnytimeSubprice => 'Ακυρώστε εύκολα ανά πάσα στιγμή';

  @override
  String get switchToAnnualPlan =>
      'Μετάβαση στο ετήσιο σχέδιο χωρίς διαφημίσεις';

  @override
  String get switchToMonthlyPlan =>
      'Μετάβαση στο μηνιαίο σχέδιο χωρίς διαφημίσεις';

  @override
  String get cancelNoticeIos =>
      'Μπορείτε να ακυρώσετε ανά πάσα στιγμή στις ρυθμίσεις του App Store / Apple ID.';

  @override
  String get cancelNoticeAndroid =>
      'Μπορείτε να ακυρώσετε ανά πάσα στιγμή στις ρυθμίσεις του Google Play Store.';

  @override
  String get termsOfUseEula => 'Όροι χρήσης (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Η συνδρομή χωρίς διαφημίσεις ενεργοποιήθηκε για όλη την οικογένεια!';

  @override
  String get purchasesRestoredToast =>
      '🎉 Οι αγορές αποκαταστάθηκαν με επιτυχία!';

  @override
  String get signOutAnonymousTitle => 'Αποσύνδεση από λογαριασμό επισκέπτη';

  @override
  String get signOutAnonymousDesc =>
      'Όλα τα δεδομένα σας και η πρόσβαση στην οικογένεια θα χαθούν. Είστε βέβαιοι ότι θέλετε να αποσυνδεθείτε χωρίς να συνδέσετε το λογαριασμό σας;';

  @override
  String get signOutConfirmDesc =>
      'Είστε βέβαιοι ότι θέλετε να αποσυνδεθείτε από το λογαριασμό σας;';

  @override
  String get linkAccountBtn => 'Σύνδεση λογαριασμού';

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingNext => 'Επόμενο';

  @override
  String get onboardingStart => 'Ξεκινήστε';

  @override
  String get onboardingTitle1 => 'Ο Ψηφιακός Βοηθός του Σπιτιού σας';

  @override
  String get onboardingDesc1 =>
      'Διαχειριστείτε εύκολα την οργάνωση του σπιτιού, τις ανάγκες και την οικογένειά σας κάτω από μια ασφαλή στέγη.';

  @override
  String get onboardingTitle2 => 'Εγγυήσεις & Έγγραφα Ασφαλή';

  @override
  String get onboardingDesc2 =>
      'Αποθηκεύστε εγγυήσεις, αποδείξεις και σημαντικά έγγραφα στο ψηφιακό σας θησαυροφυλάκιο.';

  @override
  String get onboardingTitle3 => 'Έξυπνος Προϋπολογισμός & Μείωση Σπατάλης';

  @override
  String get onboardingDesc3 =>
      'Παρακολουθήστε έσοδα και έξοδα σε πραγματικό χρόνο και ελέγξτε τις ημερομηνίες λήξης τροφίμων.';

  @override
  String get onboardingTitle4 => 'Κοινή Λίστα Αγορών & Αναγκών';

  @override
  String get onboardingDesc4 =>
      'Οργανώστε όλες τις ανάγκες του σπιτιού σε μια κοινή λίστα με την οικογένειά σας σε πραγματικό χρόνο.';

  @override
  String get manage => 'Διαχείριση';

  @override
  String get onboardingChip1A => 'Διαχείριση Οικογένειας';

  @override
  String get onboardingChip1B => 'Ζωντανός Συγχρονισμός';

  @override
  String get onboardingChip2A => 'Ψηφιακό Θησαυροφυλάκιο';

  @override
  String get onboardingChip2B => 'Ειδοποιήσεις Εγγύησης';

  @override
  String get onboardingChip3A => 'Έσοδα / Έξοδα';

  @override
  String get onboardingChip3B => 'Λήξη & Μηδέν Σπατάλη';

  @override
  String get onboardingChip4A => 'Κοινή Λίστα';

  @override
  String get onboardingChip4B => 'Άμεσος Συγχρονισμός';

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
