class InvoiceItem {
  final String name;
  final String? description;
  final double price;
  final int quantity;

  const InvoiceItem({
    required this.name,
    this.description,
    required this.price,
    required this.quantity,
  });

  double get total {
    return price * quantity;
  }
}
