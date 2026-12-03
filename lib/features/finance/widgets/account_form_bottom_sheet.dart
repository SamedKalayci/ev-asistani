import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../models/account_model.dart';
import '../providers/finance_provider.dart';

class AccountFormBottomSheet extends ConsumerStatefulWidget {
  final AccountModel? accountToEdit;

  const AccountFormBottomSheet({super.key, this.accountToEdit});

  static Future<void> show(BuildContext context, {AccountModel? accountToEdit}) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => AccountFormBottomSheet(accountToEdit: accountToEdit),
      ),
    );
  }

  @override
  ConsumerState<AccountFormBottomSheet> createState() => _AccountFormBottomSheetState();
}

class _AccountFormBottomSheetState extends ConsumerState<AccountFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _balanceController;
  late TextEditingController _bankNameController;
  late TextEditingController _cutoffDayController;
  late TextEditingController _limitController;

  AccountType _selectedType = AccountType.cash;
  String? _personType; // 'credit' or 'debt' for debtCredit
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final acc = widget.accountToEdit;
    _titleController = TextEditingController(text: acc?.title ?? '');
    _balanceController = TextEditingController(text: acc != null ? acc.balance.toStringAsFixed(0) : '');
    _bankNameController = TextEditingController(text: acc?.bankName ?? '');
    _cutoffDayController = TextEditingController(text: acc?.cutoffDay ?? '');
    _limitController = TextEditingController(text: acc?.limit != null ? acc!.limit!.toStringAsFixed(0) : '');

    if (acc != null) {
      _selectedType = acc.type;
      _personType = acc.personType;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _balanceController.dispose();
    _bankNameController.dispose();
    _cutoffDayController.dispose();
    _limitController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    if (_selectedType == AccountType.debtCredit && _personType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.selectDebtOrCreditWarning)),
      );
      return;
    }

    final familyId = ref.read(activeFamilyIdProvider);
    final user = ref.read(userProvider).valueOrNull;

    if (familyId.isEmpty || user == null) return;

    setState(() => _isLoading = true);

    try {
      final repo = ref.read(financeRepositoryProvider);
      final balance = double.tryParse(_balanceController.text.replaceAll(',', '.')) ?? 0;
      final limit = _limitController.text.isNotEmpty ? double.tryParse(_limitController.text.replaceAll(',', '.')) : null;

      final isEditing = widget.accountToEdit != null;

      if (isEditing) {
        await repo.updateAccount(familyId, widget.accountToEdit!.id, {
          'title': _titleController.text.trim(),
          'type': _selectedType.name,
          'balance': balance,
          'bankName': _selectedType == AccountType.bank || _selectedType == AccountType.creditCard ? _bankNameController.text.trim() : null,
          'cutoffDay': _selectedType == AccountType.creditCard ? _cutoffDayController.text.trim() : null,
          'limit': limit,
          'personType': _selectedType == AccountType.debtCredit ? _personType : null,
        });
      } else {
        final account = AccountModel(
          id: '',
          familyId: familyId,
          title: _titleController.text.trim(),
          type: _selectedType,
          balance: balance,
          bankName: _selectedType == AccountType.bank || _selectedType == AccountType.creditCard ? _bankNameController.text.trim() : null,
          cutoffDay: _selectedType == AccountType.creditCard ? _cutoffDayController.text.trim() : null,
          limit: limit,
          personType: _selectedType == AccountType.debtCredit ? _personType : null,
          createdBy: user.uid,
        );
        await repo.addAccount(familyId, account);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.errorWithDetails(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteAccount() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccountTitle),
        content: Text(l10n.deleteAccountItemConfirm(widget.accountToEdit?.title ?? '')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final familyId = ref.read(activeFamilyIdProvider);
    if (familyId.isEmpty || widget.accountToEdit == null) return;

    setState(() => _isLoading = true);

    try {
      await ref.read(financeRepositoryProvider).deleteAccount(familyId, widget.accountToEdit!.id);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.errorWithDetails(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          widget.accountToEdit != null
              ? l10n.editAccountTitle
              : l10n.addNewAccountTitle,
          style: AppTypography.titleLarge.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
            vertical: AppSpacing.lg,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Tür Seçimi
                Text(l10n.accountTypeLabel, style: AppTypography.labelMedium),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.sm,
                  children: AccountType.values.map((type) {
                    final isSelected = _selectedType == type;
                    return ChoiceChip(
                      label: Text(type.getLocalizedLabel(l10n)),
                      selected: isSelected,
                      onSelected: (val) {
                        if (val) setState(() => _selectedType = type);
                      },
                      selectedColor: colorScheme.primaryContainer,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurface,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppSpacing.lg),

                AppTextField(
                  controller: _titleController,
                  label: l10n.accountNameLabel,
                  validator: (val) =>
                      val == null || val.isEmpty ? l10n.requiredField : null,
                ),
                const SizedBox(height: AppSpacing.md),

                AppTextField(
                  controller: _balanceController,
                  label: l10n.balanceAmountLabel,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  validator: (val) =>
                      val == null || val.isEmpty ? l10n.requiredField : null,
                ),
                const SizedBox(height: AppSpacing.md),

                if (_selectedType == AccountType.bank ||
                    _selectedType == AccountType.creditCard) ...[
                  AppTextField(
                    controller: _bankNameController,
                    label: l10n.bankNameOptionalLabel,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                if (_selectedType == AccountType.creditCard) ...[
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _limitController,
                          label: l10n.limitLabel,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppTextField(
                          controller: _cutoffDayController,
                          label: l10n.cutoffDayLabel,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                if (_selectedType == AccountType.debtCredit) ...[
                  Text(l10n.personTypeLabel, style: AppTypography.labelMedium),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(l10n.creditorOption),
                          value: 'credit',
                          groupValue: _personType,
                          onChanged: (v) => setState(() => _personType = v),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(l10n.debtorOption),
                          value: 'debt',
                          groupValue: _personType,
                          onChanged: (v) => setState(() => _personType = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  onPressed: _isLoading ? () {} : _submit,
                  text: widget.accountToEdit != null
                      ? l10n.updateAccountBtn
                      : l10n.saveAccountBtn,
                  isLoading: _isLoading,
                ),
                if (widget.accountToEdit != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  TextButton.icon(
                    onPressed: _isLoading ? null : _deleteAccount,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.error,
                    ),
                    label: Text(
                      l10n.deleteAccountTitle,
                      style: const TextStyle(
                        color: AppColors.error,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
