import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class BicepsExerciseScreen extends StatelessWidget {
  const BicepsExerciseScreen({super.key});

  final List<Map<String, String>> bicepsExercises = const [
    {
      "name": "Curls",
      "image": "assets/images/exercises/curls.png",
    },
    {
      "name": "Preacher Curls",
      "image": "assets/images/exercises/preacher_curls.png",
    },
    {
      "name": "Barbell Curls",
      "image": "assets/images/exercises/barbell_curls.png",
    },
    {
      "name": "Hammer Curls",
      "image": "assets/images/exercises/hammer_curls.png",
    },
    {
      "name": "Cable Biceps Curl",
      "image": "assets/images/exercises/cable_biceps_curl.png",
    },
    {
      "name": "Underhand Bench Bicep Curls",
      "image": "assets/images/exercises/underhand_bench_bicep_curls.png",
    },
    {
      "name": "Concentration Curls",
      "image": "assets/images/exercises/concentration_curls.png",
    },
    {
      "name": "Machine Bicep Curl",
      "image": "assets/images/exercises/machine_bicep_curl.png",
    },
    {
      "name": "EZ Bar Bicep Curl",
      "image": "assets/images/exercises/ez_bar_bicep_curl.png",
    },
    {
      "name": "Low Pulley Cable Curls",
      "image": "assets/images/exercises/low_pulley_cable_curls.png",
    },
    {
      "name": "Spider Curls",
      "image": "assets/images/exercises/spider_curls.png",
    },
    {
      "name": "Cross Body Hammer Curl",
      "image": "assets/images/exercises/cross_body_hammer_curl.png",
    },
    {
      "name": "Squatting Cable Curl",
      "image": "assets/images/exercises/squatting_cable_curl.png",
    },
    {
      "name": "Incline Inner Biceps Curl",
      "image": "assets/images/exercises/incline_inner_biceps_curl.png",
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
          "Biceps",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: bicepsExercises.length,
        itemBuilder: (context, index) {
          final exercise = bicepsExercises[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(
                    muscle: "Biceps",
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
