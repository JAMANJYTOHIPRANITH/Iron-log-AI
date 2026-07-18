import 'package:flutter/material.dart';

import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/dashboard_card.dart';
import '../../../../shared/widgets/section_title.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "IronLog AI",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Good Evening 👋",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Forge Your Strongest Self",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Today's Overview",
            ),

            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.75,
              children: const [
                DashboardCard(
                  icon: Icons.local_fire_department,
                  title: "Streak",
                  value: "5 Days",
                  subtitle: "Keep Going",
                ),
                DashboardCard(
                  icon: Icons.fitness_center,
                  title: "Workout",
                  value: "Chest",
                  subtitle: "Today's Split",
                ),
                DashboardCard(
                  icon: Icons.restaurant,
                  title: "Protein",
                  value: "72g",
                  subtitle: "Goal 160g",
                ),
                DashboardCard(
                  icon: Icons.water_drop,
                  title: "Water",
                  value: "2.2L",
                  subtitle: "Goal 4L",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}