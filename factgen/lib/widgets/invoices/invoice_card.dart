import 'package:flutter/material.dart';
import 'package:factgen/data/app_database.dart';
import 'package:intl/intl.dart';

class InvoiceCard extends StatelessWidget {
  final Facture invoice;
  final VoidCallback onTap;

  const InvoiceCard({
    super.key,
    required this.invoice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final statusColor = _statusColor(invoice.statut ?? 'Brouillon');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ───── Ligne 1 : Client + Montant ─────
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        invoice.clientData['nom'] ?? 'Client',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${invoice.montantTotal?.toStringAsFixed(2) ?? '0.00'} ${invoice.devise ?? 'XAF'}',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ───── Ligne 2 : Numéro | Date + Statut + Menu ─────
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'INV#${invoice.numero ?? '---'} | '
                        '${DateFormat('dd/MM/yyyy').format(invoice.dateEmission)}',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),

                    _StatusBadge(
                      label: invoice.statut ?? 'Brouillon',
                      color: statusColor,
                    ),

                    const SizedBox(width: 6),

                    PopupMenuButton<int>(
                      icon: Icon(
                        Icons.more_vert,
                        size: 20,
                        color: scheme.onSurfaceVariant,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 1, child: Text('Voir')),
                        PopupMenuItem(value: 2, child: Text('Modifier')),
                        PopupMenuItem(
                          value: 3,
                          child: Text(
                            'Supprimer',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'payé':
      case 'payée':
      case 'paid':
        return const Color(0xFF16A34A); // vert doux
      case 'non payé':
      case 'unpaid':
        return const Color(0xFFDC2626); // rouge doux
      case 'en attente':
      case 'pending':
        return const Color(0xFFF59E0B); // orange
      default:
        return const Color(0xFF64748B); // gris
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 16,
            color: color,
          ),
        ],
      ),
    );
  }
}
