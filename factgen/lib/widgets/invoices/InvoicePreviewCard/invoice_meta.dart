import 'package:flutter/material.dart';
import 'package:factgen/models/invoice_model.dart';

class InvoiceMetaSection extends StatelessWidget {
  final Invoice invoice;

  const InvoiceMetaSection({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT - Client
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'INVOICE TO',
                  style: textTheme.labelSmall?.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  invoice.clientName,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  invoice.clientAddress,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          // RIGHT - Meta
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _metaLine(context, 'Date', invoice.issueDate.toIso8601String()),
              _metaLine(context, 'Invoice No', invoice.number ?? 'N/A'),
              _metaLine(
                context,
                'Total Due',
                '\$${invoice.total.toStringAsFixed(2)}',
                isBold: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metaLine(
    BuildContext context,
    String label,
    String value, {
    bool isBold = false,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
