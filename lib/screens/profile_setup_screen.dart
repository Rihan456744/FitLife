import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/colors.dart';
import 'main_navigation_screen.dart';


class ProfileSetupScreen extends StatefulWidget {
  ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final PageController _controller = PageController();
  int currentStep = 0;

  // STEP 1
  String gender = "Male";
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  // STEP 2
  String goal = "Stay Fit";
  String activityLevel = "Beginner";
  String workoutsPerWeek = "4-5";

  bool loading = false;

  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (ageController.text.isEmpty ||
        heightController.text.isEmpty ||
        weightController.text.isEmpty) {
      showError("Please complete all fields");
      return;
    }

    setState(() => loading = true);

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set({
      "gender": gender,
      "age": int.parse(ageController.text),
      "height": int.parse(heightController.text),
      "weight": int.parse(weightController.text),
      "goal": goal,
      "activityLevel": activityLevel,
      "workoutsPerWeek": workoutsPerWeek,
      "profileCompleted": true,
      "createdAt": Timestamp.now(),
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
    );
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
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
                    (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: currentStep == index ? 26 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentStep == index
                        ? AppColors.lime
                        : AppColors.grey,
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
                onPageChanged: (index) {
                  setState(() => currentStep = index);
                },
                children: [
                  stepOne(),
                  stepTwo(),
                ],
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
                      saveProfile();
                    }
                  },
                  child: loading
                      ? const CircularProgressIndicator(
                    color: Colors.black,
                  )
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

  // ================= STEP 1 =================
  Widget stepOne() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: ListView(
        children: [
          title("About you", "Help us understand your body"),

          const SizedBox(height: 30),
          sectionTitle("Gender"),

          const SizedBox(height: 12),
          Row(
            children: [
              genderCard("Male", Icons.male),
              const SizedBox(width: 16),
              genderCard("Female", Icons.female),
            ],
          ),

          const SizedBox(height: 30),
          sectionTitle("Body details"),

          const SizedBox(height: 12),
          iconInput("Age", Icons.cake, ageController),
          const SizedBox(height: 14),
          iconInput("Height (cm)", Icons.height, heightController),
          const SizedBox(height: 14),
          iconInput("Weight (kg)", Icons.monitor_weight, weightController),
        ],
      ),
    );
  }

  // ================= STEP 2 =================
  Widget stepTwo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: ListView(
        children: [
          title("Your goals", "We’ll personalize your plan"),

          const SizedBox(height: 30),
          sectionTitle("Primary goal"),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              goalCard("Lose Weight", Icons.local_fire_department),
              goalCard("Build Muscle", Icons.fitness_center),
              goalCard("Stay Fit", Icons.favorite),
            ],
          ),

          const SizedBox(height: 30),
          sectionTitle("Experience level"),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              levelCard("Beginner", Icons.school),
              levelCard("Intermediate", Icons.trending_up),
              levelCard("Advanced", Icons.flash_on),
            ],
          ),

          const SizedBox(height: 30),
          sectionTitle("Workouts per week"),

          Wrap(
            spacing: 12,
            children: [
              freqCard("2-3"),
              freqCard("4-5"),
              freqCard("6"),
            ],
          ),
        ],
      ),
    );
  }

  // ================= UI HELPERS =================
  Widget title(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(color: AppColors.grey)),
      ],
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    );
  }

  Widget genderCard(String label, IconData icon) {
    final selected = gender == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => gender = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: selected ? AppColors.lime : AppColors.card,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Icon(icon,
                  size: 36,
                  color: selected ? Colors.black : Colors.white),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.black : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget iconInput(
      String hint, IconData icon, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          icon: Icon(icon, color: AppColors.grey),
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.grey),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget goalCard(String text, IconData icon) =>
      choiceCard(text, icon, goal == text,
              () => setState(() => goal = text));

  Widget levelCard(String text, IconData icon) =>
      choiceCard(text, icon, activityLevel == text,
              () => setState(() => activityLevel = text));

  Widget freqCard(String text) =>
      choiceCard("$text days", Icons.calendar_today,
          workoutsPerWeek == text,
              () => setState(() => workoutsPerWeek = text));

  Widget choiceCard(String text, IconData icon, bool selected,
      VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? AppColors.lime : AppColors.card,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 20,
                color: selected ? Colors.black : Colors.white),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
