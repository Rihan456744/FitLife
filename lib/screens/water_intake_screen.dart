import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../core/colors.dart';
import '../services/water_service.dart';

class WaterIntakeScreen extends StatefulWidget {
  const WaterIntakeScreen({super.key});

  @override
  State<WaterIntakeScreen> createState() => _WaterIntakeScreenState();
}

class _WaterIntakeScreenState extends State<WaterIntakeScreen>
    with SingleTickerProviderStateMixin {
  final int oneGlassMl = 250;

  int consumedMl = 0;
  late AnimationController _lottieController;

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _load();
  }

  Future<void> _load() async {
    await WaterService.loadGoal();
    consumedMl = await WaterService.getWater();
    _syncAnimation();
    setState(() {});
  }

  void addWater() async {
    await WaterService.addWater(oneGlassMl);
    consumedMl = await WaterService.getWater();
    _syncAnimation();
    setState(() {});
  }

  void removeWater() async {
    await WaterService.undoWater(oneGlassMl);
    consumedMl = await WaterService.getWater();
    _syncAnimation();
    setState(() {});
  }

  double get progress =>
      (consumedMl / WaterService.dailyGoal).clamp(0.0, 1.0);

  int get glassesDrank => (consumedMl / oneGlassMl).round();
  int get totalGlasses =>
      (WaterService.dailyGoal / oneGlassMl).round();

  void _syncAnimation() {
    _lottieController.animateTo(
      progress,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Water Intake",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(
                height: 260,
                child: Lottie.asset(
                  "assets/animations/glass_of_water.json",
                  controller: _lottieController,
                  repeat: false,
                  fit: BoxFit.contain,
                  onLoaded: (c) {
                    _lottieController.duration = c.duration;
                    _syncAnimation();
                  },
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "$consumedMl ml",
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "of ${WaterService.dailyGoal} ml daily goal",
                style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 20),

              LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: Colors.white12,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Colors.blueAccent,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                "$glassesDrank / $totalGlasses glasses",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        removeWater();
                        Navigator.pop(context, true);
                      },
                      style: OutlinedButton.styleFrom(
                        side:
                        const BorderSide(color: Colors.blueAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Undo",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        addWater();
                        Navigator.pop(context, true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "+ Add Water",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }
}
