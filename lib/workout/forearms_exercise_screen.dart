import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ForearmsExerciseScreen extends StatelessWidget {
  const ForearmsExerciseScreen({super.key});

  final List<Map<String, String>> forearmsExercises = const [
    {
      "name": "Wrist Curls",
      "image": "assets/images/exercises/wrist_curls.png",
    },
    {
      "name": "Reverse Wrist Curls",
      "image": "assets/images/exercises/reverse_wrist_curls.png",
    },
    {
      "name": "Farmers Walk",
      "image": "assets/images/exercises/farmers_walk.png",
    },
    {
      "name": "Plate Pinch",
      "image": "assets/images/exercises/plate_pinch.png",
    },
    {
      "name": "Finger Curls",
      "image": "assets/images/exercises/finger_curls.png",
    },
    {
      "name": "Behind-the-Back Barbell Wrist Curls",
      "image": "assets/images/exercises/behind_back_wrist_curls.png",
    },
    {
      "name": "Wrist Roller",
      "image": "assets/images/exercises/wrist_roller.png",
    },
    {
      "name": "Reverse Barbell Curls",
      "image": "assets/images/exercises/reverse_barbell_curls.png",
    },
    {
      "name": "Wrist Rotations with Dumbbells",
      "image": "assets/images/exercises/wrist_rotations_dumbbells.png",
    },
    {
      "name": "Rope Pulls",
      "image": "assets/images/exercises/rope_pulls.png",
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
          "Forearms",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: forearmsExercises.length,
        itemBuilder: (context, index) {
          final exercise = forearmsExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Forearms",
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
