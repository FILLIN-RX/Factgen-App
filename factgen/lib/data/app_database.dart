import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables.dart'; // Make sure this points to your tables file
import 'converters.dart'; // Make sure this points to your converters file

// This line is crucial. Drift will generate this file for you.
part 'app_database.g.dart'; 

@DriftDatabase(tables: [Factures, Clients])
class AppDatabase extends _$AppDatabase {
  // Opening the connection to the local SQLite database
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    // driftDatabase is a helper from drift_flutter 
    // it automatically picks the right folder for Android/iOS/Web
    return driftDatabase(name: 'invoicing_app_db');
  }
}