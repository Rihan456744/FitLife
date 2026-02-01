import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/colors.dart';
import 'login_screen.dart';
import 'profile_setup_screen.dart';
import 'main_navigation_screen.dart';

class CheckProfileScreen extends StatelessWidget {
  const CheckProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // ✅ STEP 1: NOT LOGGED IN → LOGIN SCREEN
    if (user == null) {
      return LoginScreen();
    }

    // ✅ STEP 2: LOGGED IN → CHECK PROFILE
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: AppColors.bg,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final doc = snapshot.data!;
        final data = doc.data() as Map<String, dynamic>?;

        final bool profileCompleted =
            data != null && data['profileCompleted'] == true;

        // ✅ STEP 3: PROFILE NOT COMPLETED
        if (!profileCompleted) {
          return ProfileSetupScreen();
        }

        // ✅ STEP 4: ALL GOOD → HOME
        return const MainNavigationScreen();
      },
    );
  }
}
