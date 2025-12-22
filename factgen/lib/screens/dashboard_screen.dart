import 'package:factgen/models/client_model.dart';
import 'package:factgen/widgets/RevenueChartCard.dart';
import 'package:factgen/widgets/clients/client_summary_header.dart';
import 'package:factgen/widgets/graph_widget.dart';
import 'package:factgen/widgets/recent_activity.dart';
import 'package:factgen/widgets/search_bar.dart';
import 'package:factgen/widgets/stats_cards.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String searchQuery = '';
  String searchType = 'Clients'; // Default search type

  @override
  Widget build(BuildContext context) {
    final List<Client> mockClients = [
      Client(
        name: 'John Doe',
        info: 'john@example.com',
        avatarUrl: 'https://i.pravatar.cc/150?u=john@example.com',
        totalInvoices: 5,
        totalSpent: 1250.0,
        status: 'Synced',
        id: '1',
      ),
      Client(
        name: 'Jane Smith',
        info: 'jane@example.com',
        avatarUrl: 'https://i.pravatar.cc/150?u=jane@example.com',
        totalInvoices: 2,
        totalSpent: 340.5,
        status: 'Pending',
        id: '2',
      ),
    ];
    return ListView(
      padding: const EdgeInsets.all(16), // Add const here
      children: [
        SearchWidget(
          query: searchQuery,
          currentType: searchType,
          onQueryChanged: (q) => setState(() => searchQuery = q),
          onTypeChanged: (t) => setState(() => searchType = t),
        ),
        const SizedBox(height: 16),

        Row(
          crossAxisAlignment:
              CrossAxisAlignment.start, // Aligne les widgets en haut
          children: [
            Expanded(
              child: StatsCard(
                title: "Invoices",
                value: "18",
                subtitle: "",
                icon: Icons.grid_view_rounded,
                dark: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatsCard(
                title: "Clients",
                value: "12",
                subtitle: "",
                icon: Icons.archive_rounded,
                dark: false,
              ),
            ),
          ],
        ),
        SizedBox(height: 30),
        ClientSummaryHeader(
          totalClients: 51, // Exemple statique comme sur votre image
          avatarUrls: mockClients.map((c) => c.avatarUrl).toList(),
        ),

        // cartes de stats
        SizedBox(height: 30),
        RevenueChartCard(chart: StaticBarChartSmall()),
        // graphique
        SizedBox(height: 20),
        RecentActivity(), // activité récente
      ],
    );
  }
}
