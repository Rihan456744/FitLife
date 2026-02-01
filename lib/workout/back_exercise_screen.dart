import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class BackExerciseScreen extends StatelessWidget {
  const BackExerciseScreen({super.key});

  final List<Map<String, String>> backExercises = const [
    {
      "name": "Pull Ups",
      "image": "assets/images/exercises/pull_ups.png",
    },
    {
      "name": "Bent Over Barbell Rows",
      "image": "assets/images/exercises/bent_over_barbell_rows.png",
    },
    {
      "name": "Lat Pulldowns",
      "image": "assets/images/exercises/lat_pulldowns.png",
    },
    {
      "name": "Back Pulldowns",
      "image": "assets/images/exercises/back_pulldowns.png",
    },
    {
      "name": "Parallel Grip Lat Pulldowns",
      "image": "assets/images/exercises/parallel_grip_lat_pulldowns.png",
    },
    {
      "name": "Close Grip Lat Pulldowns",
      "image": "assets/images/exercises/close_grip_lat_pulldowns.png",
    },
    {
      "name": "Seated Cable Rows",
      "image": "assets/images/exercises/seated_cable_rows.png",
    },
    {
      "name": "T Bar Rows",
      "image": "assets/images/exercises/t_bar_rows.png",
    },
    {
      "name": "Single Arm Dumbbell Rows",
      "image": "assets/images/exercises/single_arm_dumbbell_rows.png",
    },
    {
      "name": "Bent Over Pulley Pullover",
      "image": "assets/images/exercises/bent_over_pulley_pullover.png",
    },
    {
      "name": "Dumbbell Push-up Row",
      "image": "assets/images/exercises/dumbbell_pushup_row.png",
    },
    {
      "name": "Dumbbell Pullover",
      "image": "assets/images/exercises/dumbbell_pullover.png",
    },
    {
      "name": "Deadlift",
      "image": "assets/images/exercises/deadlift.png",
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
          "Back",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: backExercises.length,
        itemBuilder: (context, index) {
          final exercise = backExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Back",
                    exercise: exercise["name"]!,
                    image: exercise["image"]!,
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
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
