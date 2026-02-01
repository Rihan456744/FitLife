import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WaterService {
  static int dailyGoal = 2000;
  static int consumed = 0;

  // 🔹 Load goal from Firestore
  static Future<void> loadGoal() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('diet')
        .doc('preferences')
        .get();

    if (doc.exists && doc.data()!.containsKey('waterGoalMl')) {
      dailyGoal = doc['waterGoalMl'];
    }
  }

  // 🔹 Get today's water
  static Future<int> getWater() async {
    final prefs = await SharedPreferences.getInstance();
    consumed = prefs.getInt('water_consumed') ?? 0;
    return consumed;
  }

  // ➕ Add water
  static Future<void> addWater(int ml) async {
    final prefs = await SharedPreferences.getInstance();
    consumed = (prefs.getInt('water_consumed') ?? 0) + ml;
    await prefs.setInt('water_consumed', consumed);
  }

  // ↩ Undo water
  static Future<void> undoWater(int ml) async {
    final prefs = await SharedPreferences.getInstance();
    consumed = (prefs.getInt('water_consumed') ?? 0) - ml;
    if (consumed < 0) consumed = 0;
    await prefs.setInt('water_consumed', consumed);
  }

  // 🌙 MIDNIGHT RESET (THIS WAS MISSING)
  static Future<void> resetIfNewDay() async {
    final prefs = await SharedPreferences.getInstance();

    final today = DateTime.now().toIso8601String().substring(0, 10);
    final lastDay = prefs.getString('water_day');

    if (lastDay != today) {
      consumed = 0;
      await prefs.setInt('water_consumed', 0);
      await prefs.setString('water_day', today);
    }
  }
}
