import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../core/constants/constants.dart';

/// Main SQLite database manager.
class AppDatabase {
  Database? _db;

  Future<Database> get database async {
    _db ??= await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.databaseName);

    return openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Components table
    await db.execute('''
      CREATE TABLE components (
        id TEXT PRIMARY KEY,
        partNumber TEXT NOT NULL,
        manufacturer TEXT NOT NULL,
        description TEXT,
        package TEXT,
        category TEXT NOT NULL,
        quantity INTEGER DEFAULT 0,
        storageLocation TEXT,
        supplier TEXT,
        purchaseDate TEXT,
        cost REAL,
        datasheetPath TEXT,
        photoPath TEXT,
        notes TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP,
        updatedAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // Component-specific parameters (JSON blob)
    await db.execute('''
      CREATE TABLE component_params (
        componentId TEXT PRIMARY KEY,
        params TEXT NOT NULL,
        FOREIGN KEY (componentId) REFERENCES components(id) ON DELETE CASCADE
      )
    ''');

    // Datasheets table
    await db.execute('''
      CREATE TABLE datasheets (
        id TEXT PRIMARY KEY,
        partNumber TEXT NOT NULL,
        manufacturer TEXT,
        title TEXT,
        filePath TEXT NOT NULL,
        extractedParams TEXT,
        extractedImages TEXT,
        pageCount INTEGER,
        importedAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // Favorites table
    await db.execute('''
      CREATE TABLE favorites (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        referenceId TEXT NOT NULL,
        title TEXT NOT NULL,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // History table
    await db.execute('''
      CREATE TABLE history (
        id TEXT PRIMARY KEY,
        module TEXT NOT NULL,
        action TEXT NOT NULL,
        params TEXT,
        result TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // Projects table
    await db.execute('''
      CREATE TABLE projects (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        components TEXT,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP,
        updatedAt TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');

    // Create indexes
    await db.execute('CREATE INDEX idx_components_category ON components(category)');
    await db.execute('CREATE INDEX idx_components_partNumber ON components(partNumber)');
    await db.execute('CREATE INDEX idx_history_module ON history(module)');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle future migrations here
  }

  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
