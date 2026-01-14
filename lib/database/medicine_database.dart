import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/medicine_model.dart';

/// Database helper class for managing SQLite operations
class MedicineDatabase {
  static final MedicineDatabase instance = MedicineDatabase._init();
  static Database? _database;

  MedicineDatabase._init();

  /// Get database instance, create if doesn't exist
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('medicines.db');
    return _database!;
  }

  /// Initialize database and create tables
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  /// Create medicines table
  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE medicines (
        id $idType,
        name $textType,
        dose $textType,
        time $textType
      )
    ''');
  }

  /// Insert a new medicine into the database
  Future<Medicine> create(Medicine medicine) async {
    final db = await instance.database;
    final id = await db.insert('medicines', medicine.toMap());
    return medicine.copyWith(id: id);
  }

  /// Read a single medicine by id
  Future<Medicine?> readMedicine(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'medicines',
      columns: ['id', 'name', 'dose', 'time'],
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Medicine.fromMap(maps.first);
    } else {
      return null;
    }
  }

  /// Read all medicines from database, sorted by time
  Future<List<Medicine>> readAllMedicines() async {
    final db = await instance.database;
    const orderBy = 'time ASC';

    final result = await db.query('medicines', orderBy: orderBy);
    return result.map((json) => Medicine.fromMap(json)).toList();
  }

  /// Update an existing medicine
  Future<int> update(Medicine medicine) async {
    final db = await instance.database;
    return db.update(
      'medicines',
      medicine.toMap(),
      where: 'id = ?',
      whereArgs: [medicine.id],
    );
  }

  /// Delete a medicine by id
  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'medicines',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Close database connection
  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
