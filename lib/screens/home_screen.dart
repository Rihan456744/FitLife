import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  // USER DATA
  String name = "User";
  int height = 0;
  int weight = 0;

  // PROGRESS DATA
  List<double> weightProgress = [];
  List<double> dietCalories = [];
  List<DateTime> workoutDates = [];

  int workoutsThisWeek = 0;
  int currentStreak = 0;

  // ANIMATION
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);

    _fadeController.forward();
    _setupRealtimeListeners();
  }

  void _setupRealtimeListeners() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final uid = user.uid;
    final firestore = FirebaseFirestore.instance;

    // USER INFO
    firestore.collection('users').doc(uid).snapshots().listen((doc) {
      if (!doc.exists) return;
      final d = doc.data()!;
      setState(() {
        name = d['name'] ?? "User";
        height = d['height'] ?? 0;
        weight = d['weight'] ?? 0;
      });
    });

    // WEIGHT LOGS
    firestore
        .collection('users')
        .doc(uid)
        .collection('weight_logs')
        .orderBy('date')
        .snapshots()
        .listen((snap) {
      setState(() {
        weightProgress = snap.docs
            .map<double>((e) => (e['weight'] as num).toDouble())
            .toList();
      });
    });

    // DIET LOGS
    firestore
        .collection('users')
        .doc(uid)
        .collection('diet_logs')
        .orderBy('date')
        .snapshots()
        .listen((snap) {
      setState(() {
        dietCalories = snap.docs
            .map<double>((e) => (e['caloriesConsumed'] as num).toDouble())
            .toList();
      });
    });

    // WORKOUT LOGS
    firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .snapshots()
        .listen((snap) {
      final dates = snap.docs.map((e) {
        final ts = e['date'] as Timestamp;
        final d = ts.toDate();
        return DateTime(d.year, d.month, d.day);
      }).toList();

      setState(() {
        workoutDates = dates;
        workoutsThisWeek = dates
            .where((d) =>
            d.isAfter(DateTime.now().subtract(const Duration(days: 7))))
            .length;
        currentStreak = _calculateStreak(dates);
      });
    });
  }

  // BMI
  double get bmi {
    if (height == 0) return 0;
    final h = height / 100;
    return weight / (h * h);
  }

  String get bmiStatus {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Color get bmiColor {
    if (bmi < 18.5) return Colors.blueAccent;
    if (bmi < 25) return Colors.greenAccent;
    if (bmi < 30) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  int _calculateStreak(List<DateTime> dates) {
    if (dates.isEmpty) return 0;
    final unique = dates.toSet().toList()
      ..sort((a, b) => b.compareTo(a));

    int streak = 0;
    DateTime day = DateTime.now();

    for (final d in unique) {
      if (_sameDay(d, day)) {
        streak++;
        day = day.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                "Welcome, $name",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Your fitness dashboard",
                style: TextStyle(color: AppColors.grey),
              ),

              const SizedBox(height: 24),
              _weeklyCalendar(),

              const SizedBox(height: 20),
              _streakCard(),

              const SizedBox(height: 28),
              _bodyOverview(),

              const SizedBox(height: 28),
              _sectionTitle("Weight Progress"),
              _chartBox(LineChart(_weightChart()), weightProgress.isEmpty,
                  "No weight data yet"),

              const SizedBox(height: 28),
              _sectionTitle("Workout Activity"),
              _chartBox(BarChart(_workoutChart()), workoutsThisWeek == 0,
                  "No workouts this week"),

              const SizedBox(height: 28),
              _sectionTitle("Diet Overview"),
              _chartBox(LineChart(_dietChart()), dietCalories.isEmpty,
                  "No calorie data yet"),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // UI WIDGETS

  Widget _weeklyCalendar() {
    final today = DateTime.now();
    final start = today.subtract(Duration(days: today.weekday - 1));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (i) {
          final day = start.add(Duration(days: i));
          final worked = workoutDates.any((d) => _sameDay(d, day));
          final isToday = _sameDay(day, today);

          return Column(
            children: [
              Text("MTWTFSS"[i],
                  style: const TextStyle(color: AppColors.grey)),
              const SizedBox(height: 6),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isToday
                      ? AppColors.lime
                      : worked
                      ? Colors.greenAccent.withOpacity(0.3)
                      : Colors.white12,
                ),
                child: Center(
                  child: Text(
                    "${day.day}",
                    style: TextStyle(
                      color: isToday ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _streakCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_fire_department,
              color: Colors.orangeAccent, size: 36),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Workout Streak",
                  style: TextStyle(color: AppColors.grey)),
              Text("$currentStreak days",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bodyOverview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _stat("Height", "$height cm"),
                _stat("Weight", "$weight kg"),
                _stat("BMI", bmi.toStringAsFixed(1)),
                _stat("Status", bmiStatus, bmiColor),
              ],
            ),
          ),
          CircularProgressIndicator(
            value: (bmi / 40).clamp(0.0, 1.0),
            strokeWidth: 8,
            color: bmiColor,
            backgroundColor: Colors.white12,
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, [Color? color]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text("$label: $value",
          style: TextStyle(color: color ?? Colors.white)),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(text,
        style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white));
  }

  Widget _chartBox(Widget chart, bool empty, String msg) {
    return Container(
      height: 220,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: empty
          ? Center(
          child:
          Text(msg, style: const TextStyle(color: AppColors.grey)))
          : chart,
    );
  }

  LineChartData _weightChart() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: weightProgress.isEmpty
              ? const [FlSpot(0, 1)]
              : List.generate(
            weightProgress.length,
                (i) => FlSpot(i.toDouble(), weightProgress[i]),
          ),
          isCurved: true,
          color: AppColors.lime,
          barWidth: 4,
          dotData: FlDotData(show: false),
        ),
      ],
    );
  }

  BarChartData _workoutChart() {
    return BarChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      barGroups: List.generate(
        7,
            (i) => BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: i < workoutsThisWeek ? 1 : 0.2,
              color: AppColors.lime,
              width: 14,
              borderRadius: BorderRadius.circular(6),
            ),
          ],
        ),
      ),
    );
  }

  LineChartData _dietChart() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: dietCalories.isEmpty
              ? const [FlSpot(0, 200)]
              : List.generate(
            dietCalories.length,
                (i) => FlSpot(i.toDouble(), dietCalories[i]),
          ),
          isCurved: true,
          color: Colors.orangeAccent,
          barWidth: 4,
          dotData: FlDotData(show: false),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }
}
