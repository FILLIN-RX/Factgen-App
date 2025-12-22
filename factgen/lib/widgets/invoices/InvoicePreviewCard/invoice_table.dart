import 'package:factgen/models/invoice_item_model.dart';
import 'package:flutter/material.dart';

class InvoiceItemsTable extends StatelessWidget {
  final List<InvoiceItem> items;

  const InvoiceItemsTable({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        _header(context),
        ...items.map((item) => _row(context, item)),
      ],
    );
  }

  Widget _header(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: colors.surfaceContainerHighest.withOpacity(0.3),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text('Item Description', style: textTheme.labelSmall),
          ),
          Expanded(child: Text('Price', style: textTheme.labelSmall)),
          Expanded(child: Text('Qty', style: textTheme.labelSmall)),
          Expanded(child: Text('Total', style: textTheme.labelSmall)),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, InvoiceItem item) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.outline.withOpacity(0.5)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (item.description != null && item.description!.isNotEmpty)
                  Text(
                    item.description!,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              '\$${item.price.toStringAsFixed(2)}',
              style: textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: Text('${item.quantity}', style: textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              '\$${item.total.toStringAsFixed(2)}',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
