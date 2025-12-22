import 'package:flutter/material.dart';

class InvoiceHeader extends StatelessWidget {
  final String invoiceNumber;

  const InvoiceHeader({super.key, required this.invoiceNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        // Utilisons la couleur primaire du thème pour la cohérence
        color: Color(0xFF2563EB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'INVOICE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          Text(
            '#$invoiceNumber',
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
