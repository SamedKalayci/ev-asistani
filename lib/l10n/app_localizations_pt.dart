// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Assistente Doméstico';

  @override
  String get languageSelection => 'Seleção de Idioma';

  @override
  String get languageSelectionSubtitle => 'Alterar idioma do aplicativo';

  @override
  String get currencySelection => 'Moeda';

  @override
  String get currencySelectionSubtitle =>
      'Selecionar moeda para telas de orçamento e finanças';

  @override
  String get preferencesAndSettings => 'Preferências e Configurações';

  @override
  String get notificationSettings => 'Configurações de Notificação';

  @override
  String get notificationSettingsSubtitle =>
      'Gerenciar notificações do sistema';

  @override
  String get about => 'Sobre';

  @override
  String get aboutSubtitle => 'Assistente Doméstico v1.1.0 (Firebase Ativo)';

  @override
  String get developerLabel => 'Desenvolvedor: Samed Kalaycı';

  @override
  String get aboutDescription => 'Descrição: Organização inteligente da casa.';

  @override
  String get allRightsReserved =>
      '© 2026 Assistente Doméstico. Todos os direitos reservados.';

  @override
  String get privacyPolicy => 'Política de Privacidade e Termos';

  @override
  String get privacyPolicySubtitle => 'Revisar informações legais e condições';

  @override
  String get signOut => 'Sair';

  @override
  String get signOutSubtitle => 'Sair da conta com segurança';

  @override
  String get deleteAccount => 'Excluir Conta';

  @override
  String get deleteAccountSubtitle => 'Excluir conta e dados permanentemente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get selectLanguage => 'Selecionar Idioma';

  @override
  String get turkish => 'Turco';

  @override
  String get english => 'Inglês';

  @override
  String get german => 'Alemão';

  @override
  String get spanish => 'Espanhol';

  @override
  String get french => 'Francês';

  @override
  String get azerbaijani => 'Azerbaijano';

  @override
  String get greek => 'Grego';

  @override
  String get portuguese => 'Português';

  @override
  String get navHome => 'Início';

  @override
  String get navInventory => 'Inventário';

  @override
  String get navShopping => 'Compras';

  @override
  String get navFinance => 'Finanças';

  @override
  String get navProfile => 'Perfil';

  @override
  String get shoppingListTitle => 'Lista de Compras';

  @override
  String get toBuyTab => 'A Comprar';

  @override
  String get purchasedTab => 'Comprados';

  @override
  String get clearCompleted => 'Limpar';

  @override
  String get newProductHint => 'Adicionar novo item...';

  @override
  String itemsCount(int count) {
    return '$count Itens';
  }

  @override
  String get addShoppingItemTitle => 'Adicionar Item à Lista';

  @override
  String get productNameLabel => 'Nome do Item';

  @override
  String get productNameHint => 'Ex: Leite, Pão, Ovos...';

  @override
  String get addToListBtn => 'Adicionar à Lista';

  @override
  String itemAddedToast(String name) {
    return '\"$name\" adicionado à lista! 🛒';
  }

  @override
  String get emptyShoppingList => 'Sua lista de compras está vazia.';

  @override
  String get financeOverviewTab => 'Visão Geral';

  @override
  String get householdWalletTab => 'Carteira da Casa';

  @override
  String get accountsTab => 'Contas';

  @override
  String get viewSummary => 'Ver Resumo';

  @override
  String get incomeExpenseBalance => 'Balanço Receita/Despesa';

  @override
  String get totalIncome => 'Receita Total';

  @override
  String get totalExpense => 'Despesa Total';

  @override
  String get personalExpenses => 'Despesas Pessoais';

  @override
  String get noAccountYet => 'Nenhuma conta adicionada ainda.';

  @override
  String get paymentSchedule => 'Agenda de Pagamentos';

  @override
  String get realizedPayments => 'Realizados';

  @override
  String get accountScheduleHeader => 'Conta / Agenda';

  @override
  String get monthlyFreeBudget => 'Orçamento Livre Restante';

  @override
  String get quickAddExpense => 'Adicionar Despesa Rápida';

  @override
  String greetingUser(String name) {
    return 'Olá, $name';
  }

  @override
  String get quickAdd => 'Adicionar Rápido';

  @override
  String get expiringSoonTitle => 'Vencimentos Próximos';

  @override
  String get warrantiesExpiringTitle => 'Garantias a Vencer';

  @override
  String get shoppingSummaryTitle => 'Resumo de Compras';

  @override
  String get viewAll => 'Ver Tudo';

  @override
  String urgentExpirationsCount(int count) {
    return '$count Itens Urgentes';
  }

  @override
  String urgentWarrantiesCount(int count) {
    return '$count Garantias Urgentes';
  }

  @override
  String get inventoryTitle => 'Inventário da Casa';

  @override
  String get expirationTab => 'Validade';

  @override
  String get warrantyTab => 'Garantias';

  @override
  String get vaultTab => 'Cofre';

  @override
  String get addExpirationItem => 'Adicionar Item';

  @override
  String get addWarrantyItem => 'Adicionar Garantia';

  @override
  String get periodicMaintenance => 'Agenda de Manutenção';

  @override
  String get homeGuideWifi => 'Guia da Casa e Wi-Fi';

  @override
  String get digitalVaultSubtitle =>
      'Documentos importantes e contatos de emergência são criptografados.';

  @override
  String get myHomeAndFamily => 'Minha Casa e Família';

  @override
  String get inviteCode => 'Código de Convite';

  @override
  String get familyMembers => 'Membros da Família';

  @override
  String get proMember => 'Membro PRO';

  @override
  String get proHouseOwner => 'Proprietário PRO';

  @override
  String get houseOwner => 'Proprietário da Casa';

  @override
  String get legalSection => 'Legal';

  @override
  String get legalAndInfo => 'Legal & Info';

  @override
  String get accountActions => 'Ações da Conta';

  @override
  String get removeAdsTitle => 'Remover Anúncios';

  @override
  String memberCount(int count) {
    return '$count Membro';
  }

  @override
  String get removeAdsSubtitle =>
      'Remova os anúncios intersticiais para toda a sua família.';

  @override
  String get removeAdsActive => 'Versão Sem Anúncios Ativa ✅';

  @override
  String get specialPriceOffer => 'Preço Especial! Pelo preço de um café.';

  @override
  String get buyNow => 'Comprar Agora';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get introPopupTitle => 'Use o App Sem Anúncios!';

  @override
  String get introPopupDesc =>
      'Remova permanentemente todos os anúncios por um valor único baixo.';

  @override
  String get skipForNow => 'Pular por enquanto';

  @override
  String get shoppingListSubtitle =>
      'Acompanhe facilmente os itens a comprar e comprados.';

  @override
  String get clearCompletedConfirmTitle => 'Limpar comprados';

  @override
  String get clearCompletedConfirmDesc =>
      'Todos os itens comprados serão removidos da lista. Continuar?';

  @override
  String get emptyShoppingListDesc =>
      'Você pode adicionar produtos necessários como pão, leite ou frutas no campo acima.';

  @override
  String get allPurchasedMessage => 'Todos os itens comprados! 🎉';

  @override
  String get delete => 'Excluir';

  @override
  String get accountTypeCash => 'Dinheiro';

  @override
  String get accountTypeBank => 'Banco';

  @override
  String get accountTypeCreditCard => 'Cartão de Crédito';

  @override
  String get accountTypeDebtCredit => 'Conta (Dívida/Crédito)';

  @override
  String statementCutoff(String day) {
    return 'Fechamento da fatura: $day';
  }

  @override
  String get planBudget => 'Planejar Orçamento';

  @override
  String get categoryBudgets => 'Orçamentos por Categoria';

  @override
  String get noBudgetsSet => 'Você ainda não definiu metas de orçamento.';

  @override
  String get limitExceeded => 'Limite excedido!';

  @override
  String get noExpensesPeriod => 'Nenhuma despesa neste período.';

  @override
  String get expenseHistory => 'Histórico de Despesas';

  @override
  String get noRecordsFound => 'Nenhum registro encontrado.';

  @override
  String get financeManagementPro => 'Gestão Financeira PRO';

  @override
  String get financeProDesc =>
      'Faça upgrade para PRO para controlar todas as receitas, despesas e contas bancárias.';

  @override
  String get expirationTitle => 'Datas de Validade';

  @override
  String get freshnessSubtitle =>
      'Acompanhe o estado dos itens no seu inventário.';

  @override
  String get searchProductLocationHint => 'Buscar nome do produto ou local...';

  @override
  String get clearExpired => 'Limpar Itens Vencidos';

  @override
  String get noProductsYet => 'Nenhum Produto Ainda';

  @override
  String get noProductsFound => 'Nenhum Produto Encontrado';

  @override
  String get addFirstProductDesc =>
      'Pressione \"Adicionar Produto\" para começar.';

  @override
  String get noMatchingProductsDesc =>
      'Nenhum produto atende aos critérios de busca.';

  @override
  String get clearFilters => 'Limpar Filtros';

  @override
  String get expirationDateLabel => 'Data de Validade';

  @override
  String get trashAndShopping => 'Descartar e Adicionar às Compras';

  @override
  String get warrantyTrackingTitle => 'Rastreamento de Garantias';

  @override
  String get warrantySubtitle =>
      'Acompanhe os períodos de garantia dos seus dispositivos.';

  @override
  String get searchDeviceBrandHint => 'Buscar dispositivo, marca ou loja...';

  @override
  String get noWarrantyRecordsYet => 'Nenhum Registro de Garantia Ainda';

  @override
  String get noWarrantyRecordsFound => 'Nenhum Registro de Garantia Encontrado';

  @override
  String get addFirstWarrantyDesc =>
      'Pressione \"Adicionar Garantia\" para começar.';

  @override
  String get noMatchingWarrantiesDesc =>
      'Nenhum registro atende aos critérios de busca.';

  @override
  String get documentsAndWarranties => 'Documentos e Garantias';

  @override
  String get serviceAndEmergencyNumbers => 'Serviços e Números de Emergência';

  @override
  String get uploadDocument => 'Enviar Documento';

  @override
  String get noDocumentsTitle => 'Nenhum Documento Encontrado';

  @override
  String get noDocumentsDesc =>
      'Guarde documentos com segurança no Cofre Digital.';

  @override
  String get uploadFirstDocument => 'Enviar Primeiro Documento';

  @override
  String get addNumber => 'Adicionar Número';

  @override
  String get noEmergencyContactsTitle => 'Nenhum Número Salvo';

  @override
  String get noEmergencyContactsDesc => 'Adicione contatos de emergência.';

  @override
  String get addFirstNumber => 'Adicionar Primeiro Número';

  @override
  String get call => 'Ligar';

  @override
  String get copy => 'Copiar';

  @override
  String get newMaintenanceTask => 'Nova Tarefa de Manutenção';

  @override
  String get maintenanceTitleLabel => 'Nome da Manutenção';

  @override
  String get maintenanceTitleHint => 'Ex: Manutenção da aquecedor';

  @override
  String get descriptionLabel => 'Descrição / Detalhes';

  @override
  String get descriptionHint => 'Ex: Lavar filtros, chamar técnico.';

  @override
  String get scheduledDateLabel => 'Data Agendada';

  @override
  String get saveTask => 'Salvar Tarefa';

  @override
  String get addHomeInfo => '+ Adicionar Info da Casa';

  @override
  String get noGuideTitle => 'Nenhuma Info de Guia';

  @override
  String get noGuideDesc =>
      'Compartilhe senhas de Wi-Fi e informações da casa.';

  @override
  String get deleteItem => 'Excluir';

  @override
  String get deleteConfirmDesc => 'será excluído permanentemente.';

  @override
  String get addWarranty => 'Adicionar Garantia';

  @override
  String get addMaintenanceTask => 'Adicionar Manutenção';

  @override
  String get noMaintenanceTasksTitle => 'Nenhuma Tarefa de Manutenção';

  @override
  String get noMaintenanceTasksDesc =>
      'Adicione tarefas para receber lembretes a tempo.';

  @override
  String get addFirstMaintenanceTask =>
      'Adicionar Primeira Tarefa de Manutenção';

  @override
  String get consentByContinuing => 'Ao continuar, você concorda com nossos ';

  @override
  String get consentTermsAndPrivacy =>
      'Termos de Uso e Política de Privacidade';

  @override
  String get consentAcceptSuffix => '.';

  @override
  String get registerConsentPrefix => 'Li e aceito os ';

  @override
  String get registerConsentSuffix => '.';

  @override
  String get registerConsentError =>
      'Você deve aceitar os termos para continuar.';

  @override
  String get addProduct => 'Adicionar Produto';

  @override
  String get perMonthSuffix => '/ este mês';

  @override
  String get freeBudgetDescription =>
      'O valor restante da renda líquida mensal após a dedução das despesas fixas.';

  @override
  String get viewDetails => 'Ver detalhes';

  @override
  String get everythingLooksGood => 'Tudo parece estar bem na sua casa.';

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
  String get statusToday => 'Último dia hoje';

  @override
  String daysLeft(int count) {
    return '$count Dias restantes';
  }

  @override
  String get budgetPlanDescription =>
      'Defina suas metas de gastos mensais. Você pode deixar as categorias indesejadas em branco.';

  @override
  String get categoryDiningOut => 'Comer fora';

  @override
  String get categoryKitchenGrocery => 'Cuzinha & Supermercado';

  @override
  String get categoryHomeBills => 'Casa & Contas';

  @override
  String get categoryShoppingPersonal => 'Compras & Pessoal';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get categoryEntertainmentSubscriptions =>
      'Entretenimento & Assinaturas';

  @override
  String get categoryOther => 'Outro';

  @override
  String get saveBudgets => 'Salvar Metas';

  @override
  String get limitAmountHint => 'Limite (₺)';

  @override
  String get financialStatus => 'Estado Financeiro';

  @override
  String get periodYearly => 'Anual';

  @override
  String get periodMonthly => 'Mensal';

  @override
  String get periodWeekly => 'Semanal';

  @override
  String get periodDaily => 'Diário';

  @override
  String get netStatus => 'Estado Líquido';

  @override
  String get yearlyNetStatus => 'Estado Líquido Anual';

  @override
  String get monthlyNetStatus => 'Estado Líquido Mensal';

  @override
  String get weeklyNetStatus => 'Estado Líquido Semanal';

  @override
  String get dailyNetStatus => 'Estado Líquido Diário';

  @override
  String get upcomingPendingTransactions => 'Próximas Transações Pendentes';

  @override
  String get recentTransactions => 'Transações Recientes';

  @override
  String get futureIncome => 'Receita Futura';

  @override
  String get upcomingPayment => 'Próximo Pagamento';

  @override
  String get noTransactionsPeriod => 'Nenhuma transação neste período.';

  @override
  String get budgetPlanUpdated => 'Metas de orçamento atualizadas!';

  @override
  String get linkAccountTitle => 'Vincular Sua Conta';

  @override
  String get guestModeDesc =>
      'Você está no modo convidado. Torne sua conta permanente sem perder seus dados.';

  @override
  String get guestModeBottomSheetDesc =>
      'Você está no modo convidado. Selecione um método de login para criar uma conta permanente e não perder seus dados.';

  @override
  String get connectionOptions => 'Opções de Conexão';

  @override
  String get userRoleLabel => 'Usuário';

  @override
  String get anonymousSession => 'Sessão Anônima';

  @override
  String get notMemberOfFamilyYet => 'Ainda não está conectado a uma família';

  @override
  String get notMemberOfHomeYet => 'Ainda não está conectado a uma casa';

  @override
  String get noHomeSyncDesc =>
      'Crie uma casa ou entre em uma existente com um código de convite para sincronizar seus itens e listas de compras.';

  @override
  String get createHome => 'Criar Casa';

  @override
  String get enterCode => 'Digitar Código';

  @override
  String get createOrJoinHome => 'Criar ou Entrar em uma Casa';

  @override
  String get createNewHomeTitle => 'Criar Nova Casa / Família';

  @override
  String get createNewHomeDesc =>
      'Dê um nome à sua casa. Você pode criá-la gratuitamente assistindo a 1 anúncio curto.';

  @override
  String get homeNameLabel => 'Nome da Casa / Família';

  @override
  String get homeNameHint => 'Ex: Família Silva';

  @override
  String get homeNameRequired => 'O nome da casa é obrigatório.';

  @override
  String get roleInHomeLabel => 'Seu Papel na Casa';

  @override
  String get roleHouseOwner => '👑 Proprietário da Casa';

  @override
  String get roleMother => '👨‍👩‍👧 Mãe';

  @override
  String get roleFather => '👨‍👩‍👦 Pai';

  @override
  String get roleChild => '👶 Filho/a';

  @override
  String get roleRoommate => '🏠 Colega de Quarto';

  @override
  String get roleOtherResident => '🐾 Outro / Residente';

  @override
  String get noUpcomingExpirationsMessage =>
      'Nenhum produto com data de validade próxima. 👍';

  @override
  String get expirationProductItem => 'Produto com Data de Validade';

  @override
  String get expirationProductSubtitle =>
      'Rastrear alimentos/medicamentos na geladeira ou despensa';

  @override
  String get warrantyDocumentItem =>
      'Adicionar Documento / Arquivo de Garantia';

  @override
  String get warrantyDocumentSubtitle =>
      'Documentos de garantia de produtos e arquivos de eletrodomésticos';

  @override
  String get enterQuickExpense => 'Adicionar Despesa Rápida';

  @override
  String get amountLabel => 'Valor';

  @override
  String get amountRequired => 'Por favor, insira um valor';

  @override
  String get validAmountRequired => 'Por favor, insira um valor válido';

  @override
  String get shortDescriptionLabel => 'Descrição Curta';

  @override
  String get shortDescriptionHint => 'Ex: Café, Mercado, etc.';

  @override
  String get descriptionRequired => 'Insira uma descrição';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get addToPaymentSchedule => 'Adicionar à Agenda de Pagamentos';

  @override
  String get editPaymentSchedule => 'Editar Agenda de Pagamentos';

  @override
  String get billExpenseOption => 'Fatura / Despesa';

  @override
  String get incomeCollectionOption => 'Receita / Cobrança';

  @override
  String get scheduleTitleLabel => 'Título (Ex: Conta de Luz, Aluguel)';

  @override
  String get titleRequired => 'Por favor, insira um título';

  @override
  String get dateLabel => 'Data';

  @override
  String get bankAccountNameOptional =>
      'Banco Associado / Nome da Conta (Opcional)';

  @override
  String get markAsPaid => 'Marcar como Pago';

  @override
  String get repeatMonthly => 'Repetir Mensalmente';

  @override
  String get oneTimePaymentNotice => 'Pagamento único.';

  @override
  String get addToScheduleBtn => 'Adicionar à Agenda';

  @override
  String get addNewDocumentTitle => 'Adicionar Novo Documento / Arquivo';

  @override
  String get editDocumentTitle => 'Editar Documento';

  @override
  String get documentTitleLabel => 'Título do Documento';

  @override
  String get documentTitleHint => 'Ex: Escritura, Contrato de Aluguel';

  @override
  String get notesDescriptionLabel => 'Descrição / Notas';

  @override
  String get notesDescriptionHint => 'Ex: Guardado na 2ª gaveta do arquivo.';

  @override
  String get addFileImage => 'Adicionar Arquivo / Imagem';

  @override
  String get selectPhotoDocument => 'Selecionar Foto / Documento';

  @override
  String get saveDocumentBtn => 'Salvar Documento';

  @override
  String get addNewContactTitle => 'Adicionar Novo Contato / Serviço Útil';

  @override
  String get editContactTitle => 'Editar Número';

  @override
  String get namePersonLabel => 'Nome / Pessoa de Contato';

  @override
  String get namePersonHint => 'Ex: Encanador João, Administração do Prédio';

  @override
  String get titleCategoryLabel => 'Título / Categoria';

  @override
  String get titleCategoryHint => 'Ex: Encanamento, Eletricidade, Chaveiro';

  @override
  String get phoneNumberLabel => 'Número de Telefone';

  @override
  String get phoneNumberHint => 'Ex: +55 11 91234 5678';

  @override
  String get saveNumberBtn => 'Salvar Número';

  @override
  String get summary => 'Resumo';

  @override
  String get creditCardExpenses => 'Despesas com Cartão de Crédito';

  @override
  String get cashExpenses => 'Despesas em Dinheiro';

  @override
  String get quickExpenses => 'Despesas Rápidas';

  @override
  String get pleaseSelectDocumentOrPhoto =>
      'Por favor, selecione um documento ou foto.';

  @override
  String get editWarranty => 'Editar Registo de Garantia';

  @override
  String get productDeviceName => 'Nome do Produto / Dispositivo';

  @override
  String get productDeviceNameHint => 'ex: Frigorífico, Portátil...';

  @override
  String get brand => 'Marca';

  @override
  String get brandHint => 'ex: Samsung, Apple...';

  @override
  String get store => 'Loja de Compra';

  @override
  String get storeHint => 'ex: Fnac, Amazon...';

  @override
  String get purchaseDate => 'Data de Compra';

  @override
  String get warrantyEndDate => 'Data de Fim da Garantia';

  @override
  String get hasInvoice => 'Fatura / Documento Disponível';

  @override
  String get icon => 'Ícone';

  @override
  String get optionalNotes => 'Notas (Opcional)';

  @override
  String get optionalNotesHint => 'Informação adicional...';

  @override
  String get invoiceNumberOptional => 'Número da Fatura (Opcional)';

  @override
  String get invoiceNumberHint => 'ex: AMZ-2024-12345';

  @override
  String get changeInvoiceFile => 'Alterar Ficheiro da Fatura';

  @override
  String get uploadInvoiceFile => '📸 Carregar Imagem da Fatura / PDF';

  @override
  String get saveChanges => 'Guardar Alterações';

  @override
  String get productNameRequired => 'O nome do produto é obrigatório.';

  @override
  String get brandRequired => 'A marca é obrigatória.';

  @override
  String get storeRequired => 'O nome da loja é obrigatório.';

  @override
  String get selectPurchaseDateWarning =>
      'Por favor, selecione a data de compra.';

  @override
  String get selectWarrantyEndDateWarning =>
      'Por favor, selecione a data de fim da garantia.';

  @override
  String get selectDateHint => 'Selecionar Data';

  @override
  String get addNewHomeInfo => 'Adicionar Nova Informação da Casa';

  @override
  String get editHomeInfo => 'Editar Informação da Casa';

  @override
  String get categorySelection => 'Seleção de Categoria';

  @override
  String get guideTitle => 'Título do Guia';

  @override
  String get guideTitleHint =>
      'ex: Contrato do Gás, Válvula de Água, Palavra-passe Wi-Fi';

  @override
  String get importantValueLabel =>
      'Informação Importante / Valor (Clique para Copiar)';

  @override
  String get importantValueHint => 'ex: N.º Cliente: 123456, Pass: xyz';

  @override
  String get detailedNotesLabel => 'Descrição / Nota Detalhada';

  @override
  String get detailedNotesHint =>
      'ex: O contador fica no armário da varanda à direita.';

  @override
  String get updateInfoBtn => 'Atualizar Informação';

  @override
  String get categoryWifi => '📶 Wi-Fi e Rede';

  @override
  String get categoryInstallation => '⚡ Instalação e Serviços';

  @override
  String get categoryPasswords => '🔑 Palavras-passe e Códigos';

  @override
  String get categoryGeneralHome => 'ℹ️ Informação Geral da Casa';

  @override
  String get themeSelection => 'Seleção do Tema';

  @override
  String get themeSelectionSubtitle =>
      'Escolha a aparência da aplicação (Sistema / Claro / Escuro)';

  @override
  String get themeSystem => 'Sistema (Predefinido)';

  @override
  String get themeLight => 'Tema Claro';

  @override
  String get themeDark => 'Tema Escuro';

  @override
  String get editHomeNameTitle => 'Editar Nome da Casa';

  @override
  String get editHomeNameLabel => 'Nome da Casa';

  @override
  String get editHomeNameHint => 'ex: Casa Silva';

  @override
  String get homeNameUpdatedToast => 'Nome da casa atualizado com sucesso! 🏠';

  @override
  String get customRoleOption => '✏️ Função Personalizada...';

  @override
  String get customRoleHint => 'Escreva a função...';

  @override
  String get aboutDeveloper => 'Desenvolvedor: Samed Kalaycı';

  @override
  String get aboutCopyright =>
      '© 2026 Ev Asistanı. Todos os direitos reservados.';

  @override
  String get addShoppingItemSub =>
      'Mantimentos, limpeza e necessidades domésticas em falta';

  @override
  String get guestLoginSuccess => 'Sessão de convidado iniciada. 👋';

  @override
  String guestLoginFailed(String error) {
    return 'Falha no login de convidado: $error';
  }

  @override
  String get noUpcomingWarranties =>
      'Nenhum vencimento de garantia próximo. 👍';

  @override
  String get noUpcomingPayments => 'Nenhum pagamento próximo. 👍';

  @override
  String get editProduct => 'Editar produto';

  @override
  String get locationLabel => 'Localização';

  @override
  String get locationHint => 'Ex: Geladeira, Despensa...';

  @override
  String get locationRequired => 'Localização é obrigatória.';

  @override
  String get additionalNotesHint => 'Adicionar notas adicionais...';

  @override
  String get selectExpirationDateWarning =>
      'Por favor selecione a data de validade.';

  @override
  String get productNameExampleHint => 'Ex: Leite, Ovos...';

  @override
  String get selectDate => 'Selecionar data';

  @override
  String get signInBtn => 'Entrar';

  @override
  String get signInFailed => 'Falha ao entrar.';

  @override
  String get signUpBtn => 'Cadastrar';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get welcomeToApp => 'Bem-vindo ao Assistente de Casa';

  @override
  String get smartHomeTagline =>
      'Gerencie tudo em sua casa de forma inteligente';

  @override
  String get signInWithGoogle => 'Entrar com o Google';

  @override
  String get signInWithApple => 'Entrar com a Apple';

  @override
  String get tryAsGuest => 'Experimentar como convidado (Sem conta)';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String get forgotPasswordDesc =>
      'Insira seu e-mail. Enviaremos um link de redefinição de senha.';

  @override
  String get emailAddress => 'Endereço de e-mail';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get confirmPasswordLabel => 'Confirmar senha';

  @override
  String get confirmPasswordHint => 'Confirme sua senha';

  @override
  String get fullNameLabel => 'Nome completo';

  @override
  String get fullNameRequired => 'O nome completo é obrigatório.';

  @override
  String get passwordRequired => 'A senha é obrigatória.';

  @override
  String get confirmPasswordRequired => 'A confirmação de senha é obrigatória.';

  @override
  String get passwordsDoNotMatch => 'As senhas não coincidem.';

  @override
  String get emailRequired => 'O e-mail é obrigatório.';

  @override
  String get enterValidEmail => 'Por favor insira um e-mail válido.';

  @override
  String get passwordMinLength => 'A senha deve ter pelo menos 6 caracteres.';

  @override
  String get dontHaveAccount => 'Não tem uma conta?';

  @override
  String get alreadyHaveAccount => 'Já tem uma conta?';

  @override
  String get orDivider => 'ou';

  @override
  String get send => 'Enviar';

  @override
  String get passwordResetSent => 'Link de redefinição de senha enviado! 📧';

  @override
  String get googleLoginSuccess => 'Conectado com o Google. 👋';

  @override
  String get appleLoginSuccess => 'Conectado com a Apple. 👋';

  @override
  String get verificationEmailSent =>
      'Link de verificação enviado. Por favor verifique seu e-mail.';

  @override
  String get emailAlreadyInUse => 'Este e-mail já está em uso.';

  @override
  String get weakPassword =>
      'A senha é muito fraca. Use pelo menos 6 caracteres.';

  @override
  String get linkWithGoogle => 'Vincular com Google';

  @override
  String get linkWithApple => 'Vincular com Apple';

  @override
  String get linkWithEmail => 'Vincular com e-mail';

  @override
  String get connecting => 'Conectando...';

  @override
  String get emailHint => 'exemplo@gmail.com';

  @override
  String get guestUser => 'Convidado';

  @override
  String get deleteAccountConfirmDesc =>
      'Tem certeza de que deseja excluir sua conta e todos os seus dados pessoais? Esta ação não pode ser desfeita.';

  @override
  String get deleteAccountConfirmBtn => 'Sim, excluir';

  @override
  String get deleteAccountReauthNotice =>
      'Por razões de segurança, faça login novamente para excluir sua conta.';

  @override
  String get adFreeActiveTitle => 'Versão sem anúncios ativa ✨';

  @override
  String get adFreeActiveDesc =>
      'Os anúncios intersticiais foram removidos para toda a sua família. Aproveite!';

  @override
  String get activeBadge => 'ATIVO';

  @override
  String get buyAdFreeTitle => 'Obter versão sem anúncios';

  @override
  String get buyAdFreeDesc =>
      'Todos os recursos são gratuitos. Assine opcionalmente para remover anúncios intersticiais para toda a família.';

  @override
  String get monthlyYearlyFlexiblePlans => 'Planos flexíveis mensais e anuais';

  @override
  String get inspectAndBuyPlans => 'Ver planos e adquirir';

  @override
  String get adFreeTitle => 'Versão sem anúncios';

  @override
  String get adFreeHeaderSubtitle =>
      'Todos os recursos são gratuitos. A assinatura é opcional e remove os anúncios intersticiais para toda a sua família.';

  @override
  String get zeroAdsTitle => 'Uso Sem Anúncios';

  @override
  String get zeroAdsSubtitle => 'Gerencie sua casa sem anúncios intersticiais.';

  @override
  String get allFamilyIncludedTitle => 'Uma Assinatura para Toda a Família';

  @override
  String get allFamilyIncludedSubtitle =>
      'Todos os membros da família aproveitam o uso sem anúncios.';

  @override
  String get fasterPageTransitionsTitle => 'Transições de página mais rápidas';

  @override
  String get fasterPageTransitionsSubtitle =>
      'O aplicativo roda mais leve e rápido sem carregamento de anúncios.';

  @override
  String get annualPlanRecommended => 'Plano anual (Recomendado)';

  @override
  String get save30Percent => 'ECONOMIZE 30%';

  @override
  String get annualPlanSubprice => 'Melhor valor com pagamento anual';

  @override
  String get monthlyPlanTitle => 'Plano mensal';

  @override
  String get flexibleBadge => 'FLEXÍVEL';

  @override
  String get cancelAnytimeSubprice => 'Cancele facilmente a qualquer momento';

  @override
  String get switchToAnnualPlan => 'Mudar para o plano anual sem anúncios';

  @override
  String get switchToMonthlyPlan => 'Mudar para o plano mensal sem anúncios';

  @override
  String get cancelNoticeIos =>
      'Você pode cancelar a qualquer momento nas configurações da App Store / Apple ID.';

  @override
  String get cancelNoticeAndroid =>
      'Você pode cancelar a qualquer momento nas configurações da Google Play Store.';

  @override
  String get termsOfUseEula => 'Termos de uso (EULA)';

  @override
  String get adFreeActivatedToast =>
      '🎉 Assinatura sem anúncios ativada para toda a sua família!';

  @override
  String get purchasesRestoredToast => '🎉 Compras restauradas com sucesso!';

  @override
  String get signOutAnonymousTitle => 'Sair da conta de convidado';

  @override
  String get signOutAnonymousDesc =>
      'Todos os seus dados e o acesso familiar serão perdidos. Tem certeza de que deseja sair sem vincular sua conta?';

  @override
  String get signOutConfirmDesc =>
      'Tem certeza de que deseja sair da sua conta?';

  @override
  String get linkAccountBtn => 'Vincular conta';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingNext => 'Avançar';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingTitle1 => 'Seu Assistente Doméstico Digital';

  @override
  String get onboardingDesc1 =>
      'Gerencie facilmente a organização da sua casa, necessidades diárias e família sob um mesmo teto seguro.';

  @override
  String get onboardingTitle2 => 'Garantias e Documentos Seguros';

  @override
  String get onboardingDesc2 =>
      'Guarde suas garantias, notas fiscais e documentos importantes no seu cofre digital; nunca perca os prazos.';

  @override
  String get onboardingTitle3 => 'Orçamento Inteligente & Menos Desperdício';

  @override
  String get onboardingDesc3 =>
      'Acompanhe receitas e despesas em tempo real e monitore as datas de validade para evitar desperdícios.';

  @override
  String get onboardingTitle4 => 'Lista de Compras Compartilhada';

  @override
  String get onboardingDesc4 =>
      'Organize todas as necessidades da casa em uma lista compartilhada com sua família em tempo real.';

  @override
  String get manage => 'Gerenciar';

  @override
  String get onboardingChip1A => 'Gestão Familiar';

  @override
  String get onboardingChip1B => 'Sincronização ao Vivo';

  @override
  String get onboardingChip2A => 'Cofre Digital';

  @override
  String get onboardingChip2B => 'Alertas de Garantia';

  @override
  String get onboardingChip3A => 'Receitas / Despesas';

  @override
  String get onboardingChip3B => 'Validade & Zero Desperdício';

  @override
  String get onboardingChip4A => 'Lista Compartilhada';

  @override
  String get onboardingChip4B => 'Sincronização Instantânea';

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
