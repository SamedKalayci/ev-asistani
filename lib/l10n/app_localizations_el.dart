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
}
