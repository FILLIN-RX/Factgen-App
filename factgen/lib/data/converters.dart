import 'dart:convert';
import 'package:drift/drift.dart';

/// Converts a [Map<String, dynamic>] to a JSON [String] for storage in SQLite.
/// This allows storing complex JSON objects in a single text column.
class JsonConverter extends TypeConverter<Map<String, dynamic>, String> {
  const JsonConverter();

  @override
  Map<String, dynamic> fromSql(String fromDb) => json.decode(fromDb) as Map<String, dynamic>;

  @override
  String toSql(Map<String, dynamic> value) => json.encode(value);
}

/// Converts a [List<dynamic>] to a JSON [String] for storage in SQLite.
/// This allows storing arrays (like a list of products) in a single text column.
class JsonListConverter extends TypeConverter<List<dynamic>, String> {
  const JsonListConverter();

  @override
  List<dynamic> fromSql(String fromDb) => json.decode(fromDb) as List<dynamic>;

  @override
  String toSql(List<dynamic> value) => json.encode(value);
}