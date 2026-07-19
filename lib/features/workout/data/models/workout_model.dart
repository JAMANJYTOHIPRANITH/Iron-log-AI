import 'exercise_model.dart';
class WorkoutModel {
  
  final String id;

  final DateTime date;

  final String muscleGroup;

  final int duration;

  final bool completed;

  final List<ExerciseModel> exercises;

  const WorkoutModel({
    required this.id,
    required this.date,
    required this.muscleGroup,
    required this.duration,
    required this.completed,
    required this.exercises,
  });
}