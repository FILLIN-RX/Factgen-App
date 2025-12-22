import 'package:flutter/material.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Recent Activity', style: TextStyle(fontSize: 18)),
            SizedBox(height: 12),
            ListTile(
              leading: Icon(Icons.receipt),
              title: Text('Facture #123'),
              subtitle: Text('John Doe - 2h ago'),
            ),
            ListTile(
              leading: Icon(Icons.receipt),
              title: Text('Facture #124'),
              subtitle: Text('Jane Smith - 5h ago'),
            ),
          ],
        ),
      ),
    );
  }
}
