import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Fee status, invoice breakdowns, simulated payment flow, and digital receipts.
class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final subtle = AppFormat.subtleText(context);
    final dueInvoices =
        state.fees.where((f) => f.status != FeeStatus.paid).toList();
    final paidInvoices =
        state.fees.where((f) => f.status == FeeStatus.paid).toList();
    final paidFraction = state.totalFeesAnnual == 0
        ? 1.0
        : state.totalFeesPaid / state.totalFeesAnnual;

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Annual Fee Summary • ${SeedData.academicYear}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: subtle),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppFormat.inr(state.totalFeesDue),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: state.totalFeesDue == 0
                                          ? AppTheme.successGreen
                                          : AppTheme.dangerRose,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                              ),
                              Text(
                                state.totalFeesDue == 0
                                    ? 'All current dues are cleared'
                                    : 'Current balance due',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: subtle),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: state.totalFeesDue == 0 ? 'All Paid' : 'Action Due',
                          color: state.totalFeesDue == 0
                              ? AppTheme.successGreen
                              : AppTheme.dangerRose,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: paidFraction.clamp(0, 1),
                        minHeight: 8,
                        color: AppTheme.successGreen,
                        backgroundColor: AppFormat.borderColor(context)
                            .withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Paid: ${AppFormat.inr(state.totalFeesPaid)}',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color: AppTheme.successGreen,
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                        Text(
                          'Annual Total: ${AppFormat.inr(state.totalFeesAnnual)}',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color: subtle,
                                fontWeight: FontWeight.w600,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Pending & Upcoming'),
            const SizedBox(height: 10),
            if (dueInvoices.isEmpty)
              const EmptyStateCard(
                icon: Icons.verified_rounded,
                title: 'No pending dues',
                subtitle: 'Every invoice for this academic year is settled.',
              )
            else
              ...dueInvoices.map(
                (invoice) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _InvoiceCard(
                    invoice: invoice,
                    onPay: () => _showPaymentSheet(context, state, invoice),
                    onViewReceipt: () =>
                        _showReceiptSheet(context, state, invoice),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Payment History & Receipts'),
            const SizedBox(height: 10),
            ...paidInvoices.map(
              (invoice) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _InvoiceCard(
                  invoice: invoice,
                  onPay: () {},
                  onViewReceipt: () =>
                      _showReceiptSheet(context, state, invoice),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPaymentSheet(
    BuildContext context,
    SchoolState state,
    FeeInvoice invoice,
  ) {
    String selectedMethod = 'UPI (Demo)';
    const methods = ['UPI (Demo)', 'Net Banking (Demo)', 'Debit / Credit Card (Demo)'];

    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirm Fee Payment',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Offline demo flow — marks the invoice as paid locally and generates a receipt.',
                      style: Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                            color: AppFormat.subtleText(sheetContext),
                          ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppFormat.borderColor(sheetContext)
                            .withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  invoice.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(invoice.term),
                              ],
                            ),
                          ),
                          Text(
                            AppFormat.inr(invoice.amount),
                            style: Theme.of(sheetContext)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    RadioGroup<String>(
                      groupValue: selectedMethod,
                      onChanged: (value) {
                        if (value != null) {
                          setSheetState(() => selectedMethod = value);
                        }
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: methods
                            .map(
                              (method) => RadioListTile<String>(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                value: method,
                                title: Text(method),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          final updated = state.payFeeInvoice(
                            invoice.id,
                            method: selectedMethod.replaceAll(' (Demo)', ''),
                          );
                          Navigator.of(sheetContext).pop();
                          if (updated != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Payment recorded! Receipt ${updated.receiptNumber} generated.',
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.lock_outline_rounded, size: 18),
                        label: Text('Pay ${AppFormat.inr(invoice.amount)}'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showReceiptSheet(
    BuildContext context,
    SchoolState state,
    FeeInvoice invoice,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final subtle = AppFormat.subtleText(sheetContext);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        color: AppTheme.successGreen,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Official Fee Receipt',
                          style: Theme.of(sheetContext)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${SeedData.schoolName} • Receipt ${invoice.receiptNumber ?? '—'}',
                    style: Theme.of(sheetContext)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: subtle),
                  ),
                  const Divider(height: 24),
                  _ReceiptRow('Student', state.activeStudent.name),
                  _ReceiptRow('Class / Roll',
                      '${state.activeStudent.gradeSection} (${state.activeStudent.rollNumber})'),
                  _ReceiptRow('Paid On',
                      invoice.paidOn != null ? AppFormat.mediumDate(invoice.paidOn!) : '—'),
                  _ReceiptRow('Payment Mode', invoice.paymentMethod ?? '—'),
                  const Divider(height: 20),
                  ...invoice.breakdown.entries.map(
                    (e) => _ReceiptRow(e.key, AppFormat.inr(e.value)),
                  ),
                  const Divider(height: 20),
                  _ReceiptRow(
                    'Total Paid',
                    AppFormat.inr(invoice.amount),
                    emphasize: true,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: const Icon(Icons.close_rounded, size: 18),
                      label: const Text('Close Receipt'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({
    required this.invoice,
    required this.onPay,
    required this.onViewReceipt,
  });

  final FeeInvoice invoice;
  final VoidCallback onPay;
  final VoidCallback onViewReceipt;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    final color = feeStatusColor(invoice.status);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusBadge(label: invoice.status.label, color: color),
                const Spacer(),
                Text(
                  AppFormat.inr(invoice.amount),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              invoice.title,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(
              invoice.status == FeeStatus.paid && invoice.paidOn != null
                  ? '${invoice.term} • Paid ${AppFormat.mediumDate(invoice.paidOn!)} • ${invoice.receiptNumber}'
                  : '${invoice.term} • Due ${AppFormat.mediumDate(invoice.dueDate)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: subtle),
            ),
            const SizedBox(height: 12),
            if (invoice.status == FeeStatus.paid)
              OutlinedButton.icon(
                onPressed: onViewReceipt,
                icon: const Icon(Icons.receipt_outlined, size: 17),
                label: const Text('View Receipt'),
              )
            else
              FilledButton.icon(
                onPressed: onPay,
                icon: const Icon(Icons.payment_rounded, size: 17),
                label: const Text('Pay Now (Demo)'),
              ),
          ],
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow(this.label, this.value, {this.emphasize = false});

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: emphasize ? null : AppFormat.subtleText(context),
                fontWeight: emphasize ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: emphasize ? FontWeight.w800 : FontWeight.w600,
              fontSize: emphasize ? 16 : 13.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
