import 'package:sqflite/sqflite.dart';

import 'database_helper.dart';
import 'tables.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();

  Future<int> insertWorkout({
    required String label,
    required String status,
    required String createdAt,
    String? startedAt,
    String? finishedAt,
  }) async {
    final Database db = await DatabaseHelper.instance.database;

    return await db.insert(
      DBTables.workoutTable,
      {
        'label': label,
        'status': status,
        'started_at': startedAt,
        'finished_at': finishedAt,
        'created_at': createdAt,
      },
    );
  }

  Future<List<Map<String, dynamic>>> getAllWorkouts() async {
    final Database db = await DatabaseHelper.instance.database;

    return await db.query(
      DBTables.workoutTable,
      orderBy: 'created_at DESC',
    );
  }
}