import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class LegsExerciseScreen extends StatelessWidget {
  const LegsExerciseScreen({super.key});

  final List<Map<String, String>> legsExercises = const [
    {
      "name": "Squats",
      "image": "assets/images/exercises/squats.png",
    },
    {
      "name": "Lunges",
      "image": "assets/images/exercises/lunges.png",
    },
    {
      "name": "Leg Press",
      "image": "assets/images/exercises/leg_press.png",
    },
    {
      "name": "Bulgarian Split Squats",
      "image": "assets/images/exercises/bulgarian_split_squats.png",
    },
    {
      "name": "Glute Bridges",
      "image": "assets/images/exercises/glute_bridges.png",
    },
    {
      "name": "Leg Extension",
      "image": "assets/images/exercises/leg_extension.png",
    },
    {
      "name": "Reverse Leg Curls",
      "image": "assets/images/exercises/reverse_leg_curls.png",
    },
    {
      "name": "Wall Sits",
      "image": "assets/images/exercises/wall_sits.png",
    },
    {
      "name": "Sumo Squats",
      "image": "assets/images/exercises/sumo_squats.png",
    },
    {
      "name": "Deadlift",
      "image": "assets/images/exercises/deadlift.png",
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
          "Legs",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: legsExercises.length,
        itemBuilder: (context, index) {
          final exercise = legsExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Legs",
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
