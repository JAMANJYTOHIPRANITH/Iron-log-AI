import 'package:flutter/material.dart';
import 'workout_session_page.dart';
class WorkoutSelectionPage extends StatelessWidget {
  const WorkoutSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final workouts = [
      {"title": "Chest", "icon": Icons.fitness_center},
      {"title": "Back", "icon": Icons.accessibility_new},
      {"title": "Shoulders", "icon": Icons.sports_gymnastics},
      {"title": "Legs", "icon": Icons.directions_run},
      {"title": "Arms", "icon": Icons.sports_mma},
      {"title": "Custom Workout", "icon": Icons.add_circle_outline},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Start Workout"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Today's Training",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  final workout = workouts[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      leading: Icon(
                        workout["icon"] as IconData,
                        color: Colors.amber,
                        size: 30,
                      ),
                      title: Text(
                        workout["title"] as String,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => WorkoutSessionPage(
        muscleGroup: workout["title"] as String,
      ),
    ),
  );
},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}