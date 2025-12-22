import 'package:factgen/repositories/client_repository.dart';
import 'package:factgen/data/app_database.dart'; // Import de la classe Client générée par Drift
import 'package:factgen/widgets/client_card.dart';
import 'package:factgen/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // On récupère le repository via Provider
    final clientRepo = Provider.of<ClientRepository>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SearchWidget(
            query: _searchQuery,
            currentType: 'Clients',
            onQueryChanged: (q) => setState(() => _searchQuery = q.toLowerCase()),
            onTypeChanged: (t) {},
          ),
        ),
        Expanded(
          // 🔹 LE COEUR : On écoute les changements dans la DB
          child: StreamBuilder<List<Client>>(
            stream: clientRepo.watchClients(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('Aucun client pour le moment.'));
              }

              // Filtration locale pour la recherche
              final filteredClients = snapshot.data!.where((client) {
                return client.nom.toLowerCase().contains(_searchQuery);
              }).toList();

              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 80),
                itemCount: filteredClients.length,
                itemBuilder: (context, index) {
                  final client = filteredClients[index];
                  
                  return ClientCard(
                    client: client, // Ton ClientCard doit maintenant accepter le type Client de Drift
                    onEdit: () {
                      // Logique édit
                    },
                    onDelete: () async {
                      // TODO: Appeler clientRepo.deleteClient(client.id)
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}