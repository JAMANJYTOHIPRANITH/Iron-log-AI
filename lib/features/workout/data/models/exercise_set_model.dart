class ExerciseSetModel {
  final String id;

  final double weight;

  final int reps;

  final bool isCompleted;

  final int restSeconds;

  final String? notes;

  const ExerciseSetModel({
    required this.id,
    required this.weight,
    required this.reps,
    required this.completed,
    required this.restSeconds,
    this.notes,
  });
}