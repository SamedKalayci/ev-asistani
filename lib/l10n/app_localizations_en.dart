// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Home Assistant';

  @override
  String get languageSelection => 'Language Selection';

  @override
  String get languageSelectionSubtitle =>
      'Change app language (Turkish / English)';

  @override
  String get currencySelection => 'Currency';

  @override
  String get currencySelectionSubtitle =>
      'Select currency for budget and finance screens';

  @override
  String get preferencesAndSettings => 'Preferences & Settings';

  @override
  String get notificationSettings => 'Notification Settings';

  @override
  String get notificationSettingsSubtitle =>
      'Manage system notification preferences';

  @override
  String get about => 'About';

  @override
  String get aboutSubtitle => 'Home Assistant v1.1.0 (Firebase Enabled)';

  @override
  String get developerLabel => 'Developer: Samed Kalaycı';

  @override
  String get aboutDescription =>
      'Description: Smart home organization & family management app.';

  @override
  String get allRightsReserved => '© 2026 Home Assistant. All rights reserved.';

  @override
  String get privacyPolicy => 'Privacy Policy & Terms of Service';

  @override
  String get privacyPolicySubtitle =>
      'Review legal information and usage conditions';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutSubtitle => 'Safely sign out of your account';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountSubtitle =>
      'Permanently delete your account and data';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get confirm => 'Confirm';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get turkish => 'Turkish';

  @override
  String get english => 'English';

  @override
  String get german => 'German';

  @override
  String get spanish => 'Spanish';

  @override
  String get french => 'French';

  @override
  String get azerbaijani => 'Azerbaijani';

  @override
  String get greek => 'Greek';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get navHome => 'Home';

  @override
  String get navInventory => 'Inventory';

  @override
  String get navShopping => 'Shopping';

  @override
  String get navFinance => 'Finance';

  @override
  String get navProfile => 'Profile';

  @override
  String get shoppingListTitle => 'Shopping List';

  @override
  String get toBuyTab => 'To Buy';

  @override
  String get purchasedTab => 'Purchased';

  @override
  String get clearCompleted => 'Clear';

  @override
  String get newProductHint => 'Add new item...';

  @override
  String itemsCount(int count) {
    return '$count Items';
  }

  @override
  String get addShoppingItemTitle => 'Add Item to Shopping List';

  @override
  String get productNameLabel => 'Item Name';

  @override
  String get productNameHint => 'E.g. Milk, Bread, Eggs...';

  @override
  String get addToListBtn => 'Add to List';

  @override
  String itemAddedToast(String name) {
    return '\"$name\" added to shopping list! 🛒';
  }

  @override
  String get emptyShoppingList => 'Your shopping list is empty.';

  @override
  String get financeOverviewTab => 'Overview';

  @override
  String get householdWalletTab => 'Household Wallet';

  @override
  String get accountsTab => 'Accounts';

  @override
  String get viewSummary => 'View Summary';

  @override
  String get incomeExpenseBalance => 'Income/Expense Balance';

  @override
  String get totalIncome => 'Total Income';

  @override
  String get totalExpense => 'Total Expense';

  @override
  String get personalExpenses => 'Personal Expenses';

  @override
  String get noAccountYet => 'No accounts added yet.';

  @override
  String get paymentSchedule => 'Payment Schedule';

  @override
  String get realizedPayments => 'Realized Payments';

  @override
  String get accountScheduleHeader => 'Account / Schedule';

  @override
  String get monthlyFreeBudget => 'Remaining Free Budget';

  @override
  String get quickAddExpense => 'Quick Add Expense';

  @override
  String greetingUser(String name) {
    return 'Hello, $name';
  }

  @override
  String get quickAdd => 'Quick Add';

  @override
  String get expiringSoonTitle => 'Expirations Approaching';

  @override
  String get warrantiesExpiringTitle => 'Warranties Expiring & Ended';

  @override
  String get shoppingSummaryTitle => 'Shopping List Summary';

  @override
  String get viewAll => 'View All';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Urgent Items';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Urgent Warranties';
  }

  @override
  String get inventoryTitle => 'Home Inventory';

  @override
  String get expirationTab => 'Expiration';

  @override
  String get warrantyTab => 'Warranties';

  @override
  String get vaultTab => 'Home Vault';

  @override
  String get addExpirationItem => 'Add Item';

  @override
  String get addWarrantyItem => 'Add Warranty';

  @override
  String get periodicMaintenance => 'Maintenance Schedule';

  @override
  String get homeGuideWifi => 'Home Guide & Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Critical home documents, guides, and emergency numbers are encrypted and safely stored.';

  @override
  String get myHomeAndFamily => 'My Home & Family Management';

  @override
  String get inviteCode => 'Invite Code';

  @override
  String get familyMembers => 'Family Members';

  @override
  String get proMember => 'PRO Member';

  @override
  String get proHouseOwner => 'PRO Homeowner';

  @override
  String get houseOwner => 'Homeowner';

  @override
  String get legalSection => 'Legal';

  @override
  String get legalAndInfo => 'Legal & Info';

  @override
  String get accountActions => 'Account Actions';

  @override
  String get removeAdsTitle => 'Remove Ads (Ad-Free)';

  @override
  String memberCount(int count) {
    return '$count Member';
  }

  @override
  String get removeAdsSubtitle =>
      'Remove interstitial ads for your entire family.';

  @override
  String get removeAdsActive => 'Ad-Free Version Active ✅';

  @override
  String get specialPriceOffer => 'Special Price! Only the cost of a coffee.';

  @override
  String get buyNow => 'Buy Now';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get introPopupTitle => 'Use Home Assistant Ad-Free!';

  @override
  String get introPopupDesc =>
      'Permanently remove all ads for a very low one-time price.';

  @override
  String get skipForNow => 'Skip for Now';

  @override
  String get shoppingListSubtitle =>
      'Easily track items to buy and purchased items.';

  @override
  String get clearCompletedConfirmTitle => 'Clear Purchased';

  @override
  String get clearCompletedConfirmDesc =>
      'All purchased items will be removed from the list. Continue?';

  @override
  String get emptyShoppingListDesc =>
      'You can add products you need like bread, milk, or fruit from the field above.';

  @override
  String get allPurchasedMessage => 'All items purchased! 🎉';

  @override
  String get delete => 'Delete';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeBank => 'Bank';

  @override
  String get accountTypeCreditCard => 'Credit Card';

  @override
  String get accountTypeDebtCredit => 'Current (Debt/Credit)';

  @override
  String statementCutoff(String day) {
    return 'Statement cutoff: $day';
  }

  @override
  String get planBudget => 'Plan Budget';

  @override
  String get categoryBudgets => 'Category Budgets';

  @override
  String get noBudgetsSet =>
      'You have not set any budget target yet. Click \"Plan Budget\" to start.';

  @override
  String get limitExceeded => 'Limit exceeded!';

  @override
  String get noExpensesPeriod => 'No expenses for this period.';

  @override
  String get expenseHistory => 'Expense History';

  @override
  String get noRecordsFound => 'No records found.';

  @override
  String get financeManagementPro => 'Finance Management PRO';

  @override
  String get financeProDesc =>
      'Upgrade to PRO membership to control all family income, expenses, bank accounts, payment schedules, and cash flow.';

  @override
  String get expirationTitle => 'Expiration Dates';

  @override
  String get freshnessSubtitle =>
      'Track the freshness of items in your inventory.';

  @override
  String get searchProductLocationHint => 'Search product name or location...';

  @override
  String get clearExpired => 'Clear Expired Items';

  @override
  String get noProductsYet => 'No Products Yet';

  @override
  String get noProductsFound => 'No Products Found';

  @override
  String get addFirstProductDesc =>
      'Press \"Add Product\" to add your first item.';

  @override
  String get noMatchingProductsDesc =>
      'No products match your search or filter criteria.';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get expirationDateLabel => 'Expiration Date';

  @override
  String get trashAndShopping => 'Discard & Add to Shopping';

  @override
  String get warrantyTrackingTitle => 'Warranty Tracking';

  @override
  String get warrantySubtitle =>
      'Track warranty periods of your devices and items.';

  @override
  String get searchDeviceBrandHint => 'Search device, brand, or store...';

  @override
  String get noWarrantyRecordsYet => 'No Warranty Records Yet';

  @override
  String get noWarrantyRecordsFound => 'No Warranty Records Found';

  @override
  String get addFirstWarrantyDesc =>
      'Press \"Add Warranty\" to add your first warranty record.';

  @override
  String get noMatchingWarrantiesDesc =>
      'No records match your search or filter criteria.';

  @override
  String get documentsAndWarranties => 'Documents & Warranties';

  @override
  String get serviceAndEmergencyNumbers => 'Service & Emergency Numbers';

  @override
  String get uploadDocument => 'Upload Document';

  @override
  String get noDocumentsTitle => 'No Documents Found';

  @override
  String get noDocumentsDesc =>
      'Safely store deeds, insurance policies, or important documents in Digital Home Vault.';

  @override
  String get uploadFirstDocument => 'Upload First Document';

  @override
  String get addNumber => 'Add Number';

  @override
  String get noEmergencyContactsTitle => 'No Saved Numbers';

  @override
  String get noEmergencyContactsDesc =>
      'Add electrician, plumber, or emergency contacts for one-tap calling.';

  @override
  String get addFirstNumber => 'Add First Number';

  @override
  String get call => 'Call';

  @override
  String get copy => 'Copy';

  @override
  String get newMaintenanceTask => 'New Periodic Maintenance Task';

  @override
  String get maintenanceTitleLabel => 'Maintenance Name';

  @override
  String get maintenanceTitleHint =>
      'e.g. Boiler Annual Service, AC Filter Cleaning';

  @override
  String get descriptionLabel => 'Description / Details';

  @override
  String get descriptionHint => 'e.g. Wash filters, call technician.';

  @override
  String get scheduledDateLabel => 'Scheduled Maintenance Date';

  @override
  String get saveTask => 'Save Task';

  @override
  String get addHomeInfo => '+ Add Home Info';

  @override
  String get noGuideTitle => 'No Guide Info Found';

  @override
  String get noGuideDesc =>
      'Share Wi-Fi passwords, subscription numbers, or valve locations instantly with household members.';

  @override
  String get deleteItem => 'Delete';

  @override
  String get deleteConfirmDesc => 'will be permanently deleted.';

  @override
  String get addWarranty => 'Add Warranty';

  @override
  String get addMaintenanceTask => 'Add Maintenance';

  @override
  String get noMaintenanceTasksTitle => 'No Maintenance Tasks';

  @override
  String get noMaintenanceTasksDesc =>
      'Add boiler maintenance, chimney cleaning, or filter replacements to get reminders on time.';

  @override
  String get addFirstMaintenanceTask => 'Add First Maintenance Task';

  @override
  String get consentByContinuing => 'By continuing, you agree to our ';

  @override
  String get consentTermsAndPrivacy => 'Terms of Use and Privacy Policy';

  @override
  String get consentAcceptSuffix => '.';

  @override
  String get registerConsentPrefix => 'I read and accept the ';

  @override
  String get registerConsentSuffix => '.';

  @override
  String get registerConsentError => 'You must accept the terms to continue.';

  @override
  String get addProduct => 'Add Product';

  @override
  String get perMonthSuffix => '/ this month';

  @override
  String get freeBudgetDescription =>
      'The amount remaining from monthly net income after fixed expenses are deducted.';

  @override
  String get viewDetails => 'View Details';

  @override
  String get everythingLooksGood => 'Everything in your home looks good.';

  @override
  String get statusAll => 'All';

  @override
  String get statusExpiredChip => 'Expired';

  @override
  String get statusCriticalChip => 'Critical';

  @override
  String get statusUpcomingChip => 'Upcoming';

  @override
  String get statusSafeChip => 'Safe';

  @override
  String get statusExpired => 'Expired';

  @override
  String get statusToday => 'Last Day Today';

  @override
  String daysLeft(int count) {
    return '$count Days Left';
  }

  @override
  String get budgetPlanDescription =>
      'Set your monthly spending goals. You can leave unwanted categories blank.';

  @override
  String get categoryDiningOut => 'Dining Out';

  @override
  String get categoryKitchenGrocery => 'Kitchen & Grocery';

  @override
  String get categoryHomeBills => 'Home & Bills';

  @override
  String get categoryShoppingPersonal => 'Shopping & Personal';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryEntertainmentSubscriptions =>
      'Entertainment & Subscriptions';

  @override
  String get categoryOther => 'Other';

  @override
  String get saveBudgets => 'Save Targets';

  @override
  String get limitAmountHint => 'Limit (₺)';

  @override
  String get financialStatus => 'Financial Status';

  @override
  String get periodYearly => 'Yearly';

  @override
  String get periodMonthly => 'Monthly';

  @override
  String get periodWeekly => 'Weekly';

  @override
  String get periodDaily => 'Daily';

  @override
  String get netStatus => 'Net Status';

  @override
  String get yearlyNetStatus => 'Yearly Net Status';

  @override
  String get monthlyNetStatus => 'Monthly Net Status';

  @override
  String get weeklyNetStatus => 'Weekly Net Status';

  @override
  String get dailyNetStatus => 'Daily Net Status';

  @override
  String get upcomingPendingTransactions => 'Upcoming Pending Transactions';

  @override
  String get recentTransactions => 'Recent Transactions';

  @override
  String get futureIncome => 'Future Income';

  @override
  String get upcomingPayment => 'Upcoming Payment';

  @override
  String get noTransactionsPeriod => 'No transactions in this period.';

  @override
  String get budgetPlanUpdated => 'Budget targets updated!';

  @override
  String get linkAccountTitle => 'Link Your Account';

  @override
  String get guestModeDesc =>
      'You are in guest mode. Make your account permanent without losing data.';

  @override
  String get guestModeBottomSheetDesc =>
      'You are in guest mode. Select a sign-in method to create a permanent account so you don\'t lose your data.';

  @override
  String get connectionOptions => 'Sign-in Options';

  @override
  String get userRoleLabel => 'User';

  @override
  String get anonymousSession => 'Anonymous Session';

  @override
  String get notMemberOfFamilyYet => 'Not Connected to a Family Yet';

  @override
  String get notMemberOfHomeYet => 'Not Connected to a Home Yet';

  @override
  String get noHomeSyncDesc =>
      'Create a home or join an existing home with an invite code to sync items and shopping lists.';

  @override
  String get createHome => 'Create Home';

  @override
  String get enterCode => 'Enter Code';

  @override
  String get createOrJoinHome => 'Create or Join Home';

  @override
  String get createNewHomeTitle => 'Create New Home / Family';

  @override
  String get createNewHomeDesc =>
      'Name your home. You can create your home for free by watching 1 short ad.';

  @override
  String get homeNameLabel => 'Home / Family Name';

  @override
  String get homeNameHint => 'e.g. Smith Family';

  @override
  String get homeNameRequired => 'Home name is required.';

  @override
  String get roleInHomeLabel => 'Your Role in Home';

  @override
  String get roleHouseOwner => '👑 House Owner';

  @override
  String get roleMother => '👨‍👩‍👧 Mother';

  @override
  String get roleFather => '👨‍👩‍👦 Father';

  @override
  String get roleChild => '👶 Child';

  @override
  String get roleRoommate => '🏠 Roommate';

  @override
  String get roleOtherResident => '🐾 Other/Resident';

  @override
  String get noUpcomingExpirationsMessage =>
      'No products with upcoming expiration dates. 👍';

  @override
  String get expirationProductItem => 'Expiration Date Product';

  @override
  String get expirationProductSubtitle =>
      'Track food/medicine in fridge or pantry';

  @override
  String get warrantyDocumentItem => 'Add Warranty Document / File';

  @override
  String get warrantyDocumentSubtitle =>
      'Product warranty documents and appliance files';

  @override
  String get enterQuickExpense => 'Quick Add Expense';

  @override
  String get amountLabel => 'Amount';

  @override
  String get amountRequired => 'Please enter an amount';

  @override
  String get validAmountRequired => 'Please enter a valid amount';

  @override
  String get shortDescriptionLabel => 'Short Description';

  @override
  String get shortDescriptionHint => 'e.g. Coffee, Grocery etc.';

  @override
  String get descriptionRequired => 'Enter a description';

  @override
  String get categoryLabel => 'Category';

  @override
  String get addToPaymentSchedule => 'Add to Payment Schedule';

  @override
  String get editPaymentSchedule => 'Edit Payment Schedule';

  @override
  String get billExpenseOption => 'Bill / Expense';

  @override
  String get incomeCollectionOption => 'Income / Collection';

  @override
  String get scheduleTitleLabel => 'Title (e.g. Electricity Bill, Rent)';

  @override
  String get titleRequired => 'Please enter a title';

  @override
  String get dateLabel => 'Date';

  @override
  String get bankAccountNameOptional =>
      'Associated Bank / Account Name (Optional)';

  @override
  String get markAsPaid => 'Mark as Paid';

  @override
  String get repeatMonthly => 'Repeat Monthly';

  @override
  String get oneTimePaymentNotice => 'One-time payment.';

  @override
  String get addToScheduleBtn => 'Add to Schedule';

  @override
  String get addNewDocumentTitle => 'Add New Document / File';

  @override
  String get editDocumentTitle => 'Edit Document';

  @override
  String get documentTitleLabel => 'Document Title';

  @override
  String get documentTitleHint => 'e.g. Title Deed, Lease Agreement';

  @override
  String get notesDescriptionLabel => 'Description / Notes';

  @override
  String get notesDescriptionHint =>
      'e.g. Stored in 2nd drawer of file cabinet.';

  @override
  String get addFileImage => 'Add File / Image';

  @override
  String get selectPhotoDocument => 'Select Photo / Document';

  @override
  String get saveDocumentBtn => 'Save Document';

  @override
  String get addNewContactTitle => 'Add New Contact / Service Number';

  @override
  String get editContactTitle => 'Edit Number';

  @override
  String get namePersonLabel => 'Name / Contact Person';

  @override
  String get namePersonHint => 'e.g. Plumber John, Building Management';

  @override
  String get titleCategoryLabel => 'Title / Category';

  @override
  String get titleCategoryHint =>
      'e.g. Plumbing, Electricity, Locksmith, Admin';

  @override
  String get phoneNumberLabel => 'Phone Number';

  @override
  String get phoneNumberHint => 'e.g. +1 555 123 4567';

  @override
  String get saveNumberBtn => 'Save Number';

  @override
  String get summary => 'Summary';

  @override
  String get creditCardExpenses => 'Credit Card Expenses';

  @override
  String get cashExpenses => 'Cash Expenses';

  @override
  String get quickExpenses => 'Quick Expenses';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Please select a document or photo.';

  @override
  String get editWarranty => 'Edit Warranty Record';

  @override
  String get productDeviceName => 'Product / Device Name';

  @override
  String get productDeviceNameHint => 'e.g. Fridge, Laptop...';

  @override
  String get brand => 'Brand';

  @override
  String get brandHint => 'e.g. Samsung, Apple...';

  @override
  String get store => 'Store';

  @override
  String get storeHint => 'e.g. Amazon, BestBuy...';

  @override
  String get purchaseDate => 'Purchase Date';

  @override
  String get warrantyEndDate => 'Warranty End Date';

  @override
  String get hasInvoice => 'Invoice / Document Available';

  @override
  String get icon => 'Icon';

  @override
  String get optionalNotes => 'Notes (Optional)';

  @override
  String get optionalNotesHint => 'Additional info...';

  @override
  String get invoiceNumberOptional => 'Invoice Number (Optional)';

  @override
  String get invoiceNumberHint => 'e.g. AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Change Invoice File';

  @override
  String get uploadInvoiceFile => '📸 Upload Invoice Image / PDF';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get productNameRequired => 'Product name is required.';

  @override
  String get brandRequired => 'Brand is required.';

  @override
  String get storeRequired => 'Store name is required.';

  @override
  String get selectPurchaseDateWarning => 'Please select purchase date.';

  @override
  String get selectWarrantyEndDateWarning => 'Please select warranty end date.';

  @override
  String get selectDateHint => 'Select Date';

  @override
  String get addNewHomeInfo => 'Add New Home Info';

  @override
  String get editHomeInfo => 'Edit Home Info';

  @override
  String get categorySelection => 'Category Selection';

  @override
  String get guideTitle => 'Guide Title';

  @override
  String get guideTitleHint =>
      'e.g. Gas Subscription, Water Valve, Wi-Fi Password';

  @override
  String get importantValueLabel => 'Important Info / Value (Click to Copy)';

  @override
  String get importantValueHint =>
      'e.g. Sub No: 123456, Password: xyz, Blue Valve';

  @override
  String get detailedNotesLabel => 'Description / Detailed Note';

  @override
  String get detailedNotesHint =>
      'e.g. Meter is inside balcony cabinet on right.';

  @override
  String get updateInfoBtn => 'Update Info';

  @override
  String get categoryWifi => '📶 Wi-Fi & Network';

  @override
  String get categoryInstallation => '⚡ Installation & Utilities';

  @override
  String get categoryPasswords => '🔑 Passwords & Codes';

  @override
  String get categoryGeneralHome => 'ℹ️ General Home Info';

  @override
  String get themeSelection => 'Theme Selection';

  @override
  String get themeSelectionSubtitle =>
      'Choose app appearance (System / Light / Dark)';

  @override
  String get themeSystem => 'System (Default)';

  @override
  String get themeLight => 'Light Theme';

  @override
  String get themeDark => 'Dark Theme';

  @override
  String get editHomeNameTitle => 'Edit Home Name';

  @override
  String get editHomeNameLabel => 'Home Name';

  @override
  String get editHomeNameHint => 'e.g. Smith Home, Apartment #4';

  @override
  String get homeNameUpdatedToast => 'Home name updated successfully! 🏠';

  @override
  String get customRoleOption => '✏️ Custom Role...';

  @override
  String get customRoleHint => 'Type role name (e.g. Guest, Uncle)...';

  @override
  String get aboutDeveloper => 'Developer: Samed Kalaycı';

  @override
  String get aboutCopyright => '© 2026 Ev Asistanı. All rights reserved.';

  @override
  String get addShoppingItemSub =>
      'Missing groceries, cleaning and household needs';

  @override
  String get guestLoginSuccess => 'Guest session started. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Guest sign-in failed: $error';
  }

  @override
  String get noUpcomingWarranties => 'No upcoming warranty expirations. 👍';

  @override
  String get noUpcomingPayments => 'No upcoming payments. 👍';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get locationLabel => 'Location';

  @override
  String get locationHint => 'Ex: Fridge, Pantry...';

  @override
  String get locationRequired => 'Location is required.';

  @override
  String get additionalNotesHint => 'Add additional notes...';

  @override
  String get selectExpirationDateWarning => 'Please select expiration date.';

  @override
  String get productNameExampleHint => 'Ex: Milk, Eggs...';

  @override
  String get selectDate => 'Select Date';

  @override
  String get signInBtn => 'Sign In';

  @override
  String get signInFailed => 'Sign-in failed.';

  @override
  String get signUpBtn => 'Sign Up';

  @override
  String get createAccount => 'Create Account';

  @override
  String get welcomeToApp => 'Welcome to Home Assistant';

  @override
  String get smartHomeTagline => 'Manage everything in your home smartly';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get tryAsGuest => 'Try as Guest (Without Account)';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get forgotPasswordDesc =>
      'Enter your account email. We will send you a password reset link.';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Confirm your password';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get fullNameRequired => 'Full name is required.';

  @override
  String get passwordRequired => 'Password is required.';

  @override
  String get confirmPasswordRequired => 'Password confirmation is required.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get emailRequired => 'Email address is required.';

  @override
  String get enterValidEmail => 'Please enter a valid email address.';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters.';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get orDivider => 'or';

  @override
  String get send => 'Send';

  @override
  String get passwordResetSent => 'Password reset link sent to your email! 📧';

  @override
  String get googleLoginSuccess => 'Signed in with Google. 👋';

  @override
  String get appleLoginSuccess => 'Signed in with Apple. 👋';

  @override
  String get verificationEmailSent =>
      'Verification email sent. Please verify your email and sign in.';

  @override
  String get emailAlreadyInUse => 'This email address is already in use.';

  @override
  String get weakPassword => 'Password is too weak. Use at least 6 characters.';

  @override
  String get linkWithGoogle => 'Link with Google';

  @override
  String get linkWithApple => 'Link with Apple';

  @override
  String get linkWithEmail => 'Link with Email';

  @override
  String get connecting => 'Connecting...';

  @override
  String get emailHint => 'example@gmail.com';

  @override
  String get guestUser => 'Guest';

  @override
  String get deleteAccountConfirmDesc =>
      'Are you sure you want to delete your account and all personal data? This action cannot be undone.';

  @override
  String get deleteAccountConfirmBtn => 'Yes, Delete';

  @override
  String get deleteAccountReauthNotice =>
      'For security reasons, please log out and log back in to delete your account.';

  @override
  String get adFreeActiveTitle => 'Ad-Free Version Active ✨';

  @override
  String get adFreeActiveDesc =>
      'Interstitial ads are removed for your entire family. Enjoy!';

  @override
  String get activeBadge => 'ACTIVE';

  @override
  String get buyAdFreeTitle => 'Get Ad-Free Version';

  @override
  String get buyAdFreeDesc =>
      'All features are free. Optionally subscribe to remove interstitial ads for your whole family.';

  @override
  String get monthlyYearlyFlexiblePlans => 'Monthly & Yearly Flexible Plans';

  @override
  String get inspectAndBuyPlans => 'Inspect & Choose Plan';

  @override
  String get adFreeTitle => 'Ad-Free Version';

  @override
  String get adFreeHeaderSubtitle =>
      'All features are free. Subscribing is optional and removes interstitial ads for your entire family.';

  @override
  String get zeroAdsTitle => 'Ad-Free Experience';

  @override
  String get zeroAdsSubtitle => 'Manage your home without interstitial ads.';

  @override
  String get allFamilyIncludedTitle => 'One Subscription for the Whole Family';

  @override
  String get allFamilyIncludedSubtitle =>
      'Every family member enjoys an ad-free experience.';

  @override
  String get fasterPageTransitionsTitle => 'Faster Page Transitions';

  @override
  String get fasterPageTransitionsSubtitle =>
      'App runs lighter and faster without ad loading overhead.';

  @override
  String get annualPlanRecommended => 'Annual Plan (Recommended)';

  @override
  String get save30Percent => 'SAVE 30%';

  @override
  String get annualPlanSubprice => 'Best value with yearly payment';

  @override
  String get monthlyPlanTitle => 'Monthly Plan';

  @override
  String get flexibleBadge => 'FLEXIBLE';

  @override
  String get cancelAnytimeSubprice => 'Cancel easily anytime';

  @override
  String get switchToAnnualPlan => 'Switch to Annual Ad-Free Plan';

  @override
  String get switchToMonthlyPlan => 'Switch to Monthly Ad-Free Plan';

  @override
  String get cancelNoticeIos =>
      'You can cancel anytime in your App Store / Apple ID settings.';

  @override
  String get cancelNoticeAndroid =>
      'You can cancel anytime in your Google Play Store settings.';

  @override
  String get termsOfUseEula => 'Terms of Use (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Ad-free subscription activated for your whole family!';

  @override
  String get purchasesRestoredToast => '🎉 Purchases successfully restored!';

  @override
  String get signOutAnonymousTitle => 'Sign Out from Guest Account';

  @override
  String get signOutAnonymousDesc =>
      'All your data and family access will be lost. Are you sure you want to sign out without linking your account?';

  @override
  String get signOutConfirmDesc =>
      'Are you sure you want to sign out from your account?';

  @override
  String get linkAccountBtn => 'Link Account';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get onboardingTitle1 => 'Your Digital Home Assistant';

  @override
  String get onboardingDesc1 =>
      'Easily manage your home organization, daily needs, and family members under one secure roof.';

  @override
  String get onboardingTitle2 => 'Warranties & Documents Safe';

  @override
  String get onboardingDesc2 =>
      'Store your warranties, receipts, and important documents in your digital vault; never miss expiration dates.';

  @override
  String get onboardingTitle3 => 'Smart Budget & Zero Waste';

  @override
  String get onboardingDesc3 =>
      'Track income and expenses in real-time, monitor food expiration dates, and prevent household waste.';

  @override
  String get onboardingTitle4 => 'Shared Shopping & Needs List';

  @override
  String get onboardingDesc4 =>
      'Organize all household needs in a shared list with your family; never forget items and stay synced in real-time.';

  @override
  String get manage => 'Manage';

  @override
  String get onboardingChip1A => 'Family Management';

  @override
  String get onboardingChip1B => 'Live Sync';

  @override
  String get onboardingChip2A => 'Digital Vault';

  @override
  String get onboardingChip2B => 'Warranty Alerts';

  @override
  String get onboardingChip3A => 'Income / Expense';

  @override
  String get onboardingChip3B => 'Expiry & Zero Waste';

  @override
  String get onboardingChip4A => 'Shared List';

  @override
  String get onboardingChip4B => 'Instant Sync';
}
