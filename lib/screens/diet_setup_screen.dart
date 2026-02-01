import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/colors.dart';
import 'main_navigation_screen.dart';

class DietSetupScreen extends StatefulWidget {
  const DietSetupScreen({super.key});

  @override
  State<DietSetupScreen> createState() => _DietSetupScreenState();
}

class _DietSetupScreenState extends State<DietSetupScreen> {
  final PageController _controller = PageController();
  int currentStep = 0;

  String dietType = "Veg";
  String goal = "Maintain";
  bool loading = false;

  Future<void> saveDietProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() => loading = true);

    final userDoc =
    await FirebaseFirestore.instance.collection('users').doc(user.uid).get();

    final d = userDoc.data()!;
    final int age = d['age'];
    final int height = d['height'];
    final int weight = d['weight'];
    final String gender = d['gender'];

    // 🔥 BMR
    double bmr = gender == "Male"
        ? (10 * weight + 6.25 * height - 5 * age + 5)
        : (10 * weight + 6.25 * height - 5 * age - 161);

    int calories = goal == "Weight Loss"
        ? (bmr - 400).round()
        : goal == "Muscle Gain"
        ? (bmr + 400).round()
        : bmr.round();

    int waterGoalMl = weight * 35; // 🔥 dynamic water

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('diet')
        .doc('preferences')
        .set({
      "dietType": dietType,
      "goal": goal,
      "dailyCalories": calories,
      "waterGoalMl": waterGoalMl,
      "dietSetupCompleted": true,
      "updatedAt": Timestamp.now(),
    });

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const MainNavigationScreen(initialIndex: 2),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // STEP INDICATOR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                2,
                    (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: currentStep == i ? 26 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color:
                    currentStep == i ? AppColors.lime : AppColors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => currentStep = i),
                children: [_stepOne(), _stepTwo()],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lime,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: loading
                      ? null
                      : () {
                    if (currentStep == 0) {
                      _controller.nextPage(
                        duration:
                        const Duration(milliseconds: 400),
                        curve: Curves.ease,
                      );
                    } else {
                      saveDietProfile();
                    }
                  },
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.black)
                      : Text(
                    currentStep == 0 ? "Continue" : "Finish",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepOne() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title("Diet Type", "Select your preference"),
          const SizedBox(height: 20),
          Row(
            children: [
              choice("Veg", dietType == "Veg",
                      () => setState(() => dietType = "Veg")),
              const SizedBox(width: 12),
              choice("Non-Veg", dietType == "Non-Veg",
                      () => setState(() => dietType = "Non-Veg")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepTwo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title("Goal", "Calories auto calculated"),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              choice("Weight Loss", goal == "Weight Loss",
                      () => setState(() => goal = "Weight Loss")),
              choice("Maintain", goal == "Maintain",
                      () => setState(() => goal = "Maintain")),
              choice("Muscle Gain", goal == "Muscle Gain",
                      () => setState(() => goal = "Muscle Gain")),
            ],
          ),
        ],
      ),
    );
  }

  Widget title(String t, String s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(t,
          style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white)),
      const SizedBox(height: 6),
      Text(s, style: const TextStyle(color: AppColors.grey)),
    ],
  );

  Widget choice(String text, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? AppColors.lime : AppColors.card,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: selected ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}
