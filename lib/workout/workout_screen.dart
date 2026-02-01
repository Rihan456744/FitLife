import 'package:flutter/material.dart';
import 'abs_exercises_screen.dart';
import 'back_exercise_screen.dart';
import 'biceps_exercise_screen.dart';
import 'calf_exercise_screen.dart';
import 'chest_exercise_screen.dart';
import 'forearms_exercise_screen.dart';
import 'legs_exercise_screen.dart';
import 'shoulders_exercise_screen.dart';
import 'triceps_exercise_screen.dart';
import 'history_screen.dart';


class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final muscles = [
      {
        "name": "Abs",
        "count": 10,
        "image": "assets/images/muscles/abs.png",
      },
      {
        "name": "Back",
        "count": 13,
        "image": "assets/images/muscles/back.png",
      },
      {
        "name": "Biceps",
        "count": 14,
        "image": "assets/images/muscles/biceps.png",
      },
      {
        "name": "Calf",
        "count": 6,
        "image": "assets/images/muscles/calf.png",
      },
      {
        "name": "Chest",
        "count": 14,
        "image": "assets/images/muscles/chest.png",
      },
      {
        "name": "Forearms",
        "count": 10,
        "image": "assets/images/muscles/forearms.png",
      },
      {
        "name": "Legs",
        "count": 11,
        "image": "assets/images/muscles/legs.png",
      },
      {
        "name": "Shoulder",
        "count": 11,
        "image": "assets/images/muscles/shoulder.png",
      },
      {
        "name": "Triceps",
        "count": 12,
        "image": "assets/images/muscles/triceps.png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Workout",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),



      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        itemCount: muscles.length,
        itemBuilder: (context, index) {
          final muscle = muscles[index];

          return InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () {
              if (muscle["name"] == "Abs") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AbsExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Back") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BackExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Biceps") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BicepsExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Calf") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CalfExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Chest") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChestExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Forearms") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ForearmsExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Legs") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LegsExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Shoulder") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ShouldersExerciseScreen(),
                  ),
                );
              } else if (muscle["name"] == "Triceps") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TricepsExerciseScreen(),
                  ),
                );
          }
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  // 🔹 ICON (NO GREY BACKGROUND NOW)
                  SizedBox(
                    width: 56,
                    height: 56,
                    child: Image.asset(
                      muscle["image"] as String,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          muscle["name"] as String,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${muscle["count"]} exercises",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.chevron_right,
                    color: Colors.black54,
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
