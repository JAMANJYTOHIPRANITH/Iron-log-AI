import '../models/workout_model.dart';

class WorkoutRepository {
  final List<WorkoutModel> _workouts = [];

  List<WorkoutModel> getAllWorkouts() {
    return _workouts;
  }

  void addWorkout(WorkoutModel workout) {
    _workouts.add(workout);
  }

  void deleteWorkout(String id) {
    _workouts.removeWhere((workout) => workout.id == id);
  }
}