import 'package:flutter/material.dart';
import '../widgets/exercise_card.dart';
import '../../data/workout_templates.dart';
import '../../domain/models/exercise_model.dart';
class WorkoutSessionPage extends StatelessWidget {
  final String muscleGroup;

  const WorkoutSessionPage({
    super.key,
    required this.muscleGroup,
  });
  List<ExerciseModel> get exercises {
  switch (muscleGroup) {
    case "Chest":
      return chestWorkout;

    case "Back":
      return backWorkout;

    case "Shoulders":
      return shoulderWorkout;

    case "Arms":
      return armWorkout;

    case "Legs":
      return legWorkout;

    default:
      return [];
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(muscleGroup),
      ),
     body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "$muscleGroup Workout",
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 6),

      const Text(
        "Ready to train?",
        style: TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),

      const SizedBox(height: 24),

      Expanded(
  child: ListView.builder(
    itemCount: exercises.length,
    itemBuilder: (context, index) {
      return ExerciseCard(
        exercise: exercises[index],
      );
    },
  ),
),
      SizedBox(
        width: double.infinity,
        height: 58,
        child: FilledButton(
          onPressed: () {},
          child: const Text(
            "FINISH WORKOUT",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ],
  ),
),
    );
  }
}