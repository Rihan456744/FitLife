import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/colors.dart';
import '../services/water_service.dart';
import '../services/notification_service.dart';
import 'water_intake_screen.dart';

class DietScreen extends StatefulWidget {
  const DietScreen({super.key});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  int mealsPerDay = 4;
  String expandedDay = "";

  int waterConsumed = 0;
  double waterProgress = 0.0;

  String dietType = "Veg";
  int dailyCalories = 2000;

  Map<String, List<Map<String, dynamic>>> weeklyPlan = {};

  // ================= INIT =================

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    // ✅ MIDNIGHT RESET CHECK
    await WaterService.resetIfNewDay();

    // ✅ LOAD USER DATA
    await _loadDietPreferences();
    await WaterService.loadGoal();

    // ✅ DIET PLAN
    weeklyPlan = generateWeeklyPlan();

    // ✅ LOAD WATER
    await _loadWater();

    // ✅ START DAILY REMINDERS (AFTER EVERYTHING IS READY)
    NotificationService.scheduleDailyWaterReminders();

    setState(() {});
  }

  Future<void> _loadDietPreferences() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('diet')
        .doc('preferences')
        .get();

    if (!doc.exists) return;

    dietType = doc['dietType'];
    dailyCalories = doc['dailyCalories'];
  }

  Future<void> _loadWater() async {
    final consumed = await WaterService.getWater();

    setState(() {
      waterConsumed = consumed;
      waterProgress =
          (waterConsumed / WaterService.dailyGoal).clamp(0.0, 1.0);
    });

    // ✅ AUTO-CANCEL WHEN GOAL REACHED
    if (waterConsumed >= WaterService.dailyGoal) {
      NotificationService.cancelWaterReminders();
    }
  }

  // ================= FOOD LOGIC (UNCHANGED) =================

  Map<String, dynamic> food(
      String name, String image, int calories, int protein, int carbs) {
    return {
      "name": name,
      "image": image,
      "calories": calories,
      "protein": protein,
      "carbs": carbs,
    };
  }

  final vegBreakfast = [
    ["Poha", "poha.jpg", 250, 8, 45],
    ["Upma", "upma.jpg", 260, 7, 40],
    ["Oats", "oats.jpg", 280, 10, 45],
    ["Dosa", "dosa.jpg", 300, 9, 50],
  ];

  final vegLunch = [
    ["Roti + Sabji", "roti_sabji.jpg", 420, 14, 60],
    ["Dal Rice", "dal_rice.jpg", 430, 18, 65],
    ["Rajma Rice", "rajma_rice.jpg", 450, 20, 70],
  ];

  final vegSnacks = [
    ["Fruits", "fruits.jpg", 180, 4, 30],
    ["Nuts", "nuts.jpg", 200, 6, 15],
  ];

  final vegDinner = [
    ["Paneer + Veg", "paneer.jpg", 380, 28, 20],
    ["Veg Khichdi", "veg_khichdi.jpg", 350, 14, 50],
  ];

  final nonVegAdditions = [
    ["Egg Omelette", "egg.jpg", 320, 22, 5],
    ["Chicken Curry", "chicken.jpg", 450, 35, 10],
    ["Fish Fry", "fish.jpg", 380, 30, 5],
  ];

  Map<String, dynamic> pick(List list) {
    final i = list[Random().nextInt(list.length)];
    return food(i[0], "assets/images/food/${i[1]}", i[2], i[3], i[4]);
  }

  List<Map<String, dynamic>> buildDayMeals() {
    final meals = <Map<String, dynamic>>[];

    meals.add({"time": "Breakfast", ...pick(vegBreakfast)});
    meals.add({"time": "Lunch", ...pick(vegLunch)});
    meals.add({"time": "Snacks", ...pick(vegSnacks)});
    meals.add({
      "time": "Dinner",
      ...(dietType == "Veg"
          ? pick(vegDinner)
          : pick([...vegDinner, ...nonVegAdditions]))
    });

    return meals;
  }

  Map<String, List<Map<String, dynamic>>> generateWeeklyPlan() {
    final days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday"
    ];

    final plan = <String, List<Map<String, dynamic>>>{};
    for (final d in days) {
      plan[d] = buildDayMeals();
    }
    return plan;
  }

  Map<String, int> totals(List<Map<String, dynamic>> meals) {
    int c = 0, p = 0, carb = 0;
    for (final m in meals) {
      c += m['calories'] as int;
      p += m['protein'] as int;
      carb += m['carbs'] as int;
    }
    return {"cal": c, "pro": p, "carb": carb};
  }
  // ================= UI (UNCHANGED) =================

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Diet Plan",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: screenHeight * 0.5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: waterCard(context),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: weeklyPlan.entries
                      .map((e) => dayCard(e.key, e.value))
                      .toList(),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget waterCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 160,
            child: Lottie.asset(
              "assets/animations/glass_of_water.json",
              controller: AlwaysStoppedAnimation(waterProgress),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Water Intake",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Text(
            "$waterConsumed ml drank",
            style: const TextStyle(
              fontSize: 20,
              color: Colors.blueAccent,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "${WaterService.dailyGoal - waterConsumed} ml remaining",
            style: const TextStyle(color: AppColors.grey),
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: waterProgress,
            minHeight: 10,
            backgroundColor: Colors.white12,
            valueColor:
            const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WaterIntakeScreen(),
                ),
              );
              _loadWater();
            },
            child: const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.add, color: Colors.white, size: 30),
            ),
          ),
        ],
      ),
    );
  }

  Widget dayCard(String day, List<Map<String, dynamic>> meals) {
    final open = expandedDay == day;
    final t = totals(meals);

    return GestureDetector(
      onTap: () => setState(() => expandedDay = open ? "" : day),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right,
                    color: Colors.white54),
              ],
            ),
            if (open) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  stat("Calories", "${t['cal']}"),
                  stat("Protein", "${t['pro']} g"),
                  stat("Carbs", "${t['carb']} g"),
                ],
              ),
              const SizedBox(height: 14),
              ...meals.map(mealTile),
            ],
          ],
        ),
      ),
    );
  }

  Widget stat(String label, String val) {
    return Column(
      children: [
        Text(val,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        Text(label, style: const TextStyle(color: AppColors.grey)),
      ],
    );
  }

  Widget mealTile(Map<String, dynamic> m) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              m['image'],
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${m['time']} • ${m['name']}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "${m['calories']} kcal • P ${m['protein']}g • C ${m['carbs']}g",
                  style: const TextStyle(color: AppColors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
