import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'diet_setup_screen.dart';
import 'diet_screen.dart';
import '../core/colors.dart';

class CheckDietSetupScreen extends StatelessWidget {
  const CheckDietSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .collection('diet')
          .doc('preferences')
          .get(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: AppColors.bg,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final doc = snapshot.data!;
        final completed = doc.exists &&
            (doc.data() as Map<String, dynamic>)
                .containsKey('dietSetupCompleted') &&
            doc['dietSetupCompleted'] == true;

        return completed
            ? const DietScreen()
            : const DietSetupScreen();
      },
    );
  }
}
