import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/user_model.dart';
import '../../../shared/widgets/user_avatar.dart';
import 'quick_add_expense_bottom_sheet.dart';
import '../../profile/providers/family_provider.dart';
import '../models/finance_item_model.dart';
import '../providers/finance_provider.dart';
import 'finance_pie_chart.dart';
import '../screens/category_budgets_screen.dart';
import '../../../core/providers/currency_provider.dart';
import '../../../core/utils/l10n_helper.dart';

// Kredi kartı için mavi-gri renk sabiti
const _kKrediKartiColor = Color(0xFF607D8B); // blue-grey

class HouseholdWalletView extends ConsumerStatefulWidget {
  final List<FinanceItemModel> monthItems;

  const HouseholdWalletView({super.key, required this.monthItems});

  @override
  ConsumerState<HouseholdWalletView> createState() => _HouseholdWalletViewState();
}

class _HouseholdWalletViewState extends ConsumerState<HouseholdWalletView> {
  String _selectedFilter = 'Tümü';

  String _formatCurrency(double amount, String symbol) {
    final isNegative = amount < 0;
    final absAmount = amount.abs().toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < absAmount.length; i++) {
      if (i > 0 && (absAmount.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(absAmount[i]);
    }
    return '${isNegative ? '-' : ''}$symbol${buffer.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    
    final currencySymbol = ref.watch(currencySymbolProvider);
    final selectedMonth = ref.watch(selectedMonthProvider);
    final monthlyFreeBudget = ref.watch(monthlyFreeBudgetProvider);

    final walletItems = widget.monthItems.where((i) {
      if (!i.isWalletExpense) return false;
      if (i.dueDate == null) return true;
      return i.dueDate!.year == selectedMonth.year && i.dueDate!.month == selectedMonth.month;
    }).toList();

    // Sadece nakit harcamalar listeye giriyor (kredi kartı ayrı gösteriliyor)
    final expenses = walletItems.where((i) =>
        i.type == FinanceType.expense && i.odemeYontemi == OdemeYontemi.nakit).toList();
    expenses.sort((a, b) {
      final dateA = a.dueDate ?? a.createdAt ?? DateTime(2000);
      final dateB = b.dueDate ?? b.createdAt ?? DateTime(2000);
      return dateB.compareTo(dateA);
    });

    final totalWalletExpense = expenses.fold(0.0, (sum, item) => sum + item.amount);

    // Kredi kartı harcamaları (bu ay ait_oldugu_ay alanına gore)
    final creditCardItems = widget.monthItems.where((i) =>
        i.isWalletExpense &&
        i.type == FinanceType.expense &&
        i.odemeYontemi == OdemeYontemi.krediKarti &&
        i.aitOlduguAy != null &&
        i.aitOlduguAy!.year == selectedMonth.year &&
        i.aitOlduguAy!.month == selectedMonth.month).toList();
    final totalCreditCardExpense = creditCardItems.fold(0.0, (sum, i) => sum + i.amount);

    // Tüm harcamalar listesi (nakit + kredi kartı) filtre için
    final allExpenses = walletItems.where((i) => i.type == FinanceType.expense).toList();
    allExpenses.sort((a, b) {
      final dateA = a.dueDate ?? a.createdAt ?? DateTime(2000);
      final dateB = b.dueDate ?? b.createdAt ?? DateTime(2000);
      return dateB.compareTo(dateA);
    });

    final filteredExpenses = allExpenses.where((e) {
      if (_selectedFilter == 'Tümü') return true;
      if (e.odemeYontemi == OdemeYontemi.krediKarti) return _selectedFilter == 'Kredi Kartı';
      return _selectedFilter == 'Nakit';
    }).toList();

    filteredExpenses.sort((a, b) {
      final dateA = a.dueDate ?? a.createdAt ?? DateTime(2000);
      final dateB = b.dueDate ?? b.createdAt ?? DateTime(2000);
      return dateB.compareTo(dateA);
    });

    return SingleChildScrollView(
      padding: const EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.md,
        bottom: AppSpacing.xxl + 32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── 1. Serbest Bütçe Kartı & Planla Butonu ─────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B3D2F), Color(0xFF10281F)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: AppRadius.borderXl,
              boxShadow: AppShadows.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.monthlyFreeBudget,
                  style: AppTypography.labelMedium.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _formatCurrency(monthlyFreeBudget, currencySymbol),
                  style: AppTypography.displayMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryBudgetsScreen(),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.15),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.borderFull,
                            side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                          ),
                        ),
                        icon: const Icon(Icons.track_changes_rounded, size: 20),
                        label: Text(l10n.planBudget, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => QuickAddExpenseBottomSheet.show(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE4E1),
                          foregroundColor: const Color(0xFFD32F2F),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                          shape: const RoundedRectangleBorder(borderRadius: AppRadius.borderFull),
                        ),
                        icon: const Icon(Icons.flash_on_rounded, size: 20, color: Colors.orange),
                        label: Text(l10n.quickAddExpense, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ── 1b. Kredi Kartı Bilgi Kutusu (sıfırsa gizle) ───────────────────
          if (totalCreditCardExpense > 0)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2635),
                borderRadius: AppRadius.borderLg,
                border: Border.all(color: _kKrediKartiColor.withValues(alpha: 0.35)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.credit_card_rounded, color: _kKrediKartiColor, size: 22),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bu Ay Kredi Kartıyla Harcanan',
                          style: AppTypography.labelMedium.copyWith(
                            color: Colors.blueGrey[300],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatCurrency(totalCreditCardExpense, currencySymbol),
                          style: AppTypography.titleMedium.copyWith(
                            color: Colors.blueGrey[100],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Gelecek ay ekstrene yansıyacak',
                          style: AppTypography.labelSmall.copyWith(
                            color: Colors.blueGrey[400],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: AppSpacing.xxl),

          // ── 2. Kategori Dağılımı (Pasta Grafik) ─────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: AppRadius.borderXl,
              border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: const ExpensePieChartSummary(),
          ),

          const SizedBox(height: AppSpacing.xl),

          // ── 3. Bireysel Harcamalar ──────────────────────────────────
          Text(
            l10n.personalExpenses,
            style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.md),
          if (expenses.isEmpty && creditCardItems.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child: Center(
                child: Text(
                  l10n.noExpensesPeriod,
                  style: AppTypography.bodyMedium.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
            )
          else
            _buildUserExpenseCards(context, ref, allExpenses, totalWalletExpense + totalCreditCardExpense),

          const SizedBox(height: AppSpacing.lg),

          // ── 3b. Minimal Toplam Gider Metni ────────────────────
          RichText(
            text: TextSpan(
              style: AppTypography.bodyLarge.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              children: [
                TextSpan(text: '${l10n.totalMonthlyExpenseLabel}: '),
                TextSpan(
                  text: _formatCurrency(totalWalletExpense, currencySymbol),
                  style: const TextStyle(
                    color: Color(0xFFD32F2F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // ── 4. Kompakt Anlık Harcama Akışı ──────────────────────────────────
          Text(
            l10n.expenseHistory,
            style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.md),
          
          // Filtreleme Seçenekleri
          SegmentedButton<String>(
            segments: [
              ButtonSegment<String>(
                value: 'Tümü',
                label: Text(l10n.statusAll),
                icon: const Icon(Icons.all_inclusive_rounded, size: 16),
              ),
              ButtonSegment<String>(
                value: 'Nakit',
                label: Text(l10n.cash),
                icon: const Icon(Icons.payments_outlined, size: 16),
              ),
              ButtonSegment<String>(
                value: 'Kredi Kartı',
                label: Text(l10n.creditCard),
                icon: const Icon(Icons.credit_card_rounded, size: 16),
              ),
            ],
            selected: {_selectedFilter},
            onSelectionChanged: (newSelection) {
              setState(() {
                _selectedFilter = newSelection.first;
              });
            },
            style: SegmentedButton.styleFrom(
              selectedForegroundColor: colorScheme.onPrimary,
              selectedBackgroundColor: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          if (filteredExpenses.isEmpty)
            Text(l10n.noRecordsFound, style: AppTypography.bodySmall)
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredExpenses.length,
              separatorBuilder: (context, i) => Divider(height: 1, color: colorScheme.outlineVariant.withValues(alpha: 0.2)),
              itemBuilder: (context, index) {
                final expense = filteredExpenses[index];
                return _buildCompactExpenseTile(context, ref, expense, colorScheme);
              },
            ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildUserExpenseCards(BuildContext context, WidgetRef ref, List<FinanceItemModel> expenses, double totalExpense) {
    final membersAsync = ref.watch(familyMembersProvider);
    final members = membersAsync.valueOrNull ?? [];
    if (members.isEmpty) return const SizedBox.shrink();

    // Üyelere göre harcamaları topla
    final userExpenses = <String, double>{};
    for (var expense in expenses) {
      userExpenses[expense.createdBy] = (userExpenses[expense.createdBy] ?? 0.0) + expense.amount;
    }

    final l10n = AppLocalizations.of(context)!;
    List<Map<String, dynamic>> userData = [];
    userExpenses.forEach((uid, amount) {
      final user = members.firstWhere((m) => m.uid == uid, orElse: () => UserModel(uid: uid, name: l10n.unknown, email: ''));
      final name = user.displayName.isNotEmpty ? user.displayName.split(' ').first : l10n.unknown;
      userData.add({
        'uid': uid,
        'name': name,
        'amount': amount,
        'user': user,
      });
    });

    // Büyükten küçüğe sırala
    userData.sort((a, b) => (b['amount'] as double).compareTo(a['amount'] as double));

    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: userData.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, index) {
          final data = userData[index];
          final user = data['user'] as UserModel?;
          return Container(
            width: 100,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: AppRadius.borderLg,
              border: Border.all(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UserAvatar(
                  user: user,
                  radius: 24,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  data['name'] as String,
                  style: AppTypography.bodySmall.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _formatCurrency(data['amount'] as double, ref.read(currencySymbolProvider)),
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCompactExpenseTile(BuildContext context, WidgetRef ref, FinanceItemModel item, ColorScheme colorScheme) {
    final l10n = AppLocalizations.of(context)!;
    final membersAsync = ref.watch(familyMembersProvider);
    final members = membersAsync.valueOrNull ?? [];
    final user = members.firstWhere(
      (m) => m.uid == item.createdBy,
      orElse: () => UserModel(uid: '', name: l10n.unknown, email: ''),
    );
    final userName = user.displayName.isNotEmpty == true ? user.displayName.split(' ').first : l10n.unknown;
    final isKK = item.isKrediKarti;
    final tileColor = isKK ? _kKrediKartiColor : AppColors.error;

    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        color: AppColors.error,
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white, size: 20),
      ),
      confirmDismiss: (_) async {
        if (isKK && item.isTaksitli) {
          // Taksitli harcamada onay iste
          return await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Taksit Silinsin mi?'),
              content: Text(
                'Bu harcama ${item.taksitSayisi} taksitli. Tüm ${item.taksitSayisi} taksit kaydı silinecek. Onayliyor musunuz?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('V azgeç'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                  child: const Text('Hepsini Sil', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ) ?? false;
        }
        return true;
      },
      onDismissed: (_) {
        final repo = ref.read(financeRepositoryProvider);
        if (isKK && item.isTaksitli) {
          repo.deleteInstallmentGroup(item.familyId, item.id, item.parentExpenseId);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${item.title} - ${item.taksitSayisi} taksit silindi.')),
          );
        } else {
          repo.deleteFinanceItem(item.familyId, item.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${item.title} ${l10n.deleted}.')),
          );
        }
      },
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm).copyWith(right: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isKK
                        ? _kKrediKartiColor.withValues(alpha: 0.15)
                        : (item.customCategoryName != null && item.customCategoryName!.isNotEmpty
                            ? colorScheme.secondaryContainer.withValues(alpha: 0.3)
                            : colorScheme.errorContainer.withValues(alpha: 0.3)),
                    borderRadius: AppRadius.borderSm,
                  ),
                  child: Icon(
                    isKK
                        ? Icons.credit_card_rounded
                        : (item.customCategoryName != null && item.customCategoryName!.isNotEmpty
                            ? Icons.star_outline_rounded
                            : item.category.icon),
                    size: 16,
                    color: isKK
                        ? _kKrediKartiColor
                        : (item.customCategoryName != null && item.customCategoryName!.isNotEmpty
                            ? colorScheme.secondary
                            : AppColors.error),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.customCategoryName ?? item.category.localizedName(context),
                              style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isKK) ...[
                            const SizedBox(width: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: _kKrediKartiColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: _kKrediKartiColor.withValues(alpha: 0.4)),
                              ),
                              child: Text(
                                item.isTaksitli ? '${item.taksitNo}/${item.taksitSayisi}' : 'KK',
                                style: AppTypography.labelSmall.copyWith(
                                  color: _kKrediKartiColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        '$userName • ${item.accountName ?? l10n.cash}',
                        style: AppTypography.labelSmall.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                      if (item.title.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          item.title,
                          style: AppTypography.labelSmall.copyWith(
                            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                            fontStyle: FontStyle.italic,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                Text(
                  '-${_formatCurrency(item.amount, ref.read(currencySymbolProvider))}',
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 4,
            bottom: 4,
            child: Container(
              width: 3,
              decoration: BoxDecoration(
                color: tileColor,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
