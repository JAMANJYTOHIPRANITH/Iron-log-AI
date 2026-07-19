import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'tables.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initializeDatabase();
    return _database!;
  }

  Future<Database> _initializeDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, DBTables.databaseName);

    return await openDatabase(
      path,
      version: DBTables.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Workout Table
    await db.execute('''
      CREATE TABLE ${DBTables.workoutTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        label TEXT NOT NULL,
        status TEXT NOT NULL,
        started_at TEXT,
        finished_at TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Exercise Table
    await db.execute('''
      CREATE TABLE ${DBTables.exerciseTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        workout_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        muscle_group TEXT NOT NULL,
        exercise_order INTEGER NOT NULL,
        FOREIGN KEY(workout_id)
          REFERENCES ${DBTables.workoutTable}(id)
          ON DELETE CASCADE
      )
    ''');

    // Exercise Set Table
    await db.execute('''
      CREATE TABLE ${DBTables.exerciseSetTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        exercise_id INTEGER NOT NULL,
        set_number INTEGER NOT NULL,
        weight REAL NOT NULL,
        reps INTEGER NOT NULL,
        is_warmup INTEGER NOT NULL DEFAULT 0,
        completed INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        FOREIGN KEY(exercise_id)
          REFERENCES ${DBTables.exerciseTable}(id)
          ON DELETE CASCADE
      )
    ''');
  }
}