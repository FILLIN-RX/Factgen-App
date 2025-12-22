class Client {
  
  final String name;
  final String info;
  final String avatarUrl;
  final int totalInvoices;
  final double totalSpent;
  final String status;

  Client({
    
    required this.name,
    required this.info,
    required this.avatarUrl,
    required this.totalInvoices,
    required this.totalSpent,
    required this.status,
    required String id,
  });
}
