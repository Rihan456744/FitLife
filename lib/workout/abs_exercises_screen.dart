import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class AbsExerciseScreen extends StatelessWidget {
  const AbsExerciseScreen({super.key});

  final List<Map<String, String>> absExercises = const [
    {
      "name": "Crunches",
      "image": "assets/images/exercises/crunches.png",
    },
    {
      "name": "Planks",
      "image": "assets/images/exercises/planks.png",
    },
    {
      "name": "Leg Raises",
      "image": "assets/images/exercises/leg_raises.png",
    },
    {
      "name": "Bicycle Crunches",
      "image": "assets/images/exercises/bicycle_crunches.png",
    },
    {
      "name": "Mountain Climbers",
      "image": "assets/images/exercises/mountain_climbers.png",
    },
    {
      "name": "Russian Twists",
      "image": "assets/images/exercises/russian_twists.png",
    },
    {
      "name": "Hanging Leg Raises",
      "image": "assets/images/exercises/hanging_leg_raises.png",
    },
    {
      "name": "Ab Wheel Rollouts",
      "image": "assets/images/exercises/ab_wheel_rollouts.png",
    },
    {
      "name": "Side Planks",
      "image": "assets/images/exercises/side_planks.png",
    },
    {
      "name": "Flutter Kicks",
      "image": "assets/images/exercises/flutter_kicks.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Abs",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: absExercises.length,
        itemBuilder: (context, index) {
          final exercise = absExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Abs",
                    exercise: exercise["name"]!,
                    image: exercise["image"]!,
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  // inside Row children
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: Image.asset(
                      exercise["image"]!,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      exercise["name"]!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
