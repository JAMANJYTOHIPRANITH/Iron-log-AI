import 'exercise_model.dart';
import 'workout_status.dart';

class WorkoutModel {
  final int? id;

  final DateTime date;

  final String muscleGroup;

  final WorkoutStatus status;

  final int duration;

  final bool isCompleted;

  final DateTime? startedAt;

  final DateTime? finishedAt;

  final List<ExerciseModel> exercises;

  const WorkoutModel({
    this.id,
    required this.date,
    required this.muscleGroup,
    required this.status,
    required this.duration,
    required this.isCompleted,
    this.startedAt,
    this.finishedAt,
    required this.exercises,
  });
}