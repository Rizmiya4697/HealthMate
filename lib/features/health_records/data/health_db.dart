// lib/features/health_records/data/health_db.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'health_record_model.dart';

class HealthDB {
  static final HealthDB instance = HealthDB._init();
  static Database? _database;

  HealthDB._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB(
      'health_records_v3.db',
    ); // NEW DB → loads default data
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE health_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        steps INTEGER,
        calories INTEGER,
        water INTEGER
      )
    ''');

    // ⭐ Today's date (YYYY-MM-DD)
    final String today = DateTime.now().toString().substring(0, 10);

    // ⭐ Insert default record for TODAY
    await db.insert('health_records', {
      'date': today,
      'steps': 6000,
      'calories': 250,
      'water': 1500,
    });

    // ⭐ Sample record 1
    await db.insert('health_records', {
      'date': '2025-01-01',
      'steps': 5000,
      'calories': 200,
      'water': 1200,
    });

    // ⭐ Sample record 2
    await db.insert('health_records', {
      'date': '2025-01-02',
      'steps': 7500,
      'calories': 350,
      'water': 1600,
    });

    // ⭐ Sample record 3
    await db.insert('health_records', {
      'date': '2025-01-03',
      'steps': 9000,
      'calories': 400,
      'water': 1800,
    });
  }

  // ⭐ Insert new record
  Future<int> insertRecord(HealthRecord record) async {
    final db = await instance.database;
    return await db.insert('health_records', record.toMap());
  }

  // ⭐ Retrieve all records
  Future<List<HealthRecord>> getRecords() async {
    final db = await instance.database;
    final result = await db.query('health_records', orderBy: 'date DESC');
    return result.map((e) => HealthRecord.fromMap(e)).toList();
  }

  // ⭐ Update record
  Future<int> updateRecord(HealthRecord record) async {
    final db = await instance.database;
    return await db.update(
      'health_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  // ⭐ Delete record
  Future<int> deleteRecord(int id) async {
    final db = await instance.database;
    return await db.delete('health_records', where: 'id = ?', whereArgs: [id]);
  }

  // ⭐ Search records by date
  Future<List<HealthRecord>> searchByDate(String date) async {
    final db = await instance.database;
    final result = await db.query(
      'health_records',
      where: 'date LIKE ?',
      whereArgs: ['%$date%'],
    );

    return result.map((e) => HealthRecord.fromMap(e)).toList();
  }
}

