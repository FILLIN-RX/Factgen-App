import 'package:drift/drift.dart';
import 'package:factgen/data/app_database.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class InvoiceRepository {
  final AppDatabase db;
  final SupabaseClient supabase = Supabase.instance.client;

  InvoiceRepository(this.db);

  // =========================
  // WATCH LOCAL INVOICES
  // =========================
  Stream<List<Facture>> watchInvoices() {
    return (db.select(db.factures)
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  // =========================
  // SAFE JSON HELPERS
  // =========================
  static List<dynamic> _ensureList(dynamic value) {
    return value is List ? value : const [];
  }

  static Map<String, dynamic> _ensureMap(dynamic value) {
    return value is Map<String, dynamic> ? value : const {};
  }

  // =========================
  // CREATE LOCAL FACTURE
  // =========================
  Future<void> createFacture(FacturesCompanion entry) async {
    final id = const Uuid().v4();

    await db.into(db.factures).insert(
          entry.copyWith(
            id: Value(id),
            isSynced: const Value(false),
          ),
        );
  }

  // =========================
  // PUSH LOCAL → SUPABASE (BATCH)
  // =========================
  Future<void> syncPendingInvoices() async {
    final pending = await (db.select(db.factures)
          ..where((t) => t.isSynced.equals(false)))
        .get();

    if (pending.isEmpty) return;

    final payload = pending.map(_factureToSupabaseMap).toList();

    try {
      // 🔥 UN SEUL APPEL RÉSEAU
      await supabase.from('facture').upsert(payload);

      // 🔒 MARQUER COMME SYNC EN UNE SEULE OPÉRATION
      await db.batch((batch) {
        for (final f in pending) {
          batch.update(
            db.factures,
            const FacturesCompanion(isSynced: Value(true)),
            where: (tbl) => tbl.id.equals(f.id),
          );
        }
      });
    } catch (e) {
      print("❌ Batch invoice sync failed: $e");
    }
  }

  // =========================
  // MAP FACTURE → SUPABASE
  // =========================
  Map<String, dynamic> _factureToSupabaseMap(Facture f) {
    return {
      'id': f.id,
      'client_id': f.clientId,
      'user_id': f.userId,
      'montant_total': f.montantTotal,
      'produits': f.produits,
      'client_data': f.clientData,
      'numero': f.numero,
      'date_emission': f.dateEmission.toIso8601String(),
      'date_echeance': f.dateEcheance.toIso8601String(),
      'statut': f.statut,
      'reduction': f.reduction,
      'suplement': f.suplement,
      'devise': f.devise,
      'taux_change': f.tauxChange,
      'montant_xaf': f.montantXaf,
      'created_at': f.createdAt?.toIso8601String(),
    };
  }

  // =========================
  // PULL SUPABASE → LOCAL
  // =========================
  Future<void> upsertInvoiceFromRemote(
    List<Map<String, dynamic>> remoteInvoices,
  ) async {
    if (remoteInvoices.isEmpty) return;

    final companions = remoteInvoices.map((json) {
      return FacturesCompanion.insert(
        id: json['id'],
        clientId: json['client_id'],
        userId: Value(json['user_id']),
        montantTotal:
            Value((json['montant_total'] as num?)?.toDouble()),

        produits: _ensureList(json['produits']),
        clientData: _ensureMap(json['client_data']),

        dateEmission: Value(DateTime.parse(json['date_emission'])),
        dateEcheance: DateTime.parse(json['date_echeance']),

        createdAt: Value(
          json['created_at'] != null
              ? DateTime.parse(json['created_at'])
              : DateTime.now(),
        ),

        reduction: Value(
          _ensureMap(json['reduction']).isNotEmpty
              ? _ensureMap(json['reduction'])
              : const {'valeur': 0},
        ),

        suplement: Value(
          _ensureMap(json['suplement']).isNotEmpty
              ? _ensureMap(json['suplement'])
              : const {'note': ''},
        ),

        numero: Value(json['numero']?.toString()),
        template: Value(json['template']?.toString()),
        statut: Value(json['statut']?.toString() ?? 'Brouillon'),
        devise: Value(json['devise']?.toString() ?? 'XAF'),

        tauxChange:
            Value((json['taux_change'] as num?)?.toDouble() ?? 1.0),

        montantXaf:
            Value((json['montant_xaf'] as num?)?.toDouble() ?? 0.0),

        isSynced: const Value(true),
        isDeleted: const Value(false),
      );
    }).toList();

    await db.batch((batch) {
      batch.insertAll(
        db.factures,
        companions,
        mode: InsertMode.insertOrReplace,
      );
    });
  }
}
