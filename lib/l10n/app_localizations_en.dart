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
