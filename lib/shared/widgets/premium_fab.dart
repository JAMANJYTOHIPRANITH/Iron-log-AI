import 'package:flutter/material.dart';

class PremiumFab extends StatelessWidget {
  final VoidCallback onPressed;

  const PremiumFab({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE082),
              Color(0xFFFFC107),
              Color(0xFFFFA000),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFC107).withOpacity(0.35),
              blurRadius: 18,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: 34,
            weight: 800,
          ),
        ),
      ),
    );
  }
}