import 'package:sqflite/sqflite.dart';
import 'database.dart';

/// Favorites database operations.
class FavoritesDatabase {
  final AppDatabase _appDb;
  FavoritesDatabase(this._appDb);

  Future<Database> get _db async => _appDb.database;

  Future<void> addFavorite(String type, String referenceId, String title) async {
    final db = await _db;
    await db.insert('favorites', {
      'id': '${type}_$referenceId',
      'type': type,
      'referenceId': referenceId,
      'title': title,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFavorite(String id) async {
    final db = await _db;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getFavorites(String? type) async {
    final db = await _db;
    if (type != null) {
      return db.query('favorites', where: 'type = ?', whereArgs: [type], orderBy: 'createdAt DESC');
    }
    return db.query('favorites', orderBy: 'createdAt DESC');
  }

  Future<bool> isFavorite(String id) async {
    final db = await _db;
    final rows = await db.query('favorites', where: 'id = ?', whereArgs: [id]);
    return rows.isNotEmpty;
  }
}
