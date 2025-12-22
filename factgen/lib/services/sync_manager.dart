import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../repositories/client_repository.dart';
import '../repositories/invoice_repository.dart';

class SyncManager {
  final InvoiceRepository invoiceRepository;
  final ClientRepository clientRepository;

  final SupabaseClient _supabase = Supabase.instance.client;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  Timer? _debounceTimer;

  bool _isSyncing = false;

  SyncManager(this.invoiceRepository, this.clientRepository);

  /// 🔵 À appeler UNE FOIS (ex: après login)
  void startListening() {
    _connectivitySub =
        Connectivity().onConnectivityChanged.listen((results) {
      final isOnline =
          results.any((r) => r != ConnectivityResult.none);

      if (!isOnline) return;

      _debounceTimer?.cancel();
      _debounceTimer = Timer(const Duration(seconds: 2), () {
        syncNow();
      });
    });
  }

  /// ✅ MÉTHODE PUBLIQUE (celle que main.dart peut appeler)
  Future<void> syncNow() async {
    if (_isSyncing) return;

    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    _isSyncing = true;

    try {
      debugPrint("🌐 Sync started");

      // PUSH local → serveur
      await clientRepository.syncPendingClients();
      await invoiceRepository.syncPendingInvoices();

      // PULL serveur → local
      await _pullEverything(userId);

      debugPrint("✅ Sync completed");
    } catch (e, stack) {
      debugPrint("❌ Sync error: $e");
      debugPrintStack(stackTrace: stack);
    } finally {
      _isSyncing = false;
    }
  }

  /// 📥 Pull global
  Future<void> _pullEverything(String userId) async {
    await Future.wait([
      _pullClients(userId),
      _pullInvoices(userId),
    ]);
  }

  Future<void> _pullClients(String userId) async {
    try {
      final data = await _supabase
          .from('clients')
          .select()
          .eq('user_id', userId);

      if (data.isNotEmpty) {
       await clientRepository.upsertClientFromRemote(
  List<Map<String, dynamic>>.from(data),
);

      }
    } catch (e) {
      debugPrint("❌ Pull clients error: $e");
    }
  }

  Future<void> _pullInvoices(String userId) async {
    try {
      final data = await _supabase
          .from('facture')
          .select()
          .eq('user_id', userId);

      if (data.isNotEmpty) {
        await invoiceRepository.upsertInvoiceFromRemote(
          List<Map<String, dynamic>>.from(data),
        );
      }
    } catch (e) {
      debugPrint("❌ Pull invoices error: $e");
    }
  }

  void stopListening() {
    _debounceTimer?.cancel();
    _connectivitySub?.cancel();
  }
}
