import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class ExerciseDetailScreen extends StatefulWidget {
  final String muscle;
  final String exercise;
  final String image;

  const ExerciseDetailScreen({
    super.key,
    required this.muscle,
    required this.exercise,
    required this.image,
  });

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  final weightController = TextEditingController();
  final repsController = TextEditingController();

  bool showLogs = true;

  String get today =>
      DateFormat('dd MMM yyyy').format(DateTime.now());

  CollectionReference get logsRef {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .doc(widget.muscle)
        .collection(widget.exercise)
        .doc('logs')
        .collection('entries');
  }

  // ================= ADD LOG =================
  Future<void> addLog() async {
    if (weightController.text.isEmpty ||
        repsController.text.isEmpty) return;

    final weight = int.parse(weightController.text);
    final reps = int.parse(repsController.text);
    final timestamp = Timestamp.now();

    // 🔹 1. SAVE EXISTING PER-EXERCISE LOG (UNCHANGED)
    await logsRef.add({
      'weight': weight,
      'reps': reps,
      'date': today,
      'timestamp': timestamp,
    });

    // 🔹 2. SAVE GLOBAL HISTORY LOG (NEW - FOR HISTORY SCREEN)
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('workout_history')
        .add({
      'muscle': widget.muscle,
      'exercise': widget.exercise,
      'weight': weight,
      'reps': reps,
      'date': today,
      'timestamp': timestamp,
    });

    weightController.clear();
    repsController.clear();
  }


  // ================= EDIT LOG =================
  void _editLogDialog(Map<String, dynamic> d, String docId) {
    final editWeight =
    TextEditingController(text: d['weight'].toString());
    final editReps =
    TextEditingController(text: d['reps'].toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Log"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: editWeight,
              keyboardType: TextInputType.number,
              decoration:
              const InputDecoration(labelText: "Weight (kg)"),
            ),
            TextField(
              controller: editReps,
              keyboardType: TextInputType.number,
              decoration:
              const InputDecoration(labelText: "Reps"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await logsRef.doc(docId).update({
                'weight': int.parse(editWeight.text),
                'reps': int.parse(editReps.text),
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  // ================= DELETE LOG =================
  Future<void> _deleteLog(String docId) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Log"),
        content:
        const Text("Are you sure you want to delete this log?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await logsRef.doc(docId).delete();
              Navigator.pop(context);
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: Text(
          widget.exercise,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Column(
        children: [
          // ================= TABS =================
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                _tab("Logs", showLogs, () {
                  setState(() => showLogs = true);
                }),
                _tab("Performance", !showLogs, () {
                  setState(() => showLogs = false);
                }),
              ],
            ),
          ),

          Expanded(
            child: showLogs ? logsView() : performanceView(),
          ),
        ],
      ),
    );
  }

  Widget _tab(String text, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.teal.shade700 : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: active ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= LOGS VIEW =================
  Widget logsView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Exercise image
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.asset(widget.image, height: 160),
          ),

          const SizedBox(height: 14),

          // Date
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.calendar_today, size: 18),
              const SizedBox(width: 8),
              Text(
                today,
                style:
                const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Inputs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _input(weightController, "Weight (kg)"),
                const SizedBox(width: 10),
                _input(repsController, "Reps"),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.add_circle,
                      size: 34, color: Colors.teal),
                  onPressed: addLog,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Logs list
          StreamBuilder<QuerySnapshot>(
            stream: logsRef
                .orderBy('timestamp', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData ||
                  snapshot.data!.docs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text("No exercise logs yet"),
                );
              }

              return Column(
                children: snapshot.data!.docs.map((doc) {
                  final d = doc.data() as Map<String, dynamic>;
                  return _logTile(d, doc.id);
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _logTile(Map<String, dynamic> d, String docId) {
    return Container(
      margin:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${d['weight']}kg × ${d['reps']} reps",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                d['date'],
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.teal),
                onPressed: () => _editLogDialog(d, docId),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteLog(docId),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _input(TextEditingController c, String hint) {
    return Expanded(
      child: TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= PERFORMANCE (PLACEHOLDER) =================
  Widget performanceView() {
    return const Center(
      child: Text(
        "Performance analytics coming soon",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }
}
