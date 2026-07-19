class ExerciseSetModel {
  final String id;

  final double weight;

  final int reps;

  final bool completed;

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