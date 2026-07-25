import 'package:flutter/material.dart';

enum QuickAction {
  startWorkout,
  logMeal,
  addWater,
}

class QuickActionSheet extends StatelessWidget {
  final ValueChanged<QuickAction> onSelected;

  const QuickActionSheet({
    super.key,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      decoration: const BoxDecoration(
        color: Color(0xFF181818),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 45,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            _tile(
              icon: Icons.fitness_center,
              title: "Start Workout",
              onTap: () => onSelected(QuickAction.startWorkout),
            ),

            _tile(
              icon: Icons.restaurant,
              title: "Log Meal",
              onTap: () => onSelected(QuickAction.logMeal),
            ),

            _tile(
              icon: Icons.water_drop,
              title: "Add Water",
              onTap: () => onSelected(QuickAction.addWater),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        icon,
        color: Colors.amber,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      onTap: onTap,
    );
  }
}