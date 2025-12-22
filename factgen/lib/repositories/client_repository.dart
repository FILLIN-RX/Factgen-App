import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/app_database.dart';
import 'package:uuid/uuid.dart';

class ClientRepository {
  final AppDatabase db;
  final SupabaseClient supabase = Supabase.instance.client;

  ClientRepository(this.db);

  // =========================
  // WATCH LOCAL CLIENTS
  // =========================
  Stream<List<Client>> watchClients() {
    return (db.select(db.clients)
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  // =========================
  // CREATE CLIENT (OFFLINE-FIRST)
  // =========================
  Future<void> createClient(ClientsCompanion entry) async {
    final id = const Uuid().v4();

    final newEntry = entry.copyWith(
      id: Value(id),
      isSynced: const Value(false),
    );

    await db.into(db.clients).insert(newEntry);
    await syncPendingClients();
  }

  // =========================
  // PUSH LOCAL → SUPABASE
  // =========================
  Future<void> syncPendingClients() async {
    final pending = await (db.select(db.clients)
          ..where((t) => t.isSynced.equals(false)))
        .get();

    for (final client in pending) {
      try {
        await supabase.from('clients').upsert({
          'id': client.id,
          'nom': client.nom,
          'email': client.email,
          'address': client.address,
          'telephone': client.telephone,
          'user_id': client.userId,
        });

        await (db.update(db.clients)
              ..where((t) => t.id.equals(client.id)))
            .write(const ClientsCompanion(isSynced: Value(true)));
      } catch (e) {
        debugPrint("❌ Client sync failed (${client.id}): $e");
      }
    }
  }

  // =========================
  // PULL SUPABASE → LOCAL (BATCH)
  // =========================
  Future<void> upsertClientFromRemote(
    List<Map<String, dynamic>> remoteClients,
  ) async {
    await db.batch((batch) {
      batch.insertAll(
        db.clients,
        remoteClients.map((json) {
          return ClientsCompanion.insert(
            id: json['id'],
            nom: json['nom'],
            email: json['email'],
            address: Value(json['address']),
            telephone: Value(json['telephone']),
            userId: json['user_id'],
            isSynced: const Value(true),
            isDeleted: const Value(false),
          );
        }).toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }
}
