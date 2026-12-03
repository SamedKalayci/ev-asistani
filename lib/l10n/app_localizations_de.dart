// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Haushaltsassistent';

  @override
  String get languageSelection => 'Sprachauswahl';

  @override
  String get languageSelectionSubtitle => 'App-Sprache ändern';

  @override
  String get currencySelection => 'Währung';

  @override
  String get currencySelectionSubtitle =>
      'Währung für Budget- und Finanzbildschirme auswählen';

  @override
  String get preferencesAndSettings => 'Einstellungen & Optionen';

  @override
  String get notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String get notificationSettingsSubtitle =>
      'Systembenachrichtigungen verwalten';

  @override
  String get about => 'Über die App';

  @override
  String get aboutSubtitle => 'Haushaltsassistent v1.1.0 (Firebase Aktiv)';

  @override
  String get developerLabel => 'Entwickler: Samed Kalaycı';

  @override
  String get aboutDescription =>
      'Beschreibung: Intelligente Haushaltsorganisation.';

  @override
  String get allRightsReserved =>
      '© 2026 Haushaltsassistent. Alle Rechte vorbehalten.';

  @override
  String get privacyPolicy => 'Datenschutz & Nutzungsbedingungen';

  @override
  String get privacyPolicySubtitle => 'Rechtliche Hinweise einsehen';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutSubtitle => 'Sicher vom Konto abmelden';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountSubtitle => 'Konto und Daten dauerhaft löschen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get selectLanguage => 'Sprache wählen';

  @override
  String get turkish => 'Türkisch';

  @override
  String get english => 'Englisch';

  @override
  String get german => 'Deutsch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get french => 'Französisch';

  @override
  String get azerbaijani => 'Aserbaidschanisch';

  @override
  String get greek => 'Griechisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get navHome => 'Startseite';

  @override
  String get navInventory => 'Inventar';

  @override
  String get navShopping => 'Einkauf';

  @override
  String get navFinance => 'Finanzen';

  @override
  String get navProfile => 'Profil';

  @override
  String get shoppingListTitle => 'Einkaufsliste';

  @override
  String get toBuyTab => 'Einzukaufen';

  @override
  String get purchasedTab => 'Gekauft';

  @override
  String get clearCompleted => 'Löschen';

  @override
  String get newProductHint => 'Neues Produkt hinzufügen...';

  @override
  String itemsCount(int count) {
    return '$count Artikel';
  }

  @override
  String get addShoppingItemTitle => 'Artikel zur Einkaufsliste hinzufügen';

  @override
  String get productNameLabel => 'Produktname';

  @override
  String get productNameHint => 'z.B. Milch, Brot, Eier...';

  @override
  String get addToListBtn => 'Zur Liste hinzufügen';

  @override
  String itemAddedToast(String name) {
    return '\"$name\" zur Einkaufsliste hinzugefügt! 🛒';
  }

  @override
  String get emptyShoppingList => 'Ihre Einkaufsliste ist leer.';

  @override
  String get financeOverviewTab => 'Übersicht';

  @override
  String get householdWalletTab => 'Haushaltskasse';

  @override
  String get accountsTab => 'Konten';

  @override
  String get viewSummary => 'Zusammenfassung';

  @override
  String get incomeExpenseBalance => 'Einnahmen/Ausgaben';

  @override
  String get totalIncome => 'Gesamteinnahmen';

  @override
  String get totalExpense => 'Gesamtausgaben';

  @override
  String get personalExpenses => 'Persönliche Ausgaben';

  @override
  String get noAccountYet => 'Noch kein Konto hinzugefügt.';

  @override
  String get paymentSchedule => 'Zahlungsplan';

  @override
  String get realizedPayments => 'Ausgeführt';

  @override
  String get accountScheduleHeader => 'Konto / Zeitplan';

  @override
  String get monthlyFreeBudget => 'Verbleibendes freies Budget';

  @override
  String get quickAddExpense => 'Schnellausgabe hinzufügen';

  @override
  String greetingUser(String name) {
    return 'Hallo, $name';
  }

  @override
  String get quickAdd => 'Schnell hinzufügen';

  @override
  String get expiringSoonTitle => 'Ablaufende Produkte';

  @override
  String get warrantiesExpiringTitle => 'Ablaufende Garantien';

  @override
  String get shoppingSummaryTitle => 'Einkaufslisten-Übersicht';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Dringende Artikel';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Dringende Garantien';
  }

  @override
  String get inventoryTitle => 'Haushaltsinventar';

  @override
  String get expirationTab => 'Ablaufdatum';

  @override
  String get warrantyTab => 'Garantien';

  @override
  String get vaultTab => 'Tresor';

  @override
  String get addExpirationItem => 'Produkt hinzufügen';

  @override
  String get addWarrantyItem => 'Garantie hinzufügen';

  @override
  String get periodicMaintenance => 'Wartungsplan';

  @override
  String get homeGuideWifi => 'WLAN & Hausratgeber';

  @override
  String get digitalVaultSubtitle =>
      'Wichtige Dokumente und Notfallnummern werden verschlüsselt gespeichert.';

  @override
  String get myHomeAndFamily => 'Mein Zuhause & Familie';

  @override
  String get inviteCode => 'Einladungscode';

  @override
  String get familyMembers => 'Familienmitglieder';

  @override
  String get proMember => 'PRO-Mitglied';

  @override
  String get proHouseOwner => 'PRO-Hauseigentümer';

  @override
  String get houseOwner => 'Hauseigentümer';

  @override
  String get legalSection => 'Rechtliches';

  @override
  String get legalAndInfo => 'Rechtliches & Info';

  @override
  String get accountActions => 'Kontoaktionen';

  @override
  String get removeAdsTitle => 'Werbung entfernen';

  @override
  String memberCount(int count) {
    return '$count Mitglied';
  }

  @override
  String get removeAdsSubtitle =>
      'Entfernen Sie Zwischenwerbung für Ihre ganze Familie.';

  @override
  String get removeAdsActive => 'Werbefreie Version aktiv ✅';

  @override
  String get specialPriceOffer => 'Sonderpreis! Nur der Preis eines Kaffees.';

  @override
  String get buyNow => 'Jetzt kaufen';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get introPopupTitle => 'Verwenden Sie den Assistenten werbefrei!';

  @override
  String get introPopupDesc =>
      'Entfernen Sie alle Anzeigen dauerhaft für einen einmaligen Preis.';

  @override
  String get skipForNow => 'Vorerst überspringen';

  @override
  String get shoppingListSubtitle =>
      'Verfolgen Sie einfach zu kaufende und gekaufte Artikel.';

  @override
  String get clearCompletedConfirmTitle => 'Gekaufte löschen';

  @override
  String get clearCompletedConfirmDesc =>
      'Alle gekauften Artikel werden aus der Liste entfernt. Fortfahren?';

  @override
  String get emptyShoppingListDesc =>
      'Sie können benötigte Produkte wie Brot, Milch oder Obst im obigen Feld hinzufügen.';

  @override
  String get allPurchasedMessage => 'Alle Artikel gekauft! 🎉';

  @override
  String get delete => 'Löschen';

  @override
  String get accountTypeCash => 'Bargeld';

  @override
  String get accountTypeBank => 'Bank';

  @override
  String get accountTypeCreditCard => 'Kreditkarte';

  @override
  String get accountTypeDebtCredit => 'Konto (Schulden/Guthaben)';

  @override
  String statementCutoff(String day) {
    return 'Abrechnungstag: $day';
  }

  @override
  String get planBudget => 'Budget planen';

  @override
  String get categoryBudgets => 'Kategorie-Budgets';

  @override
  String get noBudgetsSet => 'Sie haben noch kein Budgetziel festgelegt.';

  @override
  String get limitExceeded => 'Limit überschritten!';

  @override
  String get noExpensesPeriod => 'Keine Ausgaben in diesem Zeitraum.';

  @override
  String get expenseHistory => 'Ausgabenverlauf';

  @override
  String get noRecordsFound => 'Keine Einträge gefunden.';

  @override
  String get financeManagementPro => 'Finanzmanagement PRO';

  @override
  String get financeProDesc =>
      'Upgrade auf PRO, um alle Einnahmen, Ausgaben und Konten zu verwalten.';

  @override
  String get expirationTitle => 'MHD & Ablaufdaten';

  @override
  String get freshnessSubtitle =>
      'Verfolgen Sie die Frische der Artikel in Ihrem Inventar.';

  @override
  String get searchProductLocationHint => 'Produktname oder Ort suchen...';

  @override
  String get clearExpired => 'Abgelaufene Artikel löschen';

  @override
  String get noProductsYet => 'Noch keine Produkte';

  @override
  String get noProductsFound => 'Keine Produkte gefunden';

  @override
  String get addFirstProductDesc => 'Klicken Sie auf \"Produkt hinzufügen\".';

  @override
  String get noMatchingProductsDesc =>
      'Keine Produkte entsprechen Ihren Suchkriterien.';

  @override
  String get clearFilters => 'Filter zurücksetzen';

  @override
  String get expirationDateLabel => 'Ablaufdatum';

  @override
  String get trashAndShopping => 'Entsorgen & Zur Einkaufsliste';

  @override
  String get warrantyTrackingTitle => 'Garantieverfolgung';

  @override
  String get warrantySubtitle => 'Verfolgen Sie Garantiezeiten Ihrer Geräte.';

  @override
  String get searchDeviceBrandHint => 'Gerät, Marke oder Geschäft suchen...';

  @override
  String get noWarrantyRecordsYet => 'Noch keine Garantie-Einträge';

  @override
  String get noWarrantyRecordsFound => 'Keine Garantie-Einträge gefunden';

  @override
  String get addFirstWarrantyDesc => 'Klicken Sie auf \"Garantie hinzufügen\".';

  @override
  String get noMatchingWarrantiesDesc =>
      'Keine Einträge entsprechen Ihren Suchkriterien.';

  @override
  String get documentsAndWarranties => 'Dokumente & Garantien';

  @override
  String get serviceAndEmergencyNumbers => 'Service & Notfallnummern';

  @override
  String get uploadDocument => 'Dokument hochladen';

  @override
  String get noDocumentsTitle => 'Keine Dokumente gefunden';

  @override
  String get noDocumentsDesc =>
      'Speichern Sie Dokumente sicher im digitalen Tresor.';

  @override
  String get uploadFirstDocument => 'Erstes Dokument hochladen';

  @override
  String get addNumber => 'Nummer hinzufügen';

  @override
  String get noEmergencyContactsTitle => 'Keine Nummern gespeichert';

  @override
  String get noEmergencyContactsDesc => 'Fügen Sie Notfallkontakte hinzu.';

  @override
  String get addFirstNumber => 'Erste Nummer hinzufügen';

  @override
  String get call => 'Anrufen';

  @override
  String get copy => 'Kopieren';

  @override
  String get newMaintenanceTask => 'Neue Wartungsaufgabe';

  @override
  String get maintenanceTitleLabel => 'Wartungsname';

  @override
  String get maintenanceTitleHint =>
      'z.B. Heizungswartung, Klimaanlagenreinigung';

  @override
  String get descriptionLabel => 'Beschreibung / Details';

  @override
  String get descriptionHint => 'z.B. Filter waschen, Techniker rufen.';

  @override
  String get scheduledDateLabel => 'Geplantes Wartungsdatum';

  @override
  String get saveTask => 'Aufgabe speichern';

  @override
  String get addHomeInfo => '+ Haus-Info hinzufügen';

  @override
  String get noGuideTitle => 'Keine Leitfaden-Info gefunden';

  @override
  String get noGuideDesc =>
      'Teilen Sie WLAN-Passwörter oder Ventil-Standorte mit der Familie.';

  @override
  String get deleteItem => 'Löschen';

  @override
  String get deleteConfirmDesc => 'wird dauerhaft gelöscht.';

  @override
  String get addWarranty => 'Garantie hinzufügen';

  @override
  String get addMaintenanceTask => 'Wartung hinzufügen';

  @override
  String get noMaintenanceTasksTitle => 'Keine Wartungsaufgaben';

  @override
  String get noMaintenanceTasksDesc =>
      'Fügen Sie Wartungsaufgaben hinzu, um rechtzeitig erinnert zu werden.';

  @override
  String get addFirstMaintenanceTask => 'Erste Wartungsaufgabe hinzufügen';

  @override
  String get consentByContinuing => 'Mit der Fortsetzung stimmen Sie unseren ';

  @override
  String get consentTermsAndPrivacy =>
      'Nutzungsbedingungen und Datenschutzbestimmungen';

  @override
  String get consentAcceptSuffix => ' zu.';

  @override
  String get registerConsentPrefix => 'Ich habe die ';

  @override
  String get registerConsentSuffix => ' gelesen und akzeptiere sie.';

  @override
  String get registerConsentError =>
      'Sie müssen den Bedingungen zustimmen, um fortzufahren.';

  @override
  String get addProduct => 'Produkt hinzufügen';

  @override
  String get perMonthSuffix => '/ diesen Monat';

  @override
  String get freeBudgetDescription =>
      'Der verbleibende Betrag des monatlichen Nettoeinkommens nach Abzug der Fixkosten.';

  @override
  String get viewDetails => 'Details anzeigen';

  @override
  String get everythingLooksGood => 'In Ihrem Zuhause sieht alles gut aus.';

  @override
  String get statusAll => 'Alle';

  @override
  String get statusExpiredChip => 'Abgelaufen';

  @override
  String get statusCriticalChip => 'Kritisch';

  @override
  String get statusUpcomingChip => 'Bevorstehend';

  @override
  String get statusSafeChip => 'Sicher';

  @override
  String get statusExpired => 'Abgelaufen';

  @override
  String get statusToday => 'Heute letzter Tag';

  @override
  String daysLeft(int count) {
    return 'Noch $count Tage';
  }

  @override
  String get budgetPlanDescription =>
      'Legen Sie Ihre monatlichen Ausgabenziele fest. Sie können unerwünschte Kategorien leer lassen.';

  @override
  String get categoryDiningOut => 'Auswärts essen';

  @override
  String get categoryKitchenGrocery => 'Küche & Lebensmittel';

  @override
  String get categoryHomeBills => 'Haus & Rechnungen';

  @override
  String get categoryShoppingPersonal => 'Shopping & Persönliches';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryEntertainmentSubscriptions => 'Unterhaltung & Abonnements';

  @override
  String get categoryOther => 'Andere';

  @override
  String get saveBudgets => 'Ziele speichern';

  @override
  String get limitAmountHint => 'Limit (₺)';

  @override
  String get financialStatus => 'Finanzstatus';

  @override
  String get periodYearly => 'Jährlich';

  @override
  String get periodMonthly => 'Monatlich';

  @override
  String get periodWeekly => 'Wöchentlich';

  @override
  String get periodDaily => 'Täglich';

  @override
  String get netStatus => 'Netto-Status';

  @override
  String get yearlyNetStatus => 'Jährlicher Netto-Status';

  @override
  String get monthlyNetStatus => 'Monatlicher Netto-Status';

  @override
  String get weeklyNetStatus => 'Wöchentlicher Netto-Status';

  @override
  String get dailyNetStatus => 'Täglicher Netto-Status';

  @override
  String get upcomingPendingTransactions =>
      'Anstehende ausstehende Transaktionen';

  @override
  String get recentTransactions => 'Letzte Transaktionen';

  @override
  String get futureIncome => 'Zukünftiges Einkommen';

  @override
  String get upcomingPayment => 'Anstehende Zahlung';

  @override
  String get noTransactionsPeriod => 'Keine Transaktionen in diesem Zeitraum.';

  @override
  String get budgetPlanUpdated => 'Budgetziele aktualisiert!';

  @override
  String get linkAccountTitle => 'Konto verknüpfen';

  @override
  String get guestModeDesc =>
      'Sie befinden sich im Gastmodus. Machen Sie Ihr Konto dauerhaft, ohne Daten zu verlieren.';

  @override
  String get guestModeBottomSheetDesc =>
      'Sie befinden sich im Gastmodus. Wählen Sie eine Anmeldemethode, um ein dauerhaftes Konto zu erstellen.';

  @override
  String get connectionOptions => 'Anmeldeoptionen';

  @override
  String get userRoleLabel => 'Benutzer';

  @override
  String get anonymousSession => 'Anonyme Sitzung';

  @override
  String get notMemberOfFamilyYet => 'Noch nicht mit einer Familie verbunden';

  @override
  String get notMemberOfHomeYet => 'Noch nicht mit einem Zuhause verbunden';

  @override
  String get noHomeSyncDesc =>
      'Erstellen Sie ein Zuhause oder treten Sie einem bestehenden bei, um Artikel und Einkaufslisten zu synchronisieren.';

  @override
  String get createHome => 'Neues Zuhause';

  @override
  String get enterCode => 'Code eingeben';

  @override
  String get createOrJoinHome => 'Zuhause erstellen oder beitreten';

  @override
  String get createNewHomeTitle => 'Neues Zuhause / Familie erstellen';

  @override
  String get createNewHomeDesc =>
      'Benennen Sie Ihr Zuhause. Sie können Ihr Zuhause kostenlos erstellen, indem Sie 1 kurze Werbung ansehen.';

  @override
  String get homeNameLabel => 'Name des Zuhauses / der Familie';

  @override
  String get homeNameHint => 'z.B. Familie Müller';

  @override
  String get homeNameRequired => 'Hausname ist erforderlich.';

  @override
  String get roleInHomeLabel => 'Ihre Rolle im Hause';

  @override
  String get roleHouseOwner => '👑 Hauseigentümer';

  @override
  String get roleMother => '👨‍👩‍👧 Mutter';

  @override
  String get roleFather => '👨‍👩‍👦 Vater';

  @override
  String get roleChild => '👶 Kind';

  @override
  String get roleRoommate => '🏠 Mitbewohner';

  @override
  String get roleOtherResident => '🐾 Sonstiger / Bewohner';

  @override
  String get noUpcomingExpirationsMessage =>
      'Keine Produkte mit bevorstehendem Ablaufdatum. 👍';

  @override
  String get expirationProductItem => 'Produkt mit Ablaufdatum';

  @override
  String get expirationProductSubtitle =>
      'Lebensmittel/Medikamente im Kühlschrank oder Vorratsschrank verfolgen';

  @override
  String get warrantyDocumentItem => 'Garantiedokument / Datei hinzufügen';

  @override
  String get warrantyDocumentSubtitle =>
      'Produktgarantiedokumente und Gerätedateien';

  @override
  String get enterQuickExpense => 'Schnellausgabe eingeben';

  @override
  String get amountLabel => 'Betrag';

  @override
  String get amountRequired => 'Bitte Betrag eingeben';

  @override
  String get validAmountRequired => 'Bitte gültigen Betrag eingeben';

  @override
  String get shortDescriptionLabel => 'Kurzbeschreibung';

  @override
  String get shortDescriptionHint => 'z.B. Kaffee, Lebensmittel etc.';

  @override
  String get descriptionRequired => 'Beschreibung eingeben';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get addToPaymentSchedule => 'Zum Zahlungsplan hinzufügen';

  @override
  String get editPaymentSchedule => 'Zahlungsplan bearbeiten';

  @override
  String get billExpenseOption => 'Rechnung / Ausgabe';

  @override
  String get incomeCollectionOption => 'Einnahme / Inkasso';

  @override
  String get scheduleTitleLabel => 'Titel (z.B. Stromrechnung, Miete)';

  @override
  String get titleRequired => 'Bitte Titel eingeben';

  @override
  String get dateLabel => 'Datum';

  @override
  String get bankAccountNameOptional =>
      'Zugehöriges Bank- / Kontoname (Optional)';

  @override
  String get markAsPaid => 'Als bezahlt markieren';

  @override
  String get repeatMonthly => 'Monatlich wiederholen';

  @override
  String get oneTimePaymentNotice => 'Einmalige Zahlung.';

  @override
  String get addToScheduleBtn => 'Zum Zeitplan hinzufügen';

  @override
  String get addNewDocumentTitle => 'Neues Dokument / Datei hinzufügen';

  @override
  String get editDocumentTitle => 'Dokument bearbeiten';

  @override
  String get documentTitleLabel => 'Dokumententitel';

  @override
  String get documentTitleHint => 'z.B. Grundbuchauszug, Mietvertrag';

  @override
  String get notesDescriptionLabel => 'Beschreibung / Notizen';

  @override
  String get notesDescriptionHint =>
      'z.B. Im 2. Schubfach des Akten-Schranks aufbewahrt.';

  @override
  String get addFileImage => 'Datei / Bild hinzufügen';

  @override
  String get selectPhotoDocument => 'Foto / Dokument auswählen';

  @override
  String get saveDocumentBtn => 'Dokument speichern';

  @override
  String get addNewContactTitle => 'Neuen Kontakt / Servicenummer hinzufügen';

  @override
  String get editContactTitle => 'Nummer bearbeiten';

  @override
  String get namePersonLabel => 'Name / Kontaktperson';

  @override
  String get namePersonHint => 'z.B. Klempner Hans, Hausverwaltung';

  @override
  String get titleCategoryLabel => 'Titel / Kategorie';

  @override
  String get titleCategoryHint => 'z.B. Sanitär, Elektrik, Schlüsseldienst';

  @override
  String get phoneNumberLabel => 'Telefonnummer';

  @override
  String get phoneNumberHint => 'z.B. +49 151 12345678';

  @override
  String get saveNumberBtn => 'Nummer speichern';

  @override
  String get summary => 'Zusammenfassung';

  @override
  String get creditCardExpenses => 'Kreditkartenausgaben';

  @override
  String get cashExpenses => 'Bargeldausgaben';

  @override
  String get quickExpenses => 'Schnellausgaben';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Bitte wählen Sie ein Dokument oder Foto aus.';

  @override
  String get editWarranty => 'Garantieeintrag bearbeiten';

  @override
  String get productDeviceName => 'Produkt- / Gerätename';

  @override
  String get productDeviceNameHint => 'z.B. Kühlschrank, Laptop...';

  @override
  String get brand => 'Marke';

  @override
  String get brandHint => 'z.B. Samsung, Apple...';

  @override
  String get store => 'Gekauft bei Store';

  @override
  String get storeHint => 'z.B. MediaMarkt, Amazon...';

  @override
  String get purchaseDate => 'Kaufdatum';

  @override
  String get warrantyEndDate => 'Garantieablaufdatum';

  @override
  String get hasInvoice => 'Rechnung / Dokument vorhanden';

  @override
  String get icon => 'Symbol';

  @override
  String get optionalNotes => 'Notizen (Optional)';

  @override
  String get optionalNotesHint => 'Zusätzliche Infos...';

  @override
  String get invoiceNumberOptional => 'Rechnungsnummer (Optional)';

  @override
  String get invoiceNumberHint => 'z.B. AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Rechnungsdatei ändern';

  @override
  String get uploadInvoiceFile => '📸 Rechnungsbild / PDF hochladen';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get productNameRequired => 'Produktname ist erforderlich.';

  @override
  String get brandRequired => 'Marke ist erforderlich.';

  @override
  String get storeRequired => 'Geschäftsname ist erforderlich.';

  @override
  String get selectPurchaseDateWarning => 'Bitte Kaufdatum auswählen.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Bitte Garantieablaufdatum auswählen.';

  @override
  String get selectDateHint => 'Datum auswählen';

  @override
  String get addNewHomeInfo => 'Neue Hausinfo hinzufügen';

  @override
  String get editHomeInfo => 'Hausinfo bearbeiten';

  @override
  String get categorySelection => 'Kategorieauswahl';

  @override
  String get guideTitle => 'Titel der Anleitung';

  @override
  String get guideTitleHint => 'z.B. Gasvertrag, Wasserventil, WLAN-Passwort';

  @override
  String get importantValueLabel => 'Wichtige Info / Wert (Klick zum Kopieren)';

  @override
  String get importantValueHint => 'z.B. Abo-Nr.: 123456, Passwort: xyz';

  @override
  String get detailedNotesLabel => 'Beschreibung / Detaillierte Notiz';

  @override
  String get detailedNotesHint =>
      'z.B. Zähler befindet sich im Balkonschrank rechts.';

  @override
  String get updateInfoBtn => 'Info aktualisieren';

  @override
  String get categoryWifi => '📶 WLAN & Netzwerk';

  @override
  String get categoryInstallation => '⚡ Installation & Abos';

  @override
  String get categoryPasswords => '🔑 Passwörter & Codes';

  @override
  String get categoryGeneralHome => 'ℹ️ Allgemeine Hausinfo';

  @override
  String get themeSelection => 'Themenauswahl';

  @override
  String get themeSelectionSubtitle =>
      'Erscheinungsbild wählen (System / Hell / Dunkel)';

  @override
  String get themeSystem => 'System (Standard)';

  @override
  String get themeLight => 'Helles Thema';

  @override
  String get themeDark => 'Dunkles Thema';

  @override
  String get editHomeNameTitle => 'Hausnamen bearbeiten';

  @override
  String get editHomeNameLabel => 'Hausname';

  @override
  String get editHomeNameHint => 'z. B. Familie Müller, Haus 4';

  @override
  String get homeNameUpdatedToast => 'Hausname erfolgreich aktualisiert! 🏠';

  @override
  String get customRoleOption => '✏️ Eigene Rolle...';

  @override
  String get customRoleHint => 'Rollenname eingeben...';

  @override
  String get aboutDeveloper => 'Entwickler: Samed Kalaycı';

  @override
  String get aboutCopyright => '© 2026 Ev Asistanı. Alle Rechte vorbehalten.';

  @override
  String get addShoppingItemSub =>
      'Fehlende Lebensmittel, Reinigung und Haushaltsbedarf';

  @override
  String get guestLoginSuccess => 'Gastsitzung gestartet. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Gastanmeldung fehlgeschlagen: $error';
  }

  @override
  String get noUpcomingWarranties => 'Keine anstehenden Garantieabläufe. 👍';

  @override
  String get noUpcomingPayments => 'Keine anstehenden Zahlungen. 👍';

  @override
  String get editProduct => 'Produkt bearbeiten';

  @override
  String get locationLabel => 'Standort';

  @override
  String get locationHint => 'Z.B.: Kühlschrank, Speisekammer...';

  @override
  String get locationRequired => 'Standort ist erforderlich.';

  @override
  String get additionalNotesHint => 'Zusätzliche Notizen hinzufügen...';

  @override
  String get selectExpirationDateWarning => 'Bitte Ablaufdatum auswählen.';

  @override
  String get productNameExampleHint => 'Z.B.: Milch, Eier...';

  @override
  String get selectDate => 'Datum auswählen';

  @override
  String get signInBtn => 'Anmelden';

  @override
  String get signInFailed => 'Anmeldung fehlgeschlagen.';

  @override
  String get signUpBtn => 'Registrieren';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get welcomeToApp => 'Willkommen bei Home Assistant';

  @override
  String get smartHomeTagline => 'Verwalten Sie Ihr Zuhause intelligent';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get signInWithApple => 'Mit Apple anmelden';

  @override
  String get tryAsGuest => 'Als Gast testen (Ohne Konto)';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get forgotPasswordDesc =>
      'Geben Sie Ihre E-Mail-Adresse ein. Wir senden Ihnen einen Link zum Zurücksetzen.';

  @override
  String get emailAddress => 'E-Mail-Adresse';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get confirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get confirmPasswordHint => 'Bestätigen Sie Ihr Passwort';

  @override
  String get fullNameLabel => 'Vor- und Nachname';

  @override
  String get fullNameRequired => 'Vollständiger Name ist erforderlich.';

  @override
  String get passwordRequired => 'Passwort ist erforderlich.';

  @override
  String get confirmPasswordRequired => 'Passwortbestätigung ist erforderlich.';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein.';

  @override
  String get emailRequired => 'E-Mail-Adresse ist erforderlich.';

  @override
  String get enterValidEmail =>
      'Bitte geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get passwordMinLength =>
      'Passwort muss mindestens 6 Zeichen lang sein.';

  @override
  String get dontHaveAccount => 'Noch kein Konto?';

  @override
  String get alreadyHaveAccount => 'Bereits ein Konto?';

  @override
  String get orDivider => 'oder';

  @override
  String get send => 'Senden';

  @override
  String get passwordResetSent =>
      'Link zum Zurücksetzen des Passworts gesendet! 📧';

  @override
  String get googleLoginSuccess => 'Mit Google angemeldet. 👋';

  @override
  String get appleLoginSuccess => 'Mit Apple angemeldet. 👋';

  @override
  String get verificationEmailSent =>
      'Bestätigungslink gesendet. Bitte E-Mail bestätigen und anmelden.';

  @override
  String get emailAlreadyInUse =>
      'Diese E-Mail-Adresse wird bereits verwendet.';

  @override
  String get weakPassword =>
      'Passwort ist zu schwach. Verwenden Sie mindestens 6 Zeichen.';

  @override
  String get linkWithGoogle => 'Mit Google verknüpfen';

  @override
  String get linkWithApple => 'Mit Apple verknüpfen';

  @override
  String get linkWithEmail => 'Mit E-Mail verknüpfen';

  @override
  String get connecting => 'Verbinden...';

  @override
  String get emailHint => 'beispiel@gmail.com';

  @override
  String get guestUser => 'Gast';

  @override
  String get deleteAccountConfirmDesc =>
      'Möchten Sie Ihr Konto und alle persönlichen Daten wirklich löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAccountConfirmBtn => 'Ja, löschen';

  @override
  String get deleteAccountReauthNotice =>
      'Aus Sicherheitsgründen melden Sie sich bitte ab und wieder an, um Ihr Konto zu löschen.';

  @override
  String get adFreeActiveTitle => 'Werbefreie Version aktiv ✨';

  @override
  String get adFreeActiveDesc =>
      'Zwischenwerbung ist für Ihre gesamte Familie deaktiviert. Viel Spaß!';

  @override
  String get activeBadge => 'AKTIV';

  @override
  String get buyAdFreeTitle => 'Werbefreie Version kaufen';

  @override
  String get buyAdFreeDesc =>
      'Alle Funktionen sind kostenlos. Entfernen Sie mit einem optionalen Abo Zwischenwerbung für die ganze Familie.';

  @override
  String get monthlyYearlyFlexiblePlans =>
      'Monatliche & Jährliche Flexible Pläne';

  @override
  String get inspectAndBuyPlans => 'Pläne ansehen & wählen';

  @override
  String get adFreeTitle => 'Werbefreie Version';

  @override
  String get adFreeHeaderSubtitle =>
      'Alle Funktionen sind kostenlos. Das Abo ist optional und entfernt Zwischenwerbung für Ihre ganze Familie.';

  @override
  String get zeroAdsTitle => 'Werbefreie Nutzung';

  @override
  String get zeroAdsSubtitle =>
      'Verwalten Sie Ihr Zuhause ohne Zwischenwerbung.';

  @override
  String get allFamilyIncludedTitle => 'Ein Abo für die ganze Familie';

  @override
  String get allFamilyIncludedSubtitle =>
      'Alle Familienmitglieder nutzen die App werbefrei.';

  @override
  String get fasterPageTransitionsTitle => 'Schnellere Seitenübergänge';

  @override
  String get fasterPageTransitionsSubtitle =>
      'Die App läuft leichter und schneller ohne Werbelasten.';

  @override
  String get annualPlanRecommended => 'Jahresplan (Empfohlen)';

  @override
  String get save30Percent => '30% SPAREN';

  @override
  String get annualPlanSubprice => 'Bestes Angebot bei jährlicher Zahlung';

  @override
  String get monthlyPlanTitle => 'Monatsplan';

  @override
  String get flexibleBadge => 'FLEXIBEL';

  @override
  String get cancelAnytimeSubprice => 'Jederzeit einfach kündbar';

  @override
  String get switchToAnnualPlan => 'Zum jährlichen werbefreien Plan wechseln';

  @override
  String get switchToMonthlyPlan => 'Zum monatlichen werbefreien Plan wechseln';

  @override
  String get cancelNoticeIos =>
      'Sie können jederzeit in Ihren App Store / Apple ID Einstellungen kündigen.';

  @override
  String get cancelNoticeAndroid =>
      'Sie können jederzeit in Ihren Google Play Store Einstellungen kündigen.';

  @override
  String get termsOfUseEula => 'Nutzungsbedingungen (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Werbefreies Abonnement für Ihre ganze Familie aktiviert!';

  @override
  String get purchasesRestoredToast =>
      '🎉 Käufe erfolgreich wiederhergestellt!';

  @override
  String get signOutAnonymousTitle => 'Vom Gastkonto abmelden';

  @override
  String get signOutAnonymousDesc =>
      'Alle Ihre Daten und der Familienzugriff gehen verloren. Möchten Sie sich wirklich abmelden, ohne Ihr Konto zu verknüpfen?';

  @override
  String get signOutConfirmDesc =>
      'Möchten Sie sich wirklich von Ihrem Konto abmelden?';

  @override
  String get linkAccountBtn => 'Konto verknüpfen';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingStart => 'Loslegen';

  @override
  String get onboardingTitle1 => 'Ihr digitaler Haushaltsassistent';

  @override
  String get onboardingDesc1 =>
      'Verwalten Sie Ihre Haushaltsorganisation, tägliche Bedürfnisse und Familienmitglieder unter einem sicheren Dach.';

  @override
  String get onboardingTitle2 => 'Garantien & Dokumente sicher';

  @override
  String get onboardingDesc2 =>
      'Speichern Sie Garantien, Quittungen und wichtige Dokumente in Ihrem Tresor; verpassen Sie nie ein Ablaufdatum.';

  @override
  String get onboardingTitle3 => 'Budget schonen, Verschwendung stoppen';

  @override
  String get onboardingDesc3 =>
      'Verfolgen Sie Einnahmen und Ausgaben in Echtzeit und behalten Sie Verfallsdaten stets im Blick.';

  @override
  String get onboardingTitle4 => 'Geteilte Einkaufs- & Bedarfsliste';

  @override
  String get onboardingDesc4 =>
      'Sammeln Sie alle Haushaltsbedarfe in einer gemeinsamen Liste mit Ihrer Familie; vergessen Sie nichts mehr und bleiben Sie synchronisiert.';

  @override
  String get manage => 'Verwalten';

  @override
  String get onboardingChip1A => 'Familienverwaltung';

  @override
  String get onboardingChip1B => 'Live-Synchronisation';

  @override
  String get onboardingChip2A => 'Digitaler Tresor';

  @override
  String get onboardingChip2B => 'Garantie-Hinweise';

  @override
  String get onboardingChip3A => 'Einnahmen / Ausgaben';

  @override
  String get onboardingChip3B => 'Ablauf & Kein Abfall';

  @override
  String get onboardingChip4A => 'Gemeinsame Liste';

  @override
  String get onboardingChip4B => 'Sofort Synchronisiert';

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
