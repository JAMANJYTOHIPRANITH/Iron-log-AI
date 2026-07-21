import '../../../../core/database/database_service.dart';
import '../models/workout_model.dart';

class WorkoutRepository {
  final DatabaseService _databaseService = DatabaseService.instance;

  Future<void> addWorkout(WorkoutModel workout) async {
    await _databaseService.insertWorkout(
      label: workout.muscleGroup,
      status: workout.status.name,
      createdAt: workout.date.toIso8601String(),
      startedAt: workout.startedAt?.toIso8601String(),
      finishedAt: workout.finishedAt?.toIso8601String(),
    );
  }

  Future<List<Map<String, dynamic>>> getAllWorkouts() async {
    return await _databaseService.getAllWorkouts();
  }
}