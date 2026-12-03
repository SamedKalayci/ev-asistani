import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../core/providers/currency_provider.dart';
import '../../../core/utils/l10n_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../models/finance_item_model.dart';
import '../providers/finance_provider.dart';
import '../providers/quick_notes_provider.dart';
import 'quick_notes_autocomplete.dart';
import '../providers/budget_provider.dart';

class QuickAddExpenseBottomSheet extends ConsumerStatefulWidget {
  const QuickAddExpenseBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const QuickAddExpenseBottomSheet(),
    );
  }

  @override
  ConsumerState<QuickAddExpenseBottomSheet> createState() => _QuickAddExpenseBottomSheetState();
}

class _QuickAddExpenseBottomSheetState extends ConsumerState<QuickAddExpenseBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _titleController = TextEditingController();
  final _accountController = TextEditingController();
  final _creditCardNoteController = TextEditingController();
  String _selectedCategoryKey = FinanceCategory.kitchenGrocery.name;
  OdemeYontemi _odemeYontemi = OdemeYontemi.nakit;
  int _taksitSayisi = 1; // 1 = peşin
  bool _isLoading = false;

  static const List<int> _taksitSecenekleri = [1, 2, 3, 6, 9, 12];

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _accountController.dispose();
    _creditCardNoteController.dispose();
    super.dispose();
  }

  Future<void> _saveExpense() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final familyId = ref.read(activeFamilyIdProvider);
    final user = ref.read(userProvider).valueOrNull;

    if (familyId.isEmpty || user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.familyOrUserMissingError)),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final amount = double.tryParse(_amountController.text.replaceAll(',', '.')) ?? 0.0;

      final systemCat = FinanceCategory.values.where((c) => c.name == _selectedCategoryKey).firstOrNull;
      final category = systemCat ?? FinanceCategory.other;
      final customCategoryName = systemCat == null ? _selectedCategoryKey : null;

      final expense = FinanceItemModel(
        id: '',
        familyId: familyId,
        title: _titleController.text.trim(),
        amount: amount,
        type: FinanceType.expense,
        category: category,
        customCategoryName: customCategoryName,
        accountName: _odemeYontemi == OdemeYontemi.nakit
            ? (_accountController.text.trim().isEmpty ? 'Nakit' : _accountController.text.trim())
            : (_creditCardNoteController.text.trim().isEmpty
                ? 'Kredi Kartı'
                : _creditCardNoteController.text.trim()),
        isPaid: true,
        dueDate: DateTime.now(),
        isRecurring: false,
        isWalletExpense: true,
        createdBy: user.uid,
        odemeYontemi: _odemeYontemi,
        taksitSayisi: _odemeYontemi == OdemeYontemi.krediKarti ? _taksitSayisi : 1,
        taksitNo: 1,
      );

      final repo = ref.read(financeRepositoryProvider);

      if (_odemeYontemi == OdemeYontemi.krediKarti) {
        await repo.addCreditCardExpenseWithInstallments(familyId, expense, _taksitSayisi);
      } else {
        await repo.addFinanceItem(familyId, expense);
      }

      // Açıklamayı hazır şablonlara kaydet (boş değilse)
      final note = _titleController.text.trim();
      if (note.isNotEmpty) {
        addQuickNote(familyId, note, category).ignore();
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _odemeYontemi == OdemeYontemi.krediKarti && _taksitSayisi > 1
                  ? l10n.savedInstallmentsToast(_taksitSayisi)
                  : l10n.expenseAddedToast,
            ),
            backgroundColor: AppColors.primary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorWithDetails(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final currencySymbol = ref.watch(currencySymbolProvider);
    final l10n = AppLocalizations.of(context)!;
    final isKrediKarti = _odemeYontemi == OdemeYontemi.krediKarti;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: AppRadius.borderTopXl,
        boxShadow: AppShadows.lg,
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xl + bottomInset,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                    borderRadius: AppRadius.borderFull,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer.withValues(alpha: 0.5),
                      borderRadius: AppRadius.borderMd,
                    ),
                    child: const Icon(Icons.flash_on_rounded, color: AppColors.error),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Text(
                    l10n.enterQuickExpense,
                    style: AppTypography.headlineSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: '${l10n.amountLabel} ($currencySymbol)',
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                prefixIcon: Center(
                  widthFactor: 1.0,
                  child: Text(
                    currencySymbol,
                    style: AppTypography.titleMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return l10n.amountRequired;
                  if (double.tryParse(v.replaceAll(',', '.')) == null) return l10n.validAmountRequired;
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              QuickNotesAutocomplete(
                controller: _titleController,
                label: l10n.shortDescriptionLabel,
                hintText: l10n.shortDescriptionHint,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.descriptionRequired : null,
                onNoteSelected: (note) {
                  setState(() {
                    _selectedCategoryKey = note.category.name;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Consumer(
                builder: (context, ref, child) {
                  final budgetsAsync = ref.watch(budgetsProvider);
                  final currentBudgets = budgetsAsync.valueOrNull ?? [];
                  final customCategoryNames = currentBudgets
                      .where((b) => b.customName != null && b.customName!.isNotEmpty)
                      .map((b) => b.customName!)
                      .toSet()
                      .toList();

                  final allOptions = [
                    ...FinanceCategory.walletCategories.map((c) => c.name),
                    ...customCategoryNames,
                  ];
                  final value = allOptions.contains(_selectedCategoryKey)
                      ? _selectedCategoryKey
                      : FinanceCategory.kitchenGrocery.name;

                  return DropdownButtonFormField<String>(
                    value: value,
                    decoration: InputDecoration(
                      labelText: l10n.categoryLabel,
                      border: const OutlineInputBorder(borderRadius: AppRadius.borderMd),
                      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    ),
                    items: [
                      ...FinanceCategory.walletCategories.map((cat) {
                        return DropdownMenuItem<String>(
                          value: cat.name,
                          child: Row(
                            children: [
                              Icon(cat.icon, size: 18, color: colorScheme.onSurfaceVariant),
                              const SizedBox(width: AppSpacing.sm),
                              Text(cat.localizedName(context), style: AppTypography.bodyMedium),
                            ],
                          ),
                        );
                      }),
                      ...customCategoryNames.map((name) {
                        return DropdownMenuItem<String>(
                          value: name,
                          child: Row(
                            children: [
                              Icon(Icons.star_outline_rounded, size: 18, color: colorScheme.secondary),
                              const SizedBox(width: AppSpacing.sm),
                              Text(name, style: AppTypography.bodyMedium),
                            ],
                          ),
                        );
                      }),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedCategoryKey = val;
                        });
                      }
                    },
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),

              // ── Ödeme Türü Seçici ──────────────────────────────────────────
              Text(
                '${l10n.paymentType} *',
                style: AppTypography.labelMedium.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              SegmentedButton<OdemeYontemi>(
                segments: [
                  ButtonSegment<OdemeYontemi>(
                    value: OdemeYontemi.nakit,
                    icon: const Icon(Icons.payments_outlined, size: 16),
                    label: Text(l10n.cash),
                  ),
                  ButtonSegment<OdemeYontemi>(
                    value: OdemeYontemi.krediKarti,
                    icon: const Icon(Icons.credit_card_rounded, size: 16),
                    label: Text(l10n.creditCard),
                  ),
                ],
                selected: {_odemeYontemi},
                onSelectionChanged: (val) {
                  setState(() {
                    _odemeYontemi = val.first;
                    if (_odemeYontemi == OdemeYontemi.nakit) {
                      _taksitSayisi = 1;
                    }
                  });
                },
                style: SegmentedButton.styleFrom(
                  selectedForegroundColor: colorScheme.onPrimary,
                  selectedBackgroundColor: colorScheme.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // ── Animasyonlu alan: Nakit → Hesap, Kredi Kartı → Taksit ──────
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SizeTransition(sizeFactor: animation, child: child),
                ),
                child: isKrediKarti
                    ? _buildTaksitSecici(colorScheme, l10n)
                    : _buildHesapAlani(l10n),
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                text: l10n.save,
                onPressed: _isLoading ? null : _saveExpense,
                isLoading: _isLoading,
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHesapAlani(AppLocalizations l10n) {
    return AppTextField(
      key: const ValueKey('hesap_field'),
      label: l10n.accountCreditCard,
      controller: _accountController,
      hintText: l10n.accountCreditCardHint,
    );
  }

  Widget _buildTaksitSecici(ColorScheme colorScheme, AppLocalizations l10n) {
    return Column(
      key: const ValueKey('taksit_secici'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bilgi notu
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2635),
            borderRadius: AppRadius.borderMd,
            border: Border.all(color: Colors.blueGrey.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              const Icon(Icons.info_outline_rounded, size: 16, color: Colors.blueGrey),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.creditCardNoFreeBudgetNote,
                  style: AppTypography.labelSmall.copyWith(color: Colors.blueGrey[200]),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.installmentCountLabel,
          style: AppTypography.labelMedium.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          children: _taksitSecenekleri.map((taksit) {
            final isSelected = _taksitSayisi == taksit;
            final label = taksit == 1 ? l10n.singlePaymentLabel : l10n.installmentsCountOption(taksit);
            return ChoiceChip(
              label: Text(label),
              selected: isSelected,
              onSelected: (_) => setState(() => _taksitSayisi = taksit),
              selectedColor: colorScheme.primary,
              labelStyle: AppTypography.labelMedium.copyWith(
                color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              shape: const StadiumBorder(),
              showCheckmark: false,
            );
          }).toList(),
        ),
        if (_taksitSayisi > 1) ...[
          const SizedBox(height: AppSpacing.xs),
          Builder(
            builder: (context) {
              final amount = double.tryParse(_amountController.text.replaceAll(',', '.')) ?? 0.0;
              final currencySymbol = ref.read(currencySymbolProvider);
              if (amount > 0) {
                final aylikTutar = (amount / _taksitSayisi).toStringAsFixed(2);
                return Text(
                  l10n.monthlyInstallmentBreakdown(_taksitSayisi, aylikTutar, currencySymbol),
                  style: AppTypography.labelSmall.copyWith(color: colorScheme.primary),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        // Opsiyonel kart notu
        TextField(
          controller: _creditCardNoteController,
          decoration: InputDecoration(
            labelText: l10n.cardNoteOptionalLabel,
            hintText: l10n.cardNoteHint,
            prefixIcon: const Icon(Icons.credit_card_outlined, size: 18),
            border: const OutlineInputBorder(borderRadius: AppRadius.borderMd),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
          ),
        ),
      ],
    );
  }
}
