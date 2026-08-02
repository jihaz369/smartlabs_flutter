import 'package:sqflite/sqflite.dart';
import 'database.dart';
import '../models/component.dart';
import '../models/mosfet.dart';
import '../models/resistor.dart';
import '../models/capacitor.dart';
import '../models/diode.dart';
import 'dart:convert';

/// Inventory database operations.
class InventoryDatabase {
  final AppDatabase _appDb;

  InventoryDatabase(this._appDb);

  Future<Database> get _db async => _appDb.database;

  Future<void> addComponent(ElectronicComponent component) async {
    final db = await _db;
    await db.insert('components', _componentToMap(component),
        conflictAlgorithm: ConflictAlgorithm.replace);
    await db.insert('component_params', {
      'componentId': component.id,
      'params': jsonEncode(component.toMap()),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> updateQuantity(String id, int quantity) async {
    final db = await _db;
    await db.update('components', {'quantity': quantity, 'updatedAt': DateTime.now().toIso8601String()},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteComponent(String id) async {
    final db = await _db;
    await db.delete('components', where: 'id = ?', whereArgs: [id]);
    await db.delete('component_params', where: 'componentId = ?', whereArgs: [id]);
  }

  Future<List<ElectronicComponent>> getAllComponents() async {
    final db = await _db;
    final rows = await db.query('components');
    return Future.wait(rows.map((row) => _mapToComponent(row, db)));
  }

  Future<List<ElectronicComponent>> getByCategory(String category) async {
    final db = await _db;
    final rows = await db.query('components', where: 'category = ?', whereArgs: [category]);
    return Future.wait(rows.map((row) => _mapToComponent(row, db)));
  }

  Future<ElectronicComponent?> getById(String id) async {
    final db = await _db;
    final rows = await db.query('components', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty) return null;
    return _mapToComponent(rows.first, db);
  }

  Future<List<ElectronicComponent>> search(String query) async {
    final db = await _db;
    final rows = await db.query('components',
      where: 'partNumber LIKE ? OR description LIKE ? OR manufacturer LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );
    return Future.wait(rows.map((row) => _mapToComponent(row, db)));
  }

  Map<String, dynamic> _componentToMap(ElectronicComponent c) => {
    'id': c.id,
    'partNumber': c.partNumber,
    'manufacturer': c.manufacturer,
    'description': c.description,
    'package': c.package,
    'category': c.category,
    'quantity': c.quantity,
    'storageLocation': c.storageLocation,
    'supplier': c.supplier,
    'purchaseDate': c.purchaseDate?.toIso8601String(),
    'cost': c.cost,
    'datasheetPath': c.datasheetPath,
    'photoPath': c.photoPath,
    'notes': c.notes,
  };

  Future<ElectronicComponent> _mapToComponent(Map<String, dynamic> row, Database db) async {
    final category = row['category'] as String;
    final paramsRow = await db.query('component_params', where: 'componentId = ?', whereArgs: [row['id']]);
    final params = paramsRow.isNotEmpty ? jsonDecode(paramsRow.first['params'] as String) as Map<String, dynamic> : <String, dynamic>{};

    switch (category) {
      case 'MOSFET':
        return Mosfet(
          id: row['id'],
          partNumber: row['partNumber'],
          manufacturer: row['manufacturer'],
          description: row['description'] ?? '',
          package: row['package'] ?? '',
          quantity: row['quantity'] ?? 0,
          storageLocation: row['storageLocation'],
          supplier: row['supplier'],
          purchaseDate: row['purchaseDate'] != null ? DateTime.parse(row['purchaseDate']) : null,
          cost: row['cost'],
          datasheetPath: row['datasheetPath'],
          photoPath: row['photoPath'],
          notes: row['notes'],
          vdsMax: params['vdsMax']?.toDouble() ?? 0,
          idMax: params['idMax']?.toDouble() ?? 0,
          rdsOn10V: params['rdsOn10V']?.toDouble(),
          rdsOn4_5V: params['rdsOn4_5V']?.toDouble(),
          totalGateCharge: params['totalGateCharge']?.toDouble(),
          rthJunctionCase: params['rthJunctionCase']?.toDouble() ?? 0,
          channelType: params['channelType'] ?? 'N',
        );
      case 'Resistor':
        return Resistor(
          id: row['id'],
          partNumber: row['partNumber'],
          manufacturer: row['manufacturer'],
          description: row['description'] ?? '',
          package: row['package'] ?? '',
          quantity: row['quantity'] ?? 0,
          resistance: params['resistance']?.toDouble() ?? 0,
          tolerance: params['tolerance']?.toDouble() ?? 5,
          powerRating: params['powerRating']?.toDouble(),
        );
      case 'Capacitor':
        return Capacitor(
          id: row['id'],
          partNumber: row['partNumber'],
          manufacturer: row['manufacturer'],
          description: row['description'] ?? '',
          package: row['package'] ?? '',
          quantity: row['quantity'] ?? 0,
          capacitance: params['capacitance']?.toDouble() ?? 0,
          voltageRating: params['voltageRating']?.toDouble(),
          dielectric: params['dielectric'],
          esr: params['esr']?.toDouble(),
        );
      case 'Diode':
        return Diode(
          id: row['id'],
          partNumber: row['partNumber'],
          manufacturer: row['manufacturer'],
          description: row['description'] ?? '',
          package: row['package'] ?? '',
          quantity: row['quantity'] ?? 0,
          forwardVoltage: params['forwardVoltage']?.toDouble(),
          reverseVoltage: params['reverseVoltage']?.toDouble(),
          diodeType: params['diodeType'],
        );
      default:
        return Resistor(
          id: row['id'],
          partNumber: row['partNumber'],
          manufacturer: row['manufacturer'],
          description: row['description'] ?? '',
          package: row['package'] ?? '',
          resistance: 0,
        );
    }
  }
}
