// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Assistant Maison';

  @override
  String get languageSelection => 'Choix de la Langue';

  @override
  String get languageSelectionSubtitle => 'Changer la langue de l\'application';

  @override
  String get currencySelection => 'Devise';

  @override
  String get currencySelectionSubtitle =>
      'Sélectionner la devise pour les écrans de budget et de finances';

  @override
  String get preferencesAndSettings => 'Préférences et Paramètres';

  @override
  String get notificationSettings => 'Paramètres de Notification';

  @override
  String get notificationSettingsSubtitle => 'Gérer les notifications système';

  @override
  String get about => 'À propos';

  @override
  String get aboutSubtitle => 'Assistant Maison v1.1.0 (Firebase Activé)';

  @override
  String get developerLabel => 'Développeur : Samed Kalaycı';

  @override
  String get aboutDescription =>
      'Description : Organisation intelligente du foyer.';

  @override
  String get allRightsReserved =>
      '© 2026 Assistant Maison. Tous droits réservés.';

  @override
  String get privacyPolicy => 'Politique de Confidentialité & Conditions';

  @override
  String get privacyPolicySubtitle => 'Consulter les informations légales';

  @override
  String get signOut => 'Se Déconnecter';

  @override
  String get signOutSubtitle => 'Se déconnecter en toute sécurité';

  @override
  String get deleteAccount => 'Supprimer le Compte';

  @override
  String get deleteAccountSubtitle =>
      'Supprimer définitivement le compte et les données';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get selectLanguage => 'Sélectionner la Langue';

  @override
  String get turkish => 'Turc';

  @override
  String get english => 'Anglais';

  @override
  String get german => 'Allemand';

  @override
  String get spanish => 'Espagnol';

  @override
  String get french => 'Français';

  @override
  String get azerbaijani => 'Azerbaïdjanais';

  @override
  String get greek => 'Grec';

  @override
  String get portuguese => 'Portugais';

  @override
  String get navHome => 'Accueil';

  @override
  String get navInventory => 'Inventaire';

  @override
  String get navShopping => 'Achats';

  @override
  String get navFinance => 'Finances';

  @override
  String get navProfile => 'Profil';

  @override
  String get shoppingListTitle => 'Liste de Courses';

  @override
  String get toBuyTab => 'À Acheter';

  @override
  String get purchasedTab => 'Achetés';

  @override
  String get clearCompleted => 'Effacer';

  @override
  String get newProductHint => 'Ajouter un article...';

  @override
  String itemsCount(int count) {
    return '$count Articles';
  }

  @override
  String get addShoppingItemTitle => 'Ajouter un Article à la Liste';

  @override
  String get productNameLabel => 'Nom de l\'Article';

  @override
  String get productNameHint => 'Ex : Lait, Pain, Œufs...';

  @override
  String get addToListBtn => 'Ajouter à la Liste';

  @override
  String itemAddedToast(String name) {
    return '\"$name\" ajouté à la liste ! 🛒';
  }

  @override
  String get emptyShoppingList => 'Votre liste de courses est vide.';

  @override
  String get financeOverviewTab => 'Aperçu';

  @override
  String get householdWalletTab => 'Portefeuille du Foyer';

  @override
  String get accountsTab => 'Comptes';

  @override
  String get viewSummary => 'Voir le Résumé';

  @override
  String get incomeExpenseBalance => 'Balance Revenus/Dépenses';

  @override
  String get totalIncome => 'Revenus Totaux';

  @override
  String get totalExpense => 'Dépenses Totales';

  @override
  String get personalExpenses => 'Dépenses Personnelles';

  @override
  String get noAccountYet => 'Aucun compte ajouté pour l\'instant.';

  @override
  String get paymentSchedule => 'Calendrier de Paiement';

  @override
  String get realizedPayments => 'Effectués';

  @override
  String get accountScheduleHeader => 'Compte / Calendrier';

  @override
  String get monthlyFreeBudget => 'Budget Libre Restant';

  @override
  String get quickAddExpense => 'Ajout Rapide de Dépense';

  @override
  String greetingUser(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get quickAdd => 'Ajout Rapide';

  @override
  String get expiringSoonTitle => 'Expirations Proches';

  @override
  String get warrantiesExpiringTitle => 'Garanties Proches de l\'Expiration';

  @override
  String get shoppingSummaryTitle => 'Résumé des Courses';

  @override
  String get viewAll => 'Tout Voir';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Articles Urgents';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Garanties Urgentes';
  }

  @override
  String get inventoryTitle => 'Inventaire du Foyer';

  @override
  String get expirationTab => 'Expiration';

  @override
  String get warrantyTab => 'Garanties';

  @override
  String get vaultTab => 'Coffre-Fort';

  @override
  String get addExpirationItem => 'Ajouter un Article';

  @override
  String get addWarrantyItem => 'Ajouter une Garantie';

  @override
  String get periodicMaintenance => 'Calendrier d\'Entretien';

  @override
  String get homeGuideWifi => 'Guide Maison & Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Les documents essentiels et numéros d\'urgence sont chiffrés et sécurisés.';

  @override
  String get myHomeAndFamily => 'Ma Maison & Gestion Familiale';

  @override
  String get inviteCode => 'Code d\'Invitation';

  @override
  String get familyMembers => 'Membres de la Famille';

  @override
  String get proMember => 'Membre PRO';

  @override
  String get proHouseOwner => 'Propriétaire PRO';

  @override
  String get houseOwner => 'Propriétaire de la Maison';

  @override
  String get legalSection => 'Mentions Légales';

  @override
  String get legalAndInfo => 'Légal & Info';

  @override
  String get accountActions => 'Actions du Compte';

  @override
  String get removeAdsTitle => 'Supprimer les Publicités';

  @override
  String memberCount(int count) {
    return '$count Membre';
  }

  @override
  String get removeAdsSubtitle =>
      'Supprimez les publicités interstitielles pour toute votre famille.';

  @override
  String get removeAdsActive => 'Version Sans Publicité Active ✅';

  @override
  String get specialPriceOffer => 'Offre Spéciale ! Pour le prix d\'un café.';

  @override
  String get buyNow => 'Acheter Maintenant';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get introPopupTitle => 'Utilisez l\'App Sans Pub !';

  @override
  String get introPopupDesc =>
      'Supprimez définitivement toutes les publicités pour un petit prix unique.';

  @override
  String get skipForNow => 'Passer pour l\'instant';

  @override
  String get shoppingListSubtitle =>
      'Suivez facilement les articles à acheter et achetés.';

  @override
  String get clearCompletedConfirmTitle => 'Effacer les achetés';

  @override
  String get clearCompletedConfirmDesc =>
      'Tous les articles achetés seront retirés de la liste. Continuer?';

  @override
  String get emptyShoppingListDesc =>
      'Vous pouvez ajouter des produits dont vous avez besoin comme le pain, le lait ou les fruits ci-dessus.';

  @override
  String get allPurchasedMessage => 'Tous les articles sont achetés ! 🎉';

  @override
  String get delete => 'Supprimer';

  @override
  String get accountTypeCash => 'Espèces';

  @override
  String get accountTypeBank => 'Banque';

  @override
  String get accountTypeCreditCard => 'Carte de Crédit';

  @override
  String get accountTypeDebtCredit => 'Compte (Dette/Crédit)';

  @override
  String statementCutoff(String day) {
    return 'Date de relevé : $day';
  }

  @override
  String get planBudget => 'Planifier le Budget';

  @override
  String get categoryBudgets => 'Budgets par Catégorie';

  @override
  String get noBudgetsSet => 'Vous n\'avez pas encore défini de budget.';

  @override
  String get limitExceeded => 'Limite dépassée !';

  @override
  String get noExpensesPeriod => 'Aucune dépense pour cette période.';

  @override
  String get expenseHistory => 'Historique des Dépenses';

  @override
  String get noRecordsFound => 'Aucun enregistrement trouvé.';

  @override
  String get financeManagementPro => 'Gestion Financière PRO';

  @override
  String get financeProDesc =>
      'Passez à PRO pour contrôler les revenus, dépenses et comptes bancaires.';

  @override
  String get expirationTitle => 'Dates de Péremption';

  @override
  String get freshnessSubtitle =>
      'Suivez la fraîcheur des articles de votre inventaire.';

  @override
  String get searchProductLocationHint =>
      'Rechercher un produit ou un emplacement...';

  @override
  String get clearExpired => 'Effacer les Articles Périmés';

  @override
  String get noProductsYet => 'Pas encore de produits';

  @override
  String get noProductsFound => 'Aucun produit trouvé';

  @override
  String get addFirstProductDesc => 'Appuyez sur \"Ajouter un produit\".';

  @override
  String get noMatchingProductsDesc =>
      'Aucun produit ne correspond à votre recherche.';

  @override
  String get clearFilters => 'Effacer les Filtres';

  @override
  String get expirationDateLabel => 'Date de Péremption';

  @override
  String get trashAndShopping => 'Jeter & Ajouter aux Achats';

  @override
  String get warrantyTrackingTitle => 'Suivi des Garanties';

  @override
  String get warrantySubtitle =>
      'Suivez les périodes de garantie de vos appareils.';

  @override
  String get searchDeviceBrandHint =>
      'Rechercher appareil, marque ou magasin...';

  @override
  String get noWarrantyRecordsYet => 'Pas encore de garanties';

  @override
  String get noWarrantyRecordsFound => 'Aucune garantie trouvée';

  @override
  String get addFirstWarrantyDesc => 'Appuyez sur \"Ajouter une garantie\".';

  @override
  String get noMatchingWarrantiesDesc => 'Aucun enregistrement ne correspond.';

  @override
  String get documentsAndWarranties => 'Documents & Garanties';

  @override
  String get serviceAndEmergencyNumbers => 'Services & Numéros d\'Urgence';

  @override
  String get uploadDocument => 'Téléverser un Document';

  @override
  String get noDocumentsTitle => 'Aucun document trouvé';

  @override
  String get noDocumentsDesc =>
      'Conservez vos actes et polices en toute sécurité.';

  @override
  String get uploadFirstDocument => 'Téléverser le Premier Document';

  @override
  String get addNumber => 'Ajouter un Numéro';

  @override
  String get noEmergencyContactsTitle => 'Aucun numéro enregistré';

  @override
  String get noEmergencyContactsDesc =>
      'Ajoutez des contacts d\'urgence pour appeler en un clic.';

  @override
  String get addFirstNumber => 'Ajouter le Premier Numéro';

  @override
  String get call => 'Appeler';

  @override
  String get copy => 'Copier';

  @override
  String get newMaintenanceTask => 'Nouvelle Tâche d\'Entretien';

  @override
  String get maintenanceTitleLabel => 'Nom de l\'Entretien';

  @override
  String get maintenanceTitleHint => 'Ex : Entretien chaudière';

  @override
  String get descriptionLabel => 'Description / Détails';

  @override
  String get descriptionHint =>
      'Ex : Laver les filtres, appeler le technicien.';

  @override
  String get scheduledDateLabel => 'Date d\'Entretien Prévue';

  @override
  String get saveTask => 'Enregistrer la Tâche';

  @override
  String get addHomeInfo => '+ Ajouter Info Maison';

  @override
  String get noGuideTitle => 'Aucune Info de Guide';

  @override
  String get noGuideDesc => 'Partagez les mots de passe Wi-Fi et infos maison.';

  @override
  String get deleteItem => 'Supprimer';

  @override
  String get deleteConfirmDesc => 'sera supprimé définitivement.';

  @override
  String get addWarranty => 'Ajouter une Garantie';

  @override
  String get addMaintenanceTask => 'Ajouter un Entretien';

  @override
  String get noMaintenanceTasksTitle => 'Aucune Tâche d\'Entretien';

  @override
  String get noMaintenanceTasksDesc =>
      'Ajoutez des entretiens pour recevoir des rappels à temps.';

  @override
  String get addFirstMaintenanceTask =>
      'Ajouter la Première Tâche d\'Entretien';

  @override
  String get consentByContinuing => 'En continuant, vous acceptez nos ';

  @override
  String get consentTermsAndPrivacy =>
      'Conditions d\'utilisation et Politique de confidentialité';

  @override
  String get consentAcceptSuffix => '.';

  @override
  String get registerConsentPrefix => 'J\'ai lu et j\'accepte les ';

  @override
  String get registerConsentSuffix => '.';

  @override
  String get registerConsentError =>
      'Vous devez accepter les conditions pour continuer.';

  @override
  String get addProduct => 'Ajouter un Produit';

  @override
  String get perMonthSuffix => '/ ce mois-ci';

  @override
  String get freeBudgetDescription =>
      'Le montant restant du revenu net mensuel après déduction des dépenses fixes.';

  @override
  String get viewDetails => 'Voir les détails';

  @override
  String get everythingLooksGood => 'Tout semble aller bien chez vous.';

  @override
  String get statusAll => 'Tout';

  @override
  String get statusExpiredChip => 'Expirés';

  @override
  String get statusCriticalChip => 'Critiques';

  @override
  String get statusUpcomingChip => 'À venir';

  @override
  String get statusSafeChip => 'Sûrs';

  @override
  String get statusExpired => 'Expiré';

  @override
  String get statusToday => 'Dernier jour aujourd\'hui';

  @override
  String daysLeft(int count) {
    return '$count Jours restants';
  }

  @override
  String get budgetPlanDescription =>
      'Définissez vos objectifs de dépenses mensuelles. Vous pouvez laisser vides les catégories indésirables.';

  @override
  String get categoryDiningOut => 'Dîner dehors';

  @override
  String get categoryKitchenGrocery => 'Cuisine & Épicerie';

  @override
  String get categoryHomeBills => 'Maison & Factures';

  @override
  String get categoryShoppingPersonal => 'Shopping & Personnel';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryEntertainmentSubscriptions =>
      'Divertissement & Abonnements';

  @override
  String get categoryOther => 'Autre';

  @override
  String get saveBudgets => 'Enregistrer les objectifs';

  @override
  String get limitAmountHint => 'Limite (₺)';

  @override
  String get financialStatus => 'État financier';

  @override
  String get periodYearly => 'Annuel';

  @override
  String get periodMonthly => 'Mensuel';

  @override
  String get periodWeekly => 'Hebdomadaire';

  @override
  String get periodDaily => 'Quotidien';

  @override
  String get netStatus => 'Statut net';

  @override
  String get yearlyNetStatus => 'Statut net annuel';

  @override
  String get monthlyNetStatus => 'Statut net mensuel';

  @override
  String get weeklyNetStatus => 'Statut net hebdomadaire';

  @override
  String get dailyNetStatus => 'Statut net quotidien';

  @override
  String get upcomingPendingTransactions => 'Transactions en attente à venir';

  @override
  String get recentTransactions => 'Transactions récentes';

  @override
  String get futureIncome => 'Revenu futur';

  @override
  String get upcomingPayment => 'Paiement à venir';

  @override
  String get noTransactionsPeriod =>
      'Aucune transaction au cours de cette période.';

  @override
  String get budgetPlanUpdated => 'Objectifs budgétaires mis à jour !';

  @override
  String get linkAccountTitle => 'Lier Votre Compte';

  @override
  String get guestModeDesc =>
      'Vous êtes en mode invité. Rendez votre compte permanent sans perdre vos données.';

  @override
  String get guestModeBottomSheetDesc =>
      'Vous êtes en mode invité. Sélectionnez une méthode de connexion pour créer un compte permanent et ne pas perdre vos données.';

  @override
  String get connectionOptions => 'Options de Connexion';

  @override
  String get userRoleLabel => 'Utilisateur';

  @override
  String get anonymousSession => 'Session Anonyme';

  @override
  String get notMemberOfFamilyYet => 'Pas encore connecté à une famille';

  @override
  String get notMemberOfHomeYet => 'Pas encore connecté à un foyer';

  @override
  String get noHomeSyncDesc =>
      'Créez un foyer ou rejoignez-en un existant avec un code d\'invitation pour synchroniser vos articles et vos listes de courses.';

  @override
  String get createHome => 'Créer un Foyer';

  @override
  String get enterCode => 'Saisir le Code';

  @override
  String get createOrJoinHome => 'Créer ou Rejoindre un Foyer';

  @override
  String get createNewHomeTitle => 'Créer un Nouveau Foyer / Famille';

  @override
  String get createNewHomeDesc =>
      'Nommez votre foyer. Vous pouvez le créer gratuitement en regardant 1 courte publicité.';

  @override
  String get homeNameLabel => 'Nom du Foyer / Famille';

  @override
  String get homeNameHint => 'ex: Famille Dupont';

  @override
  String get homeNameRequired => 'Le nom du foyer est obligatoire.';

  @override
  String get roleInHomeLabel => 'Votre Rôle dans le Foyer';

  @override
  String get roleHouseOwner => '👑 Chef de Famille';

  @override
  String get roleMother => '👨‍👩‍👧 Mère';

  @override
  String get roleFather => '👨‍👩‍👦 Père';

  @override
  String get roleChild => '👶 Enfant';

  @override
  String get roleRoommate => '🏠 Colocataire';

  @override
  String get roleOtherResident => '🐾 Autre / Résident';

  @override
  String get noUpcomingExpirationsMessage =>
      'Aucun produit avec date de péremption proche. 👍';

  @override
  String get expirationProductItem => 'Produit avec Date de Péremption';

  @override
  String get expirationProductSubtitle =>
      'Suivre aliments/médicaments dans le frigo ou le garde-manger';

  @override
  String get warrantyDocumentItem => 'Ajouter Document / Fichier de Garantie';

  @override
  String get warrantyDocumentSubtitle =>
      'Documents de garantie d\'un produit et fichiers d\'électroménager';

  @override
  String get enterQuickExpense => 'Ajout Rapide de Dépense';

  @override
  String get amountLabel => 'Montant';

  @override
  String get amountRequired => 'Veuillez saisir un montant';

  @override
  String get validAmountRequired => 'Veuillez saisir un montant valide';

  @override
  String get shortDescriptionLabel => 'Courte Description';

  @override
  String get shortDescriptionHint => 'ex: Café, Courses, etc.';

  @override
  String get descriptionRequired => 'Saisissez une description';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get addToPaymentSchedule => 'Ajouter au Calendrier de Paiement';

  @override
  String get editPaymentSchedule => 'Modifier le Calendrier de Paiement';

  @override
  String get billExpenseOption => 'Facture / Dépense';

  @override
  String get incomeCollectionOption => 'Revenu / Recouvrement';

  @override
  String get scheduleTitleLabel => 'Titre (ex: Facture d\'Électricité, Loyer)';

  @override
  String get titleRequired => 'Veuillez saisir un titre';

  @override
  String get dateLabel => 'Date';

  @override
  String get bankAccountNameOptional =>
      'Banque Associée / Nom du Compte (Optionnel)';

  @override
  String get markAsPaid => 'Marquer comme Payé';

  @override
  String get repeatMonthly => 'Répéter Mensuellement';

  @override
  String get oneTimePaymentNotice => 'Paiement unique.';

  @override
  String get addToScheduleBtn => 'Ajouter au Calendrier';

  @override
  String get addNewDocumentTitle => 'Ajouter un Nouveau Document / Fichier';

  @override
  String get editDocumentTitle => 'Modifier le Document';

  @override
  String get documentTitleLabel => 'Titre du Document';

  @override
  String get documentTitleHint => 'ex: Acte de Propriété, Contrat de Location';

  @override
  String get notesDescriptionLabel => 'Description / Notes';

  @override
  String get notesDescriptionHint =>
      'ex: Rangé dans le 2ème tiroir du classeur.';

  @override
  String get addFileImage => 'Ajouter un Fichier / Image';

  @override
  String get selectPhotoDocument => 'Sélectionner Photo / Document';

  @override
  String get saveDocumentBtn => 'Enregistrer le Document';

  @override
  String get addNewContactTitle => 'Ajouter un Nouveau Contact / Numéro Utile';

  @override
  String get editContactTitle => 'Modifier le Numéro';

  @override
  String get namePersonLabel => 'Nom / Personne de Contact';

  @override
  String get namePersonHint => 'ex: Plombier Jean, Syndic d\'Immeuble';

  @override
  String get titleCategoryLabel => 'Titre / Catégorie';

  @override
  String get titleCategoryHint => 'ex: Plomberie, Électricité, Serrurier';

  @override
  String get phoneNumberLabel => 'Numéro de Téléphone';

  @override
  String get phoneNumberHint => 'ex: +33 6 12 34 56 78';

  @override
  String get saveNumberBtn => 'Enregistrer le Numéro';

  @override
  String get summary => 'Résumé';

  @override
  String get creditCardExpenses => 'Dépenses par Carte de Crédit';

  @override
  String get cashExpenses => 'Dépenses en Espèces';

  @override
  String get quickExpenses => 'Dépenses Rapides';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Veuillez sélectionner un document ou une photo.';

  @override
  String get editWarranty => 'Modifier l\'Enregistrement de Garantie';

  @override
  String get productDeviceName => 'Nom du Produit / Appareil';

  @override
  String get productDeviceNameHint => 'ex: Réfrigérateur, Ordinateur...';

  @override
  String get brand => 'Marque';

  @override
  String get brandHint => 'ex: Samsung, Apple...';

  @override
  String get store => 'Magasin d\'Achat';

  @override
  String get storeHint => 'ex: Fnac, Amazon...';

  @override
  String get purchaseDate => 'Date d\'Achat';

  @override
  String get warrantyEndDate => 'Date de Fin de Garantie';

  @override
  String get hasInvoice => 'Facture / Document Disponible';

  @override
  String get icon => 'Icône';

  @override
  String get optionalNotes => 'Remarques (Optionnel)';

  @override
  String get optionalNotesHint => 'Informations supplémentaires...';

  @override
  String get invoiceNumberOptional => 'Numéro de Facture (Optionnel)';

  @override
  String get invoiceNumberHint => 'ex: AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Changer le Fichier de Facture';

  @override
  String get uploadInvoiceFile => '📸 Télécharger l\'Image de Facture / PDF';

  @override
  String get saveChanges => 'Enregistrer les Modifications';

  @override
  String get productNameRequired => 'Le nom du produit est requis.';

  @override
  String get brandRequired => 'La marque est requise.';

  @override
  String get storeRequired => 'Le nom du magasin est requis.';

  @override
  String get selectPurchaseDateWarning =>
      'Veuillez sélectionner la date d\'achat.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Veuillez sélectionner la date de fin de garantie.';

  @override
  String get selectDateHint => 'Sélectionner la Date';

  @override
  String get addNewHomeInfo =>
      'Ajouter de Nouvelles Informations sur le Logement';

  @override
  String get editHomeInfo => 'Modifier les Informations sur le Logement';

  @override
  String get categorySelection => 'Sélection de Catégorie';

  @override
  String get guideTitle => 'Titre du Guide';

  @override
  String get guideTitleHint =>
      'ex: Abonnement Gaz, Vanne d\'Eau, Mot de Passe Wi-Fi';

  @override
  String get importantValueLabel =>
      'Information Importante / Valeur (Cliquer pour Copier)';

  @override
  String get importantValueHint => 'ex: N° Ababonné: 123456, Mot de passe: xyz';

  @override
  String get detailedNotesLabel => 'Description / Note Détaillée';

  @override
  String get detailedNotesHint =>
      'ex: Le compteur est dans le placard du balcon à droite.';

  @override
  String get updateInfoBtn => 'Mettre à Jour les Informations';

  @override
  String get categoryWifi => '📶 Wi-Fi & Réseau';

  @override
  String get categoryInstallation => '⚡ Installation & Services';

  @override
  String get categoryPasswords => '🔑 Mots de Passe & Codes';

  @override
  String get categoryGeneralHome => 'ℹ️ Infos Générales du Logement';

  @override
  String get themeSelection => 'Sélection du Thème';

  @override
  String get themeSelectionSubtitle =>
      'Choisissez l\'apparence de l\'application (Système / Clair / Sombre)';

  @override
  String get themeSystem => 'Système (Par défaut)';

  @override
  String get themeLight => 'Thème Clair';

  @override
  String get themeDark => 'Thème Sombre';

  @override
  String get editHomeNameTitle => 'Modifier le Nom du Foyer';

  @override
  String get editHomeNameLabel => 'Nom du Foyer';

  @override
  String get editHomeNameHint => 'ex: Maison Dupont';

  @override
  String get homeNameUpdatedToast => 'Nom du foyer mis à jour avec succès ! 🏠';

  @override
  String get customRoleOption => '✏️ Rôle Personnalisé...';

  @override
  String get customRoleHint => 'Saisissez le rôle...';

  @override
  String get aboutDeveloper => 'Développeur : Samed Kalaycı';

  @override
  String get aboutCopyright => '© 2026 Ev Asistanı. Tous droits réservés.';

  @override
  String get addShoppingItemSub =>
      'Épicerie, nettoyage et besoins ménagers manquants';

  @override
  String get guestLoginSuccess => 'Session invité démarrée. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Connexion en tant qu\'invité échouée : $error';
  }

  @override
  String get noUpcomingWarranties =>
      'Pas d\'expiration de garantie à venir. 👍';

  @override
  String get noUpcomingPayments => 'Pas de paiements à venir. 👍';

  @override
  String get editProduct => 'Modifier le produit';

  @override
  String get locationLabel => 'Emplacement';

  @override
  String get locationHint => 'Ex: Réfrigérateur, Garde-manger...';

  @override
  String get locationRequired => 'L\'emplacement est requis.';

  @override
  String get additionalNotesHint => 'Ajouter des notes supplémentaires...';

  @override
  String get selectExpirationDateWarning =>
      'Veuillez sélectionner la date d\'expiration.';

  @override
  String get productNameExampleHint => 'Ex: Lait, Œufs...';

  @override
  String get selectDate => 'Sélectionner une date';

  @override
  String get signInBtn => 'Se connecter';

  @override
  String get signInFailed => 'Échec de la connexion.';

  @override
  String get signUpBtn => 'S\'inscrire';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get welcomeToApp => 'Bienvenue sur Assistant Maison';

  @override
  String get smartHomeTagline =>
      'Gérez tout dans votre maison de manière intelligente';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get signInWithApple => 'Se connecter avec Apple';

  @override
  String get tryAsGuest => 'Essayer en tant qu\'invité (Sans compte)';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordDesc =>
      'Entrez votre adresse e-mail. Nous vous enverrons un lien de réinitialisation.';

  @override
  String get emailAddress => 'Adresse e-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get confirmPasswordHint => 'Confirmez votre mot de passe';

  @override
  String get fullNameLabel => 'Nom et prénom';

  @override
  String get fullNameRequired => 'Le nom complet est requis.';

  @override
  String get passwordRequired => 'Le mot de passe est requis.';

  @override
  String get confirmPasswordRequired =>
      'La confirmation du mot de passe est requise.';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get emailRequired => 'L\'adresse e-mail est requise.';

  @override
  String get enterValidEmail => 'Veuillez saisir une adresse e-mail valide.';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get dontHaveAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get orDivider => 'ou';

  @override
  String get send => 'Envoyer';

  @override
  String get passwordResetSent =>
      'Lien de réinitialisation envoyé à votre e-mail ! 📧';

  @override
  String get googleLoginSuccess => 'Connecté avec Google. 👋';

  @override
  String get appleLoginSuccess => 'Connecté avec Apple. 👋';

  @override
  String get verificationEmailSent =>
      'Lien de vérification envoyé. Veuillez vérifier votre e-mail.';

  @override
  String get emailAlreadyInUse => 'Cette adresse e-mail est déjà utilisée.';

  @override
  String get weakPassword =>
      'Mot de passe trop faible. Utilisez au moins 6 caractères.';

  @override
  String get linkWithGoogle => 'Lier avec Google';

  @override
  String get linkWithApple => 'Lier avec Apple';

  @override
  String get linkWithEmail => 'Lier avec e-mail';

  @override
  String get connecting => 'Connexion...';

  @override
  String get emailHint => 'exemple@gmail.com';

  @override
  String get guestUser => 'Invité';

  @override
  String get deleteAccountConfirmDesc =>
      'Êtes-vous sûr de vouloir supprimer votre compte et toutes vos données personnelles ? Cette action est irréversible.';

  @override
  String get deleteAccountConfirmBtn => 'Oui, supprimer';

  @override
  String get deleteAccountReauthNotice =>
      'Pour des raisons de sécurité, veuillez vous déconnecter puis vous reconnecter pour supprimer votre compte.';

  @override
  String get adFreeActiveTitle => 'Version sans pub active ✨';

  @override
  String get adFreeActiveDesc =>
      'Les publicités interstitielles sont supprimées pour toute votre famille. Profitez-en !';

  @override
  String get activeBadge => 'ACTIF';

  @override
  String get buyAdFreeTitle => 'Obtenir la version sans pub';

  @override
  String get buyAdFreeDesc =>
      'Toutes les fonctionnalités sont gratuites. Abonnez-vous en option pour supprimer les publicités interstitielles pour toute la famille.';

  @override
  String get monthlyYearlyFlexiblePlans =>
      'Plans flexibles mensuels et annuels';

  @override
  String get inspectAndBuyPlans => 'Voir les offres et acheter';

  @override
  String get adFreeTitle => 'Version sans publicité';

  @override
  String get adFreeHeaderSubtitle =>
      'Toutes les fonctionnalités sont gratuites. L\'abonnement est facultatif et supprime les publicités interstitielles pour toute votre famille.';

  @override
  String get zeroAdsTitle => 'Utilisation Sans Publicité';

  @override
  String get zeroAdsSubtitle =>
      'Gérez votre foyer sans publicités interstitielles.';

  @override
  String get allFamilyIncludedTitle =>
      'Un Seul Abonnement pour Toute la Famille';

  @override
  String get allFamilyIncludedSubtitle =>
      'Tous les membres de la famille profitent d\'une utilisation sans publicité.';

  @override
  String get fasterPageTransitionsTitle => 'Transitions de page plus rapides';

  @override
  String get fasterPageTransitionsSubtitle =>
      'L\'application fonctionne plus rapidement sans le chargement de pubs.';

  @override
  String get annualPlanRecommended => 'Plan annuel (Recommandé)';

  @override
  String get save30Percent => 'ÉCONOMISEZ 30%';

  @override
  String get annualPlanSubprice => 'Meilleure valeur avec paiement annuel';

  @override
  String get monthlyPlanTitle => 'Plan mensuel';

  @override
  String get flexibleBadge => 'FLEXIBLE';

  @override
  String get cancelAnytimeSubprice => 'Annulez facilement à tout moment';

  @override
  String get switchToAnnualPlan => 'Passer au plan annuel sans pub';

  @override
  String get switchToMonthlyPlan => 'Passer au plan mensuel sans pub';

  @override
  String get cancelNoticeIos =>
      'Vous pouvez annuler à tout moment dans les réglages de votre App Store / Apple ID.';

  @override
  String get cancelNoticeAndroid =>
      'Vous pouvez annuler à tout moment dans les paramètres de Google Play Store.';

  @override
  String get termsOfUseEula => 'Conditions d\'utilisation (CLUF)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Abonnement sans publicité activé pour toute votre famille !';

  @override
  String get purchasesRestoredToast => '🎉 Achats restaurés avec succès !';

  @override
  String get signOutAnonymousTitle => 'Se déconnecter du compte invité';

  @override
  String get signOutAnonymousDesc =>
      'Toutes vos données et votre accès familial seront perdus. Êtes-vous sûr de vouloir vous déconnecter sans lier votre compte ?';

  @override
  String get signOutConfirmDesc =>
      'Êtes-vous sûr de vouloir vous déconnecter de votre compte ?';

  @override
  String get linkAccountBtn => 'Lier le compte';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingTitle1 => 'Votre Assistant Maison Digital';

  @override
  String get onboardingDesc1 =>
      'Gérez facilement l\'organisation de votre maison, vos besoins quotidiens et votre famille sous un même toit sécurisé.';

  @override
  String get onboardingTitle2 => 'Garanties & Documents en Sécurité';

  @override
  String get onboardingDesc2 =>
      'Conservez vos garanties, factures et documents importants dans votre coffre digital; ne manquez jamais une expiration.';

  @override
  String get onboardingTitle3 => 'Budget Malin & Anti-Gaspillage';

  @override
  String get onboardingDesc3 =>
      'Suivez revenus et dépenses en temps réel et surveillez les dates de péremption pour éviter le gaspillage.';

  @override
  String get onboardingTitle4 => 'Liste de Courses Partagée';

  @override
  String get onboardingDesc4 =>
      'Rassemblez tous les besoins de la maison dans une liste partagée avec votre famille et restez synchronisés en direct.';

  @override
  String get manage => 'Gérer';

  @override
  String get onboardingChip1A => 'Gestion Familiale';

  @override
  String get onboardingChip1B => 'Synchro en Direct';

  @override
  String get onboardingChip2A => 'Coffre Digital';

  @override
  String get onboardingChip2B => 'Alertes de Garantie';

  @override
  String get onboardingChip3A => 'Revenus / Dépenses';

  @override
  String get onboardingChip3B => 'Péremption & Zéro Gaspillage';

  @override
  String get onboardingChip4A => 'Liste Partagée';

  @override
  String get onboardingChip4B => 'Synchro Instantanée';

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
