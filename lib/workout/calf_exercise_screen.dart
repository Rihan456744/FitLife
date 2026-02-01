import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class CalfExerciseScreen extends StatelessWidget {
  const CalfExerciseScreen({super.key});

  final List<Map<String, String>> calfExercises = const [
    {
      "name": "Standing Calf Raises",
      "image": "assets/images/exercises/standing_calf_raises.png",
    },
    {
      "name": "Seated Calf Raises",
      "image": "assets/images/exercises/seated_calf_raises.png",
    },
    {
      "name": "Jump Rope",
      "image": "assets/images/exercises/jump_rope.png",
    },
    {
      "name": "Box Jumps",
      "image": "assets/images/exercises/box_jumps.png",
    },
    {
      "name": "Single-Leg Calf Raises",
      "image": "assets/images/exercises/single_leg_calf_raises.png",
    },
    {
      "name": "Step-Ups",
      "image": "assets/images/exercises/step_ups.png",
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
          "Calf",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: calfExercises.length,
        itemBuilder: (context, index) {
          final exercise = calfExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Calf",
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
