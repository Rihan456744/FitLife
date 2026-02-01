import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class ChestExerciseScreen extends StatelessWidget {
  const ChestExerciseScreen({super.key});

  final List<Map<String, String>> chestExercises = const [
    {
      "name": "Bench Press",
      "image": "assets/images/exercises/bench_press.png",
    },
    {
      "name": "Dumbbell Chest Press",
      "image": "assets/images/exercises/dumbbell_chest_press.png",
    },
    {
      "name": "Inclined Bench Press",
      "image": "assets/images/exercises/inclined_bench_press.png",
    },
    {
      "name": "Incline Dumbbell Press",
      "image": "assets/images/exercises/incline_dumbbell_press.png",
    },
    {
      "name": "Decline Bench Press",
      "image": "assets/images/exercises/decline_bench_press.png",
    },
    {
      "name": "Decline Dumbbell Press",
      "image": "assets/images/exercises/decline_dumbbell_press.png",
    },
    {
      "name": "Pec Deck Fly",
      "image": "assets/images/exercises/pec_deck_fly.png",
    },
    {
      "name": "Dumbbell Fly",
      "image": "assets/images/exercises/dumbbell_fly.png",
    },
    {
      "name": "Inclined Dumbbell Fly",
      "image": "assets/images/exercises/inclined_dumbbell_fly.png",
    },
    {
      "name": "Cable Fly",
      "image": "assets/images/exercises/cable_fly.png",
    },
    {
      "name": "Chest Dips",
      "image": "assets/images/exercises/chest_dips.png",
    },
    {
      "name": "Incline Push-Ups",
      "image": "assets/images/exercises/incline_pushups.png",
    },
    {
      "name": "Cross Bench Dumbbell Pullover",
      "image": "assets/images/exercises/cross_bench_dumbbell_pullover.png",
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
          "Chest",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: chestExercises.length,
        itemBuilder: (context, index) {
          final exercise = chestExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Chest",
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
