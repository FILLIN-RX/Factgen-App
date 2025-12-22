import 'package:factgen/models/invoice_model.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/InvoiceHeader.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/invoice_footer.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/invoice_meta.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/invoice_summary.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/invoice_table.dart';
import 'package:flutter/material.dart';

class InvoicePreviewCard extends StatelessWidget {
  final Invoice invoice;

  const InvoicePreviewCard({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 25,
            offset: const Offset(0, 10),
            color: colors.shadow.withOpacity(0.12),
          ),
        ],
      ),
      child: Column(
        children: [
          InvoiceHeader(invoiceNumber: invoice.number ?? 'N/A'),
          InvoiceMetaSection(invoice: invoice),
          InvoiceItemsTable(items: invoice.items),
          InvoiceSummary(invoice: invoice),
          const InvoiceFooter(),
        ],
      ),
    );
  }
}
