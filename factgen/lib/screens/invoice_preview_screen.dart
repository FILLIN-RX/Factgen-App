import 'package:factgen/models/invoice_model.dart';
import 'package:factgen/widgets/invoices/InvoicePreviewCard/InvoicePreviewCard.dart';
import 'package:flutter/material.dart';

class InvoicePreviewScreen extends StatelessWidget {
  final Invoice invoice;

  const InvoicePreviewScreen({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Invoice #${invoice.number ?? 'N/A'}'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Ajouter des options comme Partager, Télécharger, etc.
            },
          ),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: InvoicePreviewCard(invoice: invoice),
        ),
      ),
    );
  }
}
