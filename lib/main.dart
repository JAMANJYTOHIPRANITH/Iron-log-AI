import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/database/database_helper.dart';
import 'core/database/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper.instance.database;

  await DatabaseService.instance.insertWorkout(
    label: 'Chest Workout',
    status: 'started',
    createdAt: DateTime.now().toIso8601String(),
  );

  final workouts = await DatabaseService.instance.getAllWorkouts();

  debugPrint('========================');
  debugPrint('Saved Workouts');
  debugPrint(workouts.toString());
  debugPrint('========================');

  runApp(const IronLogApp());
}