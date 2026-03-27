import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: GradeScreen(),
    );
  }
}

class GradeScreen extends StatefulWidget {
  const GradeScreen({super.key});

  @override
  State<GradeScreen> createState() => _GradeScreenState();
}

class _GradeScreenState extends State<GradeScreen> {
  final gradeController = TextEditingController();

  String selectedStudent = "Student 1";

  final Map<String, List<int>> data = {
    "Student 1": [],
    "Student 2": [],
    "Student 3": [],
  };

  String? error;

  void addGrade() {
    setState(() {
      final grade = int.tryParse(gradeController.text);

      if (grade == null || grade < 0 || grade > 100) {
        error = "Invalid grade";
      } else {
        error = null;
        data[selectedStudent]!.add(grade);
        gradeController.clear();
      }
    });
  }

  double get average {
    final grades = data[selectedStudent]!;
    if (grades.isEmpty) return 0;
    return grades.reduce((a, b) => a + b) / grades.length;
  }

  @override
  Widget build(BuildContext context) {
    final grades = data[selectedStudent]!;

    return Scaffold(
      appBar: AppBar(title: const Text("Student Grades")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButton<String>(
              key: const Key('studentDropdown'),
              value: selectedStudent,
              items: data.keys
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedStudent = value!;
                });
              },
            ),
            TextField(
              key: const Key('gradeField'),
              controller: gradeController,
              decoration: const InputDecoration(labelText: "Grade"),
              keyboardType: TextInputType.number,
            ),
            ElevatedButton(
              key: const Key('addButton'),
              onPressed: addGrade,
              child: const Text("Add"),
            ),
            if (error != null) Text(error!, key: const Key('errorText')),
            const SizedBox(height: 20),
            Text("Grades: ${grades.join(", ")}", key: const Key('gradeList')),
            Text("Average: ${average.toStringAsFixed(2)}",
                key: const Key('averageText')),
          ],
        ),
      ),
    );
  }
}
