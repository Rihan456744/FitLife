import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class TricepsExerciseScreen extends StatelessWidget {
  const TricepsExerciseScreen({super.key});

  final List<Map<String, String>> tricepsExercises = const [
    {
      "name": "Dips",
      "image": "assets/images/exercises/dips.png",
    },
    {
      "name": "Both Arms Triceps Extension",
      "image": "assets/images/exercises/both_arms_triceps_extension.png",
    },
    {
      "name": "One Arm Triceps Extension",
      "image": "assets/images/exercises/one_arm_triceps_extension.png",
    },
    {
      "name": "Overhead Triceps Extension",
      "image": "assets/images/exercises/overhead_triceps_extension.png",
    },
    {
      "name": "Tricep Kickbacks",
      "image": "assets/images/exercises/tricep_kickbacks.png",
    },
    {
      "name": "Skull Crushers",
      "image": "assets/images/exercises/skull_crushers.png",
    },
    {
      "name": "Rope Pushdowns",
      "image": "assets/images/exercises/rope_pushdowns.png",
    },
    {
      "name": "Diamond Push-Ups",
      "image": "assets/images/exercises/diamond_pushups.png",
    },
    {
      "name": "Close-Grip Push-Ups",
      "image": "assets/images/exercises/close_grip_pushups.png",
    },
    {
      "name": "Reverse Pushdowns",
      "image": "assets/images/exercises/reverse_pushdowns.png",
    },
    {
      "name": "Triceps Dips on Bench",
      "image": "assets/images/exercises/triceps_dips_on_bench.png",
    },
    {
      "name": "Close Grip Bench Press",
      "image": "assets/images/exercises/close_grip_bench_press.png",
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
          "Triceps",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: tricepsExercises.length,
        itemBuilder: (context, index) {
          final exercise = tricepsExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Triceps",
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
