import 'package:sqflite/sqflite.dart';
import 'database.dart';
import 'dart:convert';

/// History database operations.
class HistoryDatabase {
  final AppDatabase _appDb;
  HistoryDatabase(this._appDb);

  Future<Database> get _db async => _appDb.database;

  Future<void> addEntry(String module, String action, {Map<String, dynamic>? params, Map<String, dynamic>? result}) async {
    final db = await _db;
    await db.insert('history', {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'module': module,
      'action': action,
      'params': params != null ? jsonEncode(params) : null,
      'result': result != null ? jsonEncode(result) : null,
    });
  }

  Future<List<Map<String, dynamic>>> getRecent({String? module, int limit = 50}) async {
    final db = await _db;
    if (module != null) {
      return db.query('history', where: 'module = ?', whereArgs: [module], orderBy: 'createdAt DESC', limit: limit);
    }
    return db.query('history', orderBy: 'createdAt DESC', limit: limit);
  }

  Future<void> clear() async {
    final db = await _db;
    await db.delete('history');
  }
}
