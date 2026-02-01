import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ShouldersExerciseScreen extends StatelessWidget {
  const ShouldersExerciseScreen({super.key});

  final List<Map<String, String>> shouldersExercises = const [
    {
      "name": "Overhead Press",
      "image": "assets/images/exercises/overhead_press.png",
    },
    {
      "name": "Dumbbell Shoulder Press",
      "image": "assets/images/exercises/dumbbell_shoulder_press.png",
    },
    {
      "name": "Lateral Raises",
      "image": "assets/images/exercises/lateral_raises.png",
    },
    {
      "name": "Front Raises",
      "image": "assets/images/exercises/front_raises.png",
    },
    {
      "name": "Arnold Press",
      "image": "assets/images/exercises/arnold_press.png",
    },
    {
      "name": "Face Pulls",
      "image": "assets/images/exercises/face_pulls.png",
    },
    {
      "name": "Dumbbell Shrugs",
      "image": "assets/images/exercises/dumbbell_shrugs.png",
    },
    {
      "name": "Upright Rows",
      "image": "assets/images/exercises/upright_rows.png",
    },
    {
      "name": "Reverse Flys",
      "image": "assets/images/exercises/reverse_flys.png",
    },
    {
      "name": "Push Press",
      "image": "assets/images/exercises/push_press.png",
    },
    {
      "name": "Cable Lateral Raises",
      "image": "assets/images/exercises/cable_lateral_raises.png",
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
          "Shoulders",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: shouldersExercises.length,
        itemBuilder: (context, index) {
          final exercise = shouldersExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Shoulders",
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
