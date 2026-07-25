class WorkoutSet {
  final double weight;
  final int reps;
  bool completed;

  WorkoutSet({
    required this.weight,
    required this.reps,
    this.completed = false,
  });
}