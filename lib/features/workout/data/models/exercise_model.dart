import 'exercise_set_model.dart';
class ExerciseModel {
  final String id;

  final String name;

  final List<ExerciseSetModel> sets;

  final String? notes;

  const ExerciseModel({
    required this.id,
    required this.name,
    required this.sets,
    this.notes,
  });
}