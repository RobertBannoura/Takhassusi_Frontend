import 'package:flutter/services.dart' show rootBundle;

class AdminSchemaService {
  static const String schemaAssetPath = 'lib/data/sql/admin_dashboard_schema.sql';

  static Future<String> loadSchemaSql() {
    return rootBundle.loadString(schemaAssetPath);
  }

  static const List<String> tableNames = [
    'universities',
    'majors',
    'major_cutoffs',
    'major_categories',
  ];
}