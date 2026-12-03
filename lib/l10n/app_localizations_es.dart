// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Asistente del Hogar';

  @override
  String get languageSelection => 'Selección de Idioma';

  @override
  String get languageSelectionSubtitle => 'Cambiar idioma de la aplicación';

  @override
  String get currencySelection => 'Moneda';

  @override
  String get currencySelectionSubtitle =>
      'Seleccionar moneda para pantallas de presupuesto y finanzas';

  @override
  String get preferencesAndSettings => 'Preferencias y Ajustes';

  @override
  String get notificationSettings => 'Ajustes de Notificaciones';

  @override
  String get notificationSettingsSubtitle =>
      'Gestionar notificaciones del sistema';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutSubtitle =>
      'Asistente del Hogar v1.1.0 (Firebase Habilitado)';

  @override
  String get developerLabel => 'Desarrollador: Samed Kalaycı';

  @override
  String get aboutDescription =>
      'Descripción: Organización inteligente del hogar.';

  @override
  String get allRightsReserved =>
      '© 2026 Asistente del Hogar. Todos los derechos reservados.';

  @override
  String get privacyPolicy => 'Política de Privacidad y Términos';

  @override
  String get privacyPolicySubtitle => 'Revisar avisos legales y condiciones';

  @override
  String get signOut => 'Cerrar Sesión';

  @override
  String get signOutSubtitle => 'Cerrar sesión de forma segura';

  @override
  String get deleteAccount => 'Eliminar Cuenta';

  @override
  String get deleteAccountSubtitle => 'Eliminar cuenta y datos permanentemente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get selectLanguage => 'Seleccionar Idioma';

  @override
  String get turkish => 'Turco';

  @override
  String get english => 'Inglés';

  @override
  String get german => 'Alemán';

  @override
  String get spanish => 'Español';

  @override
  String get french => 'Francés';

  @override
  String get azerbaijani => 'Azerbaiyano';

  @override
  String get greek => 'Griego';

  @override
  String get portuguese => 'Portugués';

  @override
  String get navHome => 'Inicio';

  @override
  String get navInventory => 'Inventario';

  @override
  String get navShopping => 'Compras';

  @override
  String get navFinance => 'Finanzas';

  @override
  String get navProfile => 'Perfil';

  @override
  String get shoppingListTitle => 'Lista de Compras';

  @override
  String get toBuyTab => 'Por Comprar';

  @override
  String get purchasedTab => 'Comprado';

  @override
  String get clearCompleted => 'Limpiar';

  @override
  String get newProductHint => 'Añadir nuevo artículo...';

  @override
  String itemsCount(int count) {
    return '$count Artículos';
  }

  @override
  String get addShoppingItemTitle => 'Añadir Artículo a la Lista';

  @override
  String get productNameLabel => 'Nombre del Artículo';

  @override
  String get productNameHint => 'Ej: Leche, Pan, Huevos...';

  @override
  String get addToListBtn => 'Añadir a la Lista';

  @override
  String itemAddedToast(String name) {
    return '¡\"$name\" añadido a la lista! 🛒';
  }

  @override
  String get emptyShoppingList => 'Tu lista de compras está vacía.';

  @override
  String get financeOverviewTab => 'Resumen';

  @override
  String get householdWalletTab => 'Billetera del Hogar';

  @override
  String get accountsTab => 'Cuentas';

  @override
  String get viewSummary => 'Ver Resumen';

  @override
  String get incomeExpenseBalance => 'Balance Ingresos/Gastos';

  @override
  String get totalIncome => 'Ingresos Totales';

  @override
  String get totalExpense => 'Gastos Totales';

  @override
  String get personalExpenses => 'Gastos Personales';

  @override
  String get noAccountYet => 'Aún no se ha añadido ninguna cuenta.';

  @override
  String get paymentSchedule => 'Calendario de Pagos';

  @override
  String get realizedPayments => 'Realizados';

  @override
  String get accountScheduleHeader => 'Cuenta / Calendario';

  @override
  String get monthlyFreeBudget => 'Presupuesto Libre Restante';

  @override
  String get quickAddExpense => 'Añadir Gasto Rápido';

  @override
  String greetingUser(String name) {
    return 'Hola, $name';
  }

  @override
  String get quickAdd => 'Añadir Rápido';

  @override
  String get expiringSoonTitle => 'Vencimientos Próximos';

  @override
  String get warrantiesExpiringTitle => 'Garantías por Vencer';

  @override
  String get shoppingSummaryTitle => 'Resumen de Compras';

  @override
  String get viewAll => 'Ver Todo';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Artículos Urgentes';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Garantías Urgentes';
  }

  @override
  String get inventoryTitle => 'Inventario del Hogar';

  @override
  String get expirationTab => 'Vencimiento';

  @override
  String get warrantyTab => 'Garantías';

  @override
  String get vaultTab => 'Bóveda';

  @override
  String get addExpirationItem => 'Añadir Artículo';

  @override
  String get addWarrantyItem => 'Añadir Garantía';

  @override
  String get periodicMaintenance => 'Calendario de Mantenimiento';

  @override
  String get homeGuideWifi => 'Guía del Hogar y Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Los documentos críticos y contactos de emergencia están cifrados y seguros.';

  @override
  String get myHomeAndFamily => 'Mi Hogar y Gestión Familiar';

  @override
  String get inviteCode => 'Código de Invitación';

  @override
  String get familyMembers => 'Miembros de la Familia';

  @override
  String get proMember => 'Miembro PRO';

  @override
  String get proHouseOwner => 'Propietario PRO';

  @override
  String get houseOwner => 'Propietario del Hogar';

  @override
  String get legalSection => 'Legal';

  @override
  String get legalAndInfo => 'Legal e Info';

  @override
  String get accountActions => 'Acciones de Cuenta';

  @override
  String get removeAdsTitle => 'Eliminar Anuncios';

  @override
  String memberCount(int count) {
    return '$count Miembro';
  }

  @override
  String get removeAdsSubtitle =>
      'Elimina los anuncios intersticiales para toda tu familia.';

  @override
  String get removeAdsActive => 'Versión Sin Anuncios Activa ✅';

  @override
  String get specialPriceOffer => '¡Precio Especial! Solo el costo de un café.';

  @override
  String get buyNow => 'Comprar Ahora';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get introPopupTitle => '¡Usa la App Sin Anuncios!';

  @override
  String get introPopupDesc =>
      'Elimina todos los anuncios permanentemente por un pago único muy económico.';

  @override
  String get skipForNow => 'Omitir por ahora';

  @override
  String get shoppingListSubtitle =>
      'Siga fácilmente los artículos para comprar y comprados.';

  @override
  String get clearCompletedConfirmTitle => 'Borrar comprados';

  @override
  String get clearCompletedConfirmDesc =>
      'Todos los artículos comprados se eliminarán de la lista. ¿Continuar?';

  @override
  String get emptyShoppingListDesc =>
      'Puede agregar productos que necesite como pan, leche o frutas en el campo de arriba.';

  @override
  String get allPurchasedMessage => '¡Todos los artículos comprados! 🎉';

  @override
  String get delete => 'Eliminar';

  @override
  String get accountTypeCash => 'Efectivo';

  @override
  String get accountTypeBank => 'Banco';

  @override
  String get accountTypeCreditCard => 'Tarjeta de Crédito';

  @override
  String get accountTypeDebtCredit => 'Cuenta (Deuda/Crédito)';

  @override
  String statementCutoff(String day) {
    return 'Corte de cuenta: $day';
  }

  @override
  String get planBudget => 'Planificar Presupuesto';

  @override
  String get categoryBudgets => 'Presupuestos por Categoría';

  @override
  String get noBudgetsSet => 'Aún no ha establecido un presupuesto.';

  @override
  String get limitExceeded => '¡Límite superado!';

  @override
  String get noExpensesPeriod => 'Sin gastos en este período.';

  @override
  String get expenseHistory => 'Historial de Gastos';

  @override
  String get noRecordsFound => 'No se encontraron registros.';

  @override
  String get financeManagementPro => 'Gestión Financiera PRO';

  @override
  String get financeProDesc =>
      'Actualice a PRO para controlar ingresos, gastos y cuentas bancarias.';

  @override
  String get expirationTitle => 'Fechas de Caducidad';

  @override
  String get freshnessSubtitle =>
      'Siga la frescura de los artículos en su inventario.';

  @override
  String get searchProductLocationHint => 'Buscar producto o ubicación...';

  @override
  String get clearExpired => 'Limpiar Vencidos';

  @override
  String get noProductsYet => 'Aún no hay productos';

  @override
  String get noProductsFound => 'No se encontraron productos';

  @override
  String get addFirstProductDesc =>
      'Presione \"Agregar Producto\" para añadir el primero.';

  @override
  String get noMatchingProductsDesc =>
      'No hay productos que coincidan con la búsqueda.';

  @override
  String get clearFilters => 'Limpiar Filtros';

  @override
  String get expirationDateLabel => 'Fecha de Vencimiento';

  @override
  String get trashAndShopping => 'Desechar y Añadir a Compras';

  @override
  String get warrantyTrackingTitle => 'Seguimiento de Garantías';

  @override
  String get warrantySubtitle =>
      'Siga los períodos de garantía de sus dispositivos.';

  @override
  String get searchDeviceBrandHint => 'Buscar dispositivo, marca o tienda...';

  @override
  String get noWarrantyRecordsYet => 'Aún no hay garantías';

  @override
  String get noWarrantyRecordsFound => 'No se encontraron garantías';

  @override
  String get addFirstWarrantyDesc =>
      'Presione \"Agregar Garantía\" para empezar.';

  @override
  String get noMatchingWarrantiesDesc =>
      'No hay registros que coincidan con la búsqueda.';

  @override
  String get documentsAndWarranties => 'Documentos y Garantías';

  @override
  String get serviceAndEmergencyNumbers => 'Servicio y Números de Emergencia';

  @override
  String get uploadDocument => 'Subir Documento';

  @override
  String get noDocumentsTitle => 'No hay documentos';

  @override
  String get noDocumentsDesc => 'Guarde escrituras y pólizas de forma segura.';

  @override
  String get uploadFirstDocument => 'Subir Primer Documento';

  @override
  String get addNumber => 'Agregar Número';

  @override
  String get noEmergencyContactsTitle => 'Sin números guardados';

  @override
  String get noEmergencyContactsDesc =>
      'Agregue contactos de emergencia para llamar con un toque.';

  @override
  String get addFirstNumber => 'Agregar Primer Número';

  @override
  String get call => 'Llamar';

  @override
  String get copy => 'Copiar';

  @override
  String get newMaintenanceTask => 'Nueva Tarea de Mantenimiento';

  @override
  String get maintenanceTitleLabel => 'Nombre del Mantenimiento';

  @override
  String get maintenanceTitleHint => 'Ej: Mantenimiento de caldera';

  @override
  String get descriptionLabel => 'Descripción / Detalles';

  @override
  String get descriptionHint => 'Ej: Limpiar filtros, llamar técnico.';

  @override
  String get scheduledDateLabel => 'Fecha de Mantenimiento Programada';

  @override
  String get saveTask => 'Guardar Tarea';

  @override
  String get addHomeInfo => '+ Agregar Info de Casa';

  @override
  String get noGuideTitle => 'Sin Información de Guía';

  @override
  String get noGuideDesc =>
      'Comparta contraseñas Wi-Fi e información de la casa.';

  @override
  String get deleteItem => 'Eliminar';

  @override
  String get deleteConfirmDesc => 'se eliminará permanentemente.';

  @override
  String get addWarranty => 'Agregar Garantía';

  @override
  String get addMaintenanceTask => 'Agregar Mantenimiento';

  @override
  String get noMaintenanceTasksTitle => 'Sin Tareas de Mantenimiento';

  @override
  String get noMaintenanceTasksDesc =>
      'Agregue mantenimientos para recibir recordatorios.';

  @override
  String get addFirstMaintenanceTask =>
      'Agregar Primera Tarea de Mantenimiento';

  @override
  String get consentByContinuing => 'Al continuar, acepta nuestros ';

  @override
  String get consentTermsAndPrivacy =>
      'Términos de uso y Política de privacidad';

  @override
  String get consentAcceptSuffix => '.';

  @override
  String get registerConsentPrefix => 'He leído y acepto los ';

  @override
  String get registerConsentSuffix => '.';

  @override
  String get registerConsentError =>
      'Debe aceptar los términos para continuar.';

  @override
  String get addProduct => 'Agregar Producto';

  @override
  String get perMonthSuffix => '/ este mes';

  @override
  String get freeBudgetDescription =>
      'La cantidad restante de los ingresos netos mensuales una vez deducidos los gastos fijos.';

  @override
  String get viewDetails => 'Ver detalles';

  @override
  String get everythingLooksGood => 'Todo en tu casa parece estar bien.';

  @override
  String get statusAll => 'Todos';

  @override
  String get statusExpiredChip => 'Vencidos';

  @override
  String get statusCriticalChip => 'Críticos';

  @override
  String get statusUpcomingChip => 'Próximos';

  @override
  String get statusSafeChip => 'Seguros';

  @override
  String get statusExpired => 'Vencido';

  @override
  String get statusToday => 'Último día hoy';

  @override
  String daysLeft(int count) {
    return '$count Días restantes';
  }

  @override
  String get budgetPlanDescription =>
      'Establece tus objetivos de gasto mensual. Puedes dejar en blanco las categorías no deseadas.';

  @override
  String get categoryDiningOut => 'Comer Fuera';

  @override
  String get categoryKitchenGrocery => 'Cocina & Supermercado';

  @override
  String get categoryHomeBills => 'Casa & Facturas';

  @override
  String get categoryShoppingPersonal => 'Compras & Personal';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get categoryEntertainmentSubscriptions =>
      'Entretenimiento & Suscripciones';

  @override
  String get categoryOther => 'Otros';

  @override
  String get saveBudgets => 'Guardar Objetivos';

  @override
  String get limitAmountHint => 'Límite (₺)';

  @override
  String get financialStatus => 'Estado Financiero';

  @override
  String get periodYearly => 'Anual';

  @override
  String get periodMonthly => 'Mensual';

  @override
  String get periodWeekly => 'Semanal';

  @override
  String get periodDaily => 'Diario';

  @override
  String get netStatus => 'Estado Neto';

  @override
  String get yearlyNetStatus => 'Estado Neto Anual';

  @override
  String get monthlyNetStatus => 'Estado Neto Mensual';

  @override
  String get weeklyNetStatus => 'Estado Neto Semanal';

  @override
  String get dailyNetStatus => 'Estado Neto Diario';

  @override
  String get upcomingPendingTransactions => 'Próximas Transacciones Pendientes';

  @override
  String get recentTransactions => 'Transacciones Recientes';

  @override
  String get futureIncome => 'Ingreso Futuro';

  @override
  String get upcomingPayment => 'Próximo Pago';

  @override
  String get noTransactionsPeriod => 'No hay transacciones en este período.';

  @override
  String get budgetPlanUpdated => '¡Objetivos de presupuesto actualizados!';

  @override
  String get linkAccountTitle => 'Vincular su Cuenta';

  @override
  String get guestModeDesc =>
      'Está en modo invitado. Haga su cuenta permanente sin perder datos.';

  @override
  String get guestModeBottomSheetDesc =>
      'Está en modo invitado. Seleccione un método de inicio de sesión para crear una cuenta permanente y no perder sus datos.';

  @override
  String get connectionOptions => 'Opciones de Inicio de Sesión';

  @override
  String get userRoleLabel => 'Usuario';

  @override
  String get anonymousSession => 'Sesión Anónima';

  @override
  String get notMemberOfFamilyYet => 'Aún no está conectado a una familia';

  @override
  String get notMemberOfHomeYet => 'Aún no está conectado a un hogar';

  @override
  String get noHomeSyncDesc =>
      'Cree un hogar o únase a uno existente con un código de invitación para sincronizar elementos y listas de compras.';

  @override
  String get createHome => 'Crear Hogar';

  @override
  String get enterCode => 'Ingresar Código';

  @override
  String get createOrJoinHome => 'Crear o Unirse a un Hogar';

  @override
  String get createNewHomeTitle => 'Crear Nuevo Hogar / Familia';

  @override
  String get createNewHomeDesc =>
      'Nombre su hogar. Puede crear su hogar gratis viendo 1 anuncio corto.';

  @override
  String get homeNameLabel => 'Nombre del Hogar / Familia';

  @override
  String get homeNameHint => 'Ej: Familia García';

  @override
  String get homeNameRequired => 'El nombre del hogar es obligatorio.';

  @override
  String get roleInHomeLabel => 'Su Rol en el Hogar';

  @override
  String get roleHouseOwner => '👑 Propietario de la Casa';

  @override
  String get roleMother => '👨‍👩‍👧 Madre';

  @override
  String get roleFather => '👨‍👩‍👦 Padre';

  @override
  String get roleChild => '👶 Hijo/a';

  @override
  String get roleRoommate => '🏠 Compañero/a de Piso';

  @override
  String get roleOtherResident => '🐾 Otro / Residente';

  @override
  String get noUpcomingExpirationsMessage =>
      'Sin productos con fechas de caducidad próximas. 👍';

  @override
  String get expirationProductItem => 'Producto con Fecha de Caducidad';

  @override
  String get expirationProductSubtitle =>
      'Rastrear alimentos/medicinas en nevera o despensa';

  @override
  String get warrantyDocumentItem => 'Agregar Documento / Archivo de Garantía';

  @override
  String get warrantyDocumentSubtitle =>
      'Documentos de garantía y archivos de electrodomésticos';

  @override
  String get enterQuickExpense => 'Añadir Gasto Rápido';

  @override
  String get amountLabel => 'Monto';

  @override
  String get amountRequired => 'Por favor ingrese un monto';

  @override
  String get validAmountRequired => 'Por favor ingrese un monto válido';

  @override
  String get shortDescriptionLabel => 'Descripción Corta';

  @override
  String get shortDescriptionHint => 'Ej: Café, Compras, etc.';

  @override
  String get descriptionRequired => 'Ingrese una descripción';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get addToPaymentSchedule => 'Añadir al Calendario de Pagos';

  @override
  String get editPaymentSchedule => 'Editar Calendario de Pagos';

  @override
  String get billExpenseOption => 'Factura / Gasto';

  @override
  String get incomeCollectionOption => 'Ingreso / Cobro';

  @override
  String get scheduleTitleLabel => 'Título (Ej: Factura de Luz, Alquiler)';

  @override
  String get titleRequired => 'Por favor ingrese un título';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get bankAccountNameOptional =>
      'Banco Asociado / Nombre de Cuenta (Opcional)';

  @override
  String get markAsPaid => 'Marcar como Pagado';

  @override
  String get repeatMonthly => 'Repetir Mensualmente';

  @override
  String get oneTimePaymentNotice => 'Pago único.';

  @override
  String get addToScheduleBtn => 'Añadir al Calendario';

  @override
  String get addNewDocumentTitle => 'Agregar Nuevo Documento / Archivo';

  @override
  String get editDocumentTitle => 'Editar Documento';

  @override
  String get documentTitleLabel => 'Título del Documento';

  @override
  String get documentTitleHint => 'Ej: Escritura, Contrato de Alquiler';

  @override
  String get notesDescriptionLabel => 'Descripción / Notas';

  @override
  String get notesDescriptionHint =>
      'Ej: Guardado en el segundo cajón del archivador.';

  @override
  String get addFileImage => 'Agregar Archivo / Imagen';

  @override
  String get selectPhotoDocument => 'Seleccionar Foto / Documento';

  @override
  String get saveDocumentBtn => 'Guardar Documento';

  @override
  String get addNewContactTitle => 'Agregar Nuevo Contacto / Servicio';

  @override
  String get editContactTitle => 'Editar Número';

  @override
  String get namePersonLabel => 'Nombre / Persona de Contacto';

  @override
  String get namePersonHint =>
      'Ej: Fontanero Juan, Administración del Edificio';

  @override
  String get titleCategoryLabel => 'Título / Categoría';

  @override
  String get titleCategoryHint => 'Ej: Fontanería, Electricidad, Cerrajero';

  @override
  String get phoneNumberLabel => 'Número de Teléfono';

  @override
  String get phoneNumberHint => 'Ej: +34 600 123 456';

  @override
  String get saveNumberBtn => 'Guardar Número';

  @override
  String get summary => 'Resumen';

  @override
  String get creditCardExpenses => 'Gastos de Tarjeta de Crédito';

  @override
  String get cashExpenses => 'Gastos en Efectivo';

  @override
  String get quickExpenses => 'Gastos Rápidos';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Por favor seleccione un documento o foto.';

  @override
  String get editWarranty => 'Editar Registro de Garantía';

  @override
  String get productDeviceName => 'Nombre del Producto / Dispositivo';

  @override
  String get productDeviceNameHint => 'Ej: Nevera, Laptop...';

  @override
  String get brand => 'Marca';

  @override
  String get brandHint => 'Ej: Samsung, Apple...';

  @override
  String get store => 'Tienda de Compra';

  @override
  String get storeHint => 'Ej: Amazon, BestBuy...';

  @override
  String get purchaseDate => 'Fecha de Compra';

  @override
  String get warrantyEndDate => 'Fecha de Vencimiento de Garantía';

  @override
  String get hasInvoice => 'Factura / Documento Disponible';

  @override
  String get icon => 'Icono';

  @override
  String get optionalNotes => 'Notas (Opcional)';

  @override
  String get optionalNotesHint => 'Información adicional...';

  @override
  String get invoiceNumberOptional => 'Número de Factura (Opcional)';

  @override
  String get invoiceNumberHint => 'Ej: AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Cambiar Archivo de Factura';

  @override
  String get uploadInvoiceFile => '📸 Cargar Imagen de Factura / PDF';

  @override
  String get saveChanges => 'Guardar Cambios';

  @override
  String get productNameRequired => 'El nombre del producto es obligatorio.';

  @override
  String get brandRequired => 'La marca es obligatoria.';

  @override
  String get storeRequired => 'El nombre de la tienda es obligatorio.';

  @override
  String get selectPurchaseDateWarning =>
      'Por favor seleccione la fecha de compra.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Por favor seleccione la fecha de fin de garantía.';

  @override
  String get selectDateHint => 'Seleccionar Fecha';

  @override
  String get addNewHomeInfo => 'Agregar Nueva Información del Hogar';

  @override
  String get editHomeInfo => 'Editar Información del Hogar';

  @override
  String get categorySelection => 'Selección de Categoría';

  @override
  String get guideTitle => 'Título de la Guía';

  @override
  String get guideTitleHint =>
      'Ej: Suscripción de Gas, Válvula de Agua, Clave Wi-Fi';

  @override
  String get importantValueLabel =>
      'Información Importante / Valor (Clic para Copiar)';

  @override
  String get importantValueHint => 'Ej: N° Sub: 123456, Clave: xyz';

  @override
  String get detailedNotesLabel => 'Descripción / Nota Detallada';

  @override
  String get detailedNotesHint =>
      'Ej: El medidor está en el armario del balcón a la derecha.';

  @override
  String get updateInfoBtn => 'Actualizar Información';

  @override
  String get categoryWifi => '📶 Wi-Fi y Red';

  @override
  String get categoryInstallation => '⚡ Instalación y Servicios';

  @override
  String get categoryPasswords => '🔑 Contraseñas y Códigos';

  @override
  String get categoryGeneralHome => 'ℹ️ Información General del Hogar';

  @override
  String get themeSelection => 'Selección de Tema';

  @override
  String get themeSelectionSubtitle =>
      'Elige la apariencia de la app (Sistema / Claro / Oscuro)';

  @override
  String get themeSystem => 'Sistema (Predeterminado)';

  @override
  String get themeLight => 'Tema Claro';

  @override
  String get themeDark => 'Tema Oscuro';

  @override
  String get editHomeNameTitle => 'Editar Nombre del Hogar';

  @override
  String get editHomeNameLabel => 'Nombre del Hogar';

  @override
  String get editHomeNameHint => 'Ej: Casa García';

  @override
  String get homeNameUpdatedToast => '¡Nombre del hogar actualizado! 🏠';

  @override
  String get customRoleOption => '✏️ Rol Personalizado...';

  @override
  String get customRoleHint => 'Escribe el rol...';

  @override
  String get aboutDeveloper => 'Desarrollador: Samed Kalaycı';

  @override
  String get aboutCopyright =>
      '© 2026 Ev Asistanı. Todos los derechos reservados.';

  @override
  String get addShoppingItemSub =>
      'Alimentos, limpieza y necesidades del hogar faltantes';

  @override
  String get guestLoginSuccess => 'Sesión de invitado iniciada. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Inicio de sesión de invitado fallido: $error';
  }

  @override
  String get noUpcomingWarranties =>
      'No hay vencimientos de garantía próximos. 👍';

  @override
  String get noUpcomingPayments => 'No hay pagos próximos. 👍';

  @override
  String get editProduct => 'Editar producto';

  @override
  String get locationLabel => 'Ubicación';

  @override
  String get locationHint => 'Ej: Nevera, Despensa...';

  @override
  String get locationRequired => 'La ubicación es requerida.';

  @override
  String get additionalNotesHint => 'Agregar notas adicionales...';

  @override
  String get selectExpirationDateWarning =>
      'Por favor seleccione la fecha de vencimiento.';

  @override
  String get productNameExampleHint => 'Ej: Leche, Huevos...';

  @override
  String get selectDate => 'Seleccionar fecha';

  @override
  String get signInBtn => 'Iniciar sesión';

  @override
  String get signInFailed => 'Error al iniciar sesión.';

  @override
  String get signUpBtn => 'Registrarse';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get welcomeToApp => 'Bienvenido a Asistente de Hogar';

  @override
  String get smartHomeTagline =>
      'Gestiona todo en tu hogar de forma inteligente';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get signInWithApple => 'Iniciar sesión con Apple';

  @override
  String get tryAsGuest => 'Probar como invitado (Sin cuenta)';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordDesc =>
      'Ingrese su correo electrónico. Le enviaremos un enlace de restablecimiento.';

  @override
  String get emailAddress => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get confirmPasswordHint => 'Confirma tu contraseña';

  @override
  String get fullNameLabel => 'Nombre y apellido';

  @override
  String get fullNameRequired => 'El nombre completo es requerido.';

  @override
  String get passwordRequired => 'La contraseña es requerida.';

  @override
  String get confirmPasswordRequired =>
      'La confirmación de contraseña es requerida.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get emailRequired => 'El correo electrónico es requerido.';

  @override
  String get enterValidEmail =>
      'Por favor ingrese un correo electrónico válido.';

  @override
  String get passwordMinLength =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get dontHaveAccount => '¿No tienes una cuenta?';

  @override
  String get alreadyHaveAccount => '¿Ya tienes una cuenta?';

  @override
  String get orDivider => 'o';

  @override
  String get send => 'Enviar';

  @override
  String get passwordResetSent =>
      '¡Enlace de restablecimiento enviado a su correo! 📧';

  @override
  String get googleLoginSuccess => 'Sesión iniciada con Google. 👋';

  @override
  String get appleLoginSuccess => 'Sesión iniciada con Apple. 👋';

  @override
  String get verificationEmailSent =>
      'Enlace de verificación enviado. Por favor verifique su correo.';

  @override
  String get emailAlreadyInUse => 'Este correo electrónico ya está en uso.';

  @override
  String get weakPassword =>
      'La contraseña es muy débil. Use al menos 6 caracteres.';

  @override
  String get linkWithGoogle => 'Vincular con Google';

  @override
  String get linkWithApple => 'Vincular con Apple';

  @override
  String get linkWithEmail => 'Vincular con correo';

  @override
  String get connecting => 'Conectando...';

  @override
  String get emailHint => 'ejemplo@gmail.com';

  @override
  String get guestUser => 'Invitado';

  @override
  String get deleteAccountConfirmDesc =>
      '¿Está seguro de que desea eliminar su cuenta y todos sus datos personales? Esta acción no se puede deshacer.';

  @override
  String get deleteAccountConfirmBtn => 'Sí, eliminar';

  @override
  String get deleteAccountReauthNotice =>
      'Por razones de seguridad, inicie sesión de nuevo para eliminar su cuenta.';

  @override
  String get adFreeActiveTitle => 'Versión sin anuncios activa ✨';

  @override
  String get adFreeActiveDesc =>
      'Los anuncios intersticiales se eliminaron para toda tu familia. ¡Disfruta!';

  @override
  String get activeBadge => 'ACTIVO';

  @override
  String get buyAdFreeTitle => 'Obtener versión sin anuncios';

  @override
  String get buyAdFreeDesc =>
      'Todas las funciones son gratuitas. Suscríbete opcionalmente para eliminar los anuncios intersticiales para toda tu familia.';

  @override
  String get monthlyYearlyFlexiblePlans =>
      'Planes flexibles mensuales y anuales';

  @override
  String get inspectAndBuyPlans => 'Ver planes y comprar';

  @override
  String get adFreeTitle => 'Versión sin anuncios';

  @override
  String get adFreeHeaderSubtitle =>
      'Todas las funciones son gratuitas. La suscripción es opcional y elimina los anuncios intersticiales para toda tu familia.';

  @override
  String get zeroAdsTitle => 'Uso Sin Anuncios';

  @override
  String get zeroAdsSubtitle =>
      'Gestiona tu hogar sin anuncios intersticiales.';

  @override
  String get allFamilyIncludedTitle => 'Una Suscripción para Toda la Familia';

  @override
  String get allFamilyIncludedSubtitle =>
      'Todos los miembros de la familia disfrutan de una experiencia sin anuncios.';

  @override
  String get fasterPageTransitionsTitle => 'Transiciones de página más rápidas';

  @override
  String get fasterPageTransitionsSubtitle =>
      'La aplicación funciona más rápida sin la carga de anuncios.';

  @override
  String get annualPlanRecommended => 'Plan anual (Recomendado)';

  @override
  String get save30Percent => 'AHORRA 30%';

  @override
  String get annualPlanSubprice => 'Mejor precio con pago anual';

  @override
  String get monthlyPlanTitle => 'Plan mensual';

  @override
  String get flexibleBadge => 'FLEXIBLE';

  @override
  String get cancelAnytimeSubprice => 'Cancela fácilmente en cualquier momento';

  @override
  String get switchToAnnualPlan => 'Cambiar al plan anual sin anuncios';

  @override
  String get switchToMonthlyPlan => 'Cambiar al plan mensual sin anuncios';

  @override
  String get cancelNoticeIos =>
      'Puede cancelar en cualquier momento en los ajustes de App Store / Apple ID.';

  @override
  String get cancelNoticeAndroid =>
      'Puede cancelar en cualquier momento en los ajustes de Google Play Store.';

  @override
  String get termsOfUseEula => 'Términos de uso (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 ¡Suscripción sin anuncios activada para toda tu familia!';

  @override
  String get purchasesRestoredToast => '¡🎉 Compras restauradas con éxito!';

  @override
  String get signOutAnonymousTitle => 'Cerrar sesión de cuenta de invitado';

  @override
  String get signOutAnonymousDesc =>
      'Todos sus datos y el acceso familiar se perderán. ¿Está seguro de que desea cerrar sesión sin vincular su cuenta?';

  @override
  String get signOutConfirmDesc =>
      '¿Está seguro de que desea cerrar sesión de su cuenta?';

  @override
  String get linkAccountBtn => 'Vincular cuenta';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingTitle1 => 'Tu Asistente Digital del Hogar';

  @override
  String get onboardingDesc1 =>
      'Gestiona fácilmente la organización de tu hogar, necesidades diarias y familia bajo un mismo techo seguro.';

  @override
  String get onboardingTitle2 => 'Garantías y Documentos Seguros';

  @override
  String get onboardingDesc2 =>
      'Guarda garantías, facturas y documentos importantes en tu bóveda digital; nunca te pierdas una fecha de vencimiento.';

  @override
  String get onboardingTitle3 =>
      'Controla tu Presupuesto y Reduce Desperdicios';

  @override
  String get onboardingDesc3 =>
      'Controla ingresos y gastos en tiempo real y supervisa las fechas de caducidad para evitar el desperdicio.';

  @override
  String get onboardingTitle4 => 'Lista de Compras Compartida';

  @override
  String get onboardingDesc4 =>
      'Organiza todas las necesidades del hogar en una lista compartida con tu familia; sincronizada en tiempo real.';

  @override
  String get manage => 'Gestionar';

  @override
  String get onboardingChip1A => 'Gestión Familiar';

  @override
  String get onboardingChip1B => 'Sincronización en Vivo';

  @override
  String get onboardingChip2A => 'Bóveda Digital';

  @override
  String get onboardingChip2B => 'Alertas de Garantía';

  @override
  String get onboardingChip3A => 'Ingresos / Gastos';

  @override
  String get onboardingChip3B => 'Caducidad y Cero Desperdicio';

  @override
  String get onboardingChip4A => 'Lista Compartida';

  @override
  String get onboardingChip4B => 'Sincronización Instantánea';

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
