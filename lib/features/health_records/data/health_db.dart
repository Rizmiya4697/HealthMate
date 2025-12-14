// lib/features/health_records/data/health_db.dart

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'health_record_model.dart';

class HealthDB {
  static final HealthDB instance = HealthDB._init();
  static Database? _database;

  HealthDB._init();

  /// Prevent DB usage on Web / Windows
  bool get _isAndroid =>
      !kIsWeb && Platform.isAndroid;

  Future<Database> get database async {
    if (!_isAndroid) {
      throw Exception("SQLite not supported on this platform");
    }

    if (_database != null) return _database!;

    _database = await _initDB('health_records_v3.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE health_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        steps INTEGER,
        calories INTEGER,
        water INTEGER
      )
    ''');

    final today = DateTime.now().toIso8601String().substring(0, 10);

    await db.insert('health_records', {
      'date': today,
      'steps': 6000,
      'calories': 250,
      'water': 1500,
    });
  }

  Future<int> insertRecord(HealthRecord record) async {
    final db = await database;
    return db.insert('health_records', record.toMap());
  }

  Future<List<HealthRecord>> getRecords() async {
    final db = await database;
    final result =
        await db.query('health_records', orderBy: 'date DESC');

    return result.map((e) => HealthRecord.fromMap(e)).toList();
  }

  Future<int> updateRecord(HealthRecord record) async {
    final db = await database;
    return db.update(
      'health_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> deleteRecord(int id) async {
    final db = await database;
    return db.delete(
      'health_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<HealthRecord>> searchByDate(String date) async {
    final db = await database;
    final result = await db.query(
      'health_records',
      where: 'date LIKE ?',
      whereArgs: ['%$date%'],
    );

    return result.map((e) => HealthRecord.fromMap(e)).toList();
  }
}
