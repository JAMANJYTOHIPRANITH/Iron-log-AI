import 'package:flutter/material.dart';

import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/workout/presentation/pages/workout_selection_page.dart';
import '../shared/widgets/custom_bottom_navigation.dart';
import '../shared/widgets/premium_fab.dart';
import '../shared/widgets/quick_action_sheet.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  bool _menuOpen = false;

  final List<Widget> _pages = const [
    DashboardPage(),
    Center(child: Text("Workout")),
    Center(child: Text("Diet")),
    Center(child: Text("Progress")),
    Center(child: Text("Profile")),
  ];

  Future<void> _openMenu() async {
    if (_menuOpen) return;

    setState(() {
      _menuOpen = true;
    });

    final QuickAction? action = await showModalBottomSheet<QuickAction>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return QuickActionSheet(
          onSelected: (selected) {
            Navigator.pop(context, selected);
          },
        );
      },
    );

    if (!mounted) return;

    setState(() {
      _menuOpen = false;
    });

    switch (action) {
      case QuickAction.startWorkout:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const WorkoutSelectionPage(),
          ),
        );
        break;

      case QuickAction.logMeal:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Log Meal - Coming Soon")),
        );
        break;

      case QuickAction.addWater:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Add Water - Coming Soon")),
        );
        break;

      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      floatingActionButton: PremiumFab(
        isOpen: _menuOpen,
        onPressed: _openMenu,
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}