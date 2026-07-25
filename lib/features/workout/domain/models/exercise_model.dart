import 'workout_set.dart';

class ExerciseModel {
  final String name;

  final List<WorkoutSet> sets;

  ExerciseModel({
    required this.name,
    List<WorkoutSet>? sets,
  }) : sets = sets ?? [];
}