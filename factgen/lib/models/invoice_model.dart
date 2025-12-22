import 'dart:convert';

import 'package:factgen/models/invoice_item_model.dart';

class Invoice {
  String id;
  String clientId;
  DateTime issueDate;
  DateTime dueDate;
  final List<InvoiceItem> items;
  Map<String, dynamic> clientData;
  Map<String, dynamic>? reduction;
  Map<String, dynamic>? supplement;
  String? number;
  String? template;
  String? status;
  String currency;
  double? exchangeRate;

  // Champs pour la carte de prévisualisation
  final String clientName;
  final String clientAddress;

  Invoice({
    required this.id,
    required this.clientId,
    required this.issueDate,
    required this.dueDate,
    this.items = const [],
    this.clientData = const {},
    this.reduction,
    this.supplement,
    this.number,
    this.template = 'classique',
    this.status,
    this.currency = 'CHF',
    this.exchangeRate,
    this.clientName = 'N/A',
    this.clientAddress = 'N/A',
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);

  double get tax {
    // Exemple avec une taxe de 7.7%
    return subtotal * 0.077;
  }

  double get total => subtotal + tax;

  double? get totalAmount => total;
  double? get amountInLocal => total * (exchangeRate ?? 1.0);

  /// 🔹 Convertir un objet Dart en JSON pour stockage ou API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'client_id': clientId,
      'montant_total': totalAmount,
      'date_emission': issueDate.toIso8601String(),
      'date_echeance': dueDate.toIso8601String(),
      'produits': [], // La sérialisation des items est à implémenter
      'client_data': clientData,
      'reduction': reduction ?? {},
      'suplement': supplement ?? {},
      'numero': number,
      'template': template,
      'statut': status,
      'devise': currency,
      'taux_change': exchangeRate,
      'montant_xaf': amountInLocal,
    };
  }

  /// 🔹 Créer un objet Dart depuis un JSON (Map)
  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'],
      clientId: json['client_id'],
      issueDate: DateTime.parse(json['date_emission']),
      dueDate: DateTime.parse(json['date_echeance']),
      clientData: Map<String, dynamic>.from(json['client_data'] ?? {}),
      reduction: json['reduction'] != null
          ? Map<String, dynamic>.from(json['reduction'])
          : null,
      supplement: json['suplement'] != null
          ? Map<String, dynamic>.from(json['suplement'])
          : null,
      number: json['numero'],
      template: json['template'] ?? 'classique',
      status: json['statut'],
      currency: json['devise'] ?? 'XAF',
      exchangeRate: (json['taux_change'] ?? 0).toDouble(),
    );
  }

  /// 🔹 Convertir en String JSON pour stockage rapide
  String toJsonString() => jsonEncode(toJson());

  /// 🔹 Créer depuis String JSON
  factory Invoice.fromJsonString(String jsonString) =>
      Invoice.fromJson(jsonDecode(jsonString));
}
