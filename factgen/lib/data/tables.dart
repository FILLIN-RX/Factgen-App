import 'package:drift/drift.dart';
import 'converters.dart';

class Clients extends Table {
  TextColumn get id => text()(); // UUIDs are stored as Text in SQLite
  TextColumn get nom => text()();
  TextColumn get email => text()();
  TextColumn get address => text().nullable()();
  TextColumn get telephone => text().nullable()();
  TextColumn get userId => text()();
  DateTimeColumn get createdAt => dateTime().nullable().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable().withDefault(currentDateAndTime)();

  // Sync Metadata
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Factures extends Table {
  TextColumn get id => text()();
  TextColumn get clientId => text()();
  RealColumn get montantTotal => real().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable().withDefault(currentDateAndTime)();
  TextColumn get userId => text().nullable()();
  
  // JSONB Fields using our converters
  TextColumn get produits => text().map(const JsonListConverter())();
  TextColumn get clientData => text().map(const JsonConverter())();
  TextColumn get reduction => text().nullable().map(const JsonConverter())();
  TextColumn get suplement => text().nullable().map(const JsonConverter())();

  TextColumn get numero => text().nullable()();
  DateTimeColumn get dateEmission => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get dateEcheance => dateTime()();
  TextColumn get template => text().nullable().withDefault(const Constant('classique'))();
  TextColumn get statut => text().nullable()();
  TextColumn get devise => text().nullable().withDefault(const Constant('XAF'))();
  RealColumn get tauxChange => real().nullable()();
  RealColumn get montantXaf => real().nullable()();

  // Sync Metadata
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}