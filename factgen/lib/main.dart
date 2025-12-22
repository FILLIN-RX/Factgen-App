import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'data/app_database.dart';
import 'repositories/client_repository.dart';
import 'repositories/invoice_repository.dart';
import 'services/sync_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔴 DEBUG PERFORMANCE – Frames lentes
  SchedulerBinding.instance.addTimingsCallback((timings) {
    for (final t in timings) {
      if (t.totalSpan.inMilliseconds > 16) {
        debugPrint(
          '🔴 Frame lente: ${t.totalSpan.inMilliseconds} ms | '
          'build: ${t.buildDuration.inMilliseconds} ms | '
          'raster: ${t.rasterDuration.inMilliseconds} ms',
        );
      }
    }
  });

   await Supabase.initialize(
    url: 'https://jxmgipuqwybviopafigu.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imp4bWdpcHVxd3lidmlvcGFmaWd1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDc1ODQ3NjAsImV4cCI6MjA2MzE2MDc2MH0.Jg46DRRtoQJM72vAI3wO92FMKgrT6yFURyBPuDVualE',
  );

  final database = AppDatabase();
  final invoiceRepo = InvoiceRepository(database);
  final clientRepo = ClientRepository(database);
  final prefs = await SharedPreferences.getInstance();

  final session = Supabase.instance.client.auth.currentSession;
  final showOnboarding = prefs.getBool('showOnboarding') ?? true;

  final String startScreen = showOnboarding
      ? '/'
      : (session == null ? '/login' : '/home');

  final syncManager = SyncManager(invoiceRepo, clientRepo);

  runApp(
    MultiProvider(
      providers: [
        Provider.value(value: invoiceRepo),
        Provider.value(value: clientRepo),
        Provider.value(value: syncManager),
        Provider.value(value: prefs),
      ],
      child: MyApp(
        initialRoute: startScreen,
        isLoggedIn: session != null,
      ),
    ),
  );

  /// ⚡ IMPORTANT
  /// Tout ce qui est lourd démarre APRES le premier frame
  if (session != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
   syncManager.syncNow();
    });
  }
}
