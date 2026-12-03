import 'dart:ui';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../l10n/app_localizations.dart';
import '../models/finance_item_model.dart';

/// 👑 PRO kullanıcılar için PDF Finans & Nakit Akış Raporu Oluşturucu Servis.
class FinancePdfService {
  static String _localizedCategory(FinanceCategory category, AppLocalizations l10n) {
    switch (category) {
      case FinanceCategory.diningOut:
        return l10n.categoryDiningOut;
      case FinanceCategory.kitchenGrocery:
      case FinanceCategory.food:
      case FinanceCategory.grocery:
        return l10n.categoryKitchenGrocery;
      case FinanceCategory.homeBills:
      case FinanceCategory.home:
      case FinanceCategory.rent:
      case FinanceCategory.bill:
        return l10n.categoryHomeBills;
      case FinanceCategory.shoppingPersonal:
      case FinanceCategory.shopping:
      case FinanceCategory.health:
        return l10n.categoryShoppingPersonal;
      case FinanceCategory.transport:
        return l10n.categoryTransport;
      case FinanceCategory.entertainmentSubscriptions:
      case FinanceCategory.entertainment:
      case FinanceCategory.subscription:
      case FinanceCategory.pet:
        return l10n.categoryEntertainmentSubscriptions;
      case FinanceCategory.other:
      case FinanceCategory.general:
        return l10n.categoryOther;
      case FinanceCategory.walletTotal:
        return l10n.householdWalletTab;
    }
  }

  static Future<void> generateAndPrintReport({
    required List<FinanceItemModel> items,
    required double totalIncome,
    required double totalExpenses,
    required double netCashFlow,
    AppLocalizations? l10n,
    String currencySymbol = '₺',
  }) async {
    final loc = l10n ?? lookupAppLocalizations(const Locale('en'));
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Üst Başlık & Tarih
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    loc.pdfReportTitle,
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    DateTime.now().toString().split(' ').first,
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 16),

            // Özet Paneli
            pw.Container(
              padding: const pw.EdgeInsets.all(12),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
                children: [
                  pw.Column(
                    children: [
                      pw.Text(loc.totalIncome, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text('+$currencySymbol ${totalIncome.toStringAsFixed(0)}', style: const pw.TextStyle(color: PdfColors.green700)),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Text(loc.totalExpense, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text('-$currencySymbol ${totalExpenses.toStringAsFixed(0)}', style: const pw.TextStyle(color: PdfColors.red700)),
                    ],
                  ),
                  pw.Column(
                    children: [
                      pw.Text(loc.monthlyFreeBudget, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        '$currencySymbol ${netCashFlow.toStringAsFixed(0)}',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: netCashFlow >= 0 ? PdfColors.green800 : PdfColors.red800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 24),

            // Detay Tablosu
            pw.Text(
              loc.pdfTransactionDetailsHeader(items.length),
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),

            pw.TableHelper.fromTextArray(
              headers: [
                loc.pdfColTitle,
                loc.pdfColType,
                loc.pdfColCategory,
                loc.pdfColAmount,
                loc.pdfColStatus,
                loc.pdfColDate,
              ],
              data: items.map((item) {
                return [
                  item.title,
                  item.type == FinanceType.income ? loc.incomeLabel : loc.expenseLabel,
                  _localizedCategory(item.category, loc),
                  '$currencySymbol ${item.amount.toStringAsFixed(0)}',
                  item.isPaid ? loc.pdfStatusPaid : loc.pdfStatusPending,
                  item.formattedDueDate,
                ];
              }).toList(),
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.blue800),
              cellHeight: 24,
              cellAlignments: {
                0: pw.Alignment.centerLeft,
                1: pw.Alignment.center,
                2: pw.Alignment.center,
                3: pw.Alignment.centerRight,
                4: pw.Alignment.center,
                5: pw.Alignment.center,
              },
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: loc.pdfReportFileName,
    );
  }
}
