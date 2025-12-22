import 'package:factgen/models/client_model.dart';
import 'package:factgen/models/invoice_model.dart';
import 'package:factgen/theme/app_theme.dart';
import 'package:flutter/material.dart';

class InvoiceFormScreen extends StatefulWidget {
  final Invoice? invoice;

  const InvoiceFormScreen({super.key, this.invoice});

  @override
  State<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends State<InvoiceFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Données simulées pour coller à l'image
  final List<Client> _availableClients = [
    Client(
      name: 'Vydeo',
      info: 'contact@vydeo.com',
      avatarUrl: '',
      totalInvoices: 1,
      totalSpent: 0,
      status: 'Synced',
      id: '1',
    ),
    Client(
      name: 'Netsy AG',
      info: 'billing@netsy.com',
      avatarUrl: '',
      totalInvoices: 3,
      totalSpent: 0,
      status: 'Synced',
      id: '2',
    ),
  ];

  Client? selectedClient;
  DateTime issueDate = DateTime.now();
  String dueDateLabel = "On Receipt";
  String selectedCurrency = "CHF";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        children: [
          // --- HEADER SOMBRE (Style Image) ---
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              bottom: 20,
              left: 16,
              right: 16,
            ),
            decoration: BoxDecoration(
              color: AppTheme.light.primary, // Noir profond
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _headerIcon(Icons.close, () => Navigator.pop(context)),
                Text(
                  widget.invoice != null
                      ? 'Inv ${widget.invoice!.id}'
                      : 'Inv 015',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                _headerIcon(Icons.edit_note_outlined, () {}),
              ],
            ),
          ),

          // --- FORMULAIRE ---
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  _sectionLabel("Customer"),
                  _buildDropdownField(context),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionLabel("Invoice Date"),
                            _buildDateField(context),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionLabel("Due"),
                            _buildDueField(context),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // --- SECTION ITEMS ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Items",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      _templateButton(),
                    ],
                  ),

                  const SizedBox(height: 20),
                  _sectionLabel("Item"),
                  _buildItemPicker(context),

                  const SizedBox(height: 20),
                  _sectionLabel("Quantity"),
                  _buildQuantityField(context),

                  const SizedBox(height: 20),
                  _sectionLabel("Amount (per item)"),
                  _buildAmountField(context),

                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, size: 18, color: Colors.black),
                    label: const Text(
                      "Add New Item",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- BOUTON CONTINUE FIXE ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Continue",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS DE STYLE ---

  Widget _headerIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white24),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  InputDecoration _inputStyle(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InputDecoration(
      filled: true,
      fillColor: colors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: colors.onSurface.withOpacity(0.12)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: colors.primary, width: 2),
      ),
    );
  }

  Widget _buildDropdownField(BuildContext context) {
    return DropdownButtonFormField<Client>(
      decoration: _inputStyle(context),
      hint: const Text("Select Customer"),
      icon: const Icon(Icons.keyboard_arrow_down),
      items: _availableClients
          .map((c) => DropdownMenuItem(value: c, child: Text(c.name)))
          .toList(),
      onChanged: (v) => setState(() => selectedClient = v),
      dropdownColor: Theme.of(context).colorScheme.surface,
    );
  }

  Widget _buildDateField(BuildContext context) {
    return InkWell(
      onTap: () {}, // Logique DatePicker
      child: InputDecorator(
        decoration: _inputStyle(
          context,
        ).copyWith(suffixIcon: const Icon(Icons.keyboard_arrow_down)),
        child: Text("${issueDate.day}/${issueDate.month}/${issueDate.year}"),
      ),
    );
  }

  Widget _buildDueField(BuildContext context) {
    return InputDecorator(
      decoration: _inputStyle(
        context,
      ).copyWith(suffixIcon: const Icon(Icons.keyboard_arrow_down)),
      child: Text(dueDateLabel),
    );
  }

  Widget _templateButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: const [
          Text(
            "Select Template",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          Icon(Icons.arrow_drop_down, size: 18),
        ],
      ),
    );
  }

  Widget _buildItemPicker(BuildContext context) {
    return InputDecorator(
      decoration: _inputStyle(
        context,
      ).copyWith(suffixIcon: const Icon(Icons.keyboard_arrow_down)),
      child: Text("Select", style: TextStyle(color: Colors.grey[400])),
    );
  }

  Widget _buildQuantityField(BuildContext context) {
    return TextFormField(
      initialValue: "0",
      keyboardType: TextInputType.number,
      decoration: _inputStyle(context).copyWith(
        suffixIcon: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.keyboard_arrow_up, size: 18),
            Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountField(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // On définit la bordure personnalisée ici
    final customBorder = OutlineInputBorder(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(15),
        bottomLeft: Radius.circular(15),
      ),
      borderSide: BorderSide(color: colors.onSurface.withOpacity(0.12)),
    );

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: TextFormField(
            initialValue: "0,00",
            decoration: InputDecoration(
              filled: true,
              fillColor: colors.surface,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              // On applique la bordure arrondie uniquement à gauche
              enabledBorder: customBorder,
              focusedBorder: customBorder.copyWith(
                borderSide: BorderSide(color: colors.primary, width: 2),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            height:
                56, // Ajusté pour s'aligner parfaitement avec le champ texte
            decoration: BoxDecoration(
              color: colors.onSurface.withOpacity(0.05),
              border: Border.all(color: colors.onSurface.withOpacity(0.12)),
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    selectedCurrency,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
