import 'package:factgen/data/app_database.dart'; // Import des modèles Drift (Facture)
import 'package:factgen/repositories/invoice_repository.dart';
import 'package:factgen/widgets/invoices/invoice_card.dart';
import 'package:factgen/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  String searchQuery = '';
  String filterStatus = 'Tous';
  final List<String> statusCategories = ['Tous', 'Payée', 'En attente', 'Brouillon'];

  @override
  Widget build(BuildContext context) {
    // 1. Récupérer le repository
    final invoiceRepo = Provider.of<InvoiceRepository>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header avec Recherche et Filtres
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: SearchWidget(
                query: searchQuery,
                currentType: filterStatus,
                availableTypes: statusCategories,
                onQueryChanged: (value) => setState(() => searchQuery = value),
                onTypeChanged: (value) => setState(() => filterStatus = value),
              ),
            ),

            // 2. Le StreamBuilder pour les données réelles
            Expanded(
              child: StreamBuilder<List<Facture>>(
                stream: invoiceRepo.watchInvoices(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final allInvoices = snapshot.data ?? [];

                  // 3. Filtrage combiné sur les données réelles
                  List<Facture> filteredInvoices = allInvoices.where((inv) {
                    // Vérification du nom du client (stocké dans clientData ou via jointure)
                    final clientName = inv.clientData['name']?.toString().toLowerCase() ?? '';
                    final matchesName = clientName.contains(searchQuery.toLowerCase());
                    
                    // Filtrage par statut
                    final matchesStatus = filterStatus == 'Tous' || inv.statut == filterStatus;
                    
                    return matchesName && matchesStatus;
                  }).toList();

                  if (filteredInvoices.isEmpty) {
                    return _buildEmptyState();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 100),
                    itemCount: filteredInvoices.length,
                    itemBuilder: (context, index) {
                      final facture = filteredInvoices[index];
                      return InvoiceCard(
                        invoice: facture, // 👈 Doit maintenant accepter le type 'Facture' de Drift
                        onTap: () {
                          // Logique de preview
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.description_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            "Aucune facture trouvée",
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}