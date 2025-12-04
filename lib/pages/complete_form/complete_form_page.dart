import 'package:flutter/material.dart';
import 'controllers/form_controllers.dart';
import 'widgets/input_field.dart';
import 'widgets/section_title.dart';
import 'widgets/custom_chip.dart';

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});

  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  final controllers = FormControllers();

  String? gender;
  String? country;
  String? experienceLevel;

  double satisfaction = 3.0;
  double progress = 50.0;
  RangeValues budget = const RangeValues(20, 80);

  DateTime? birthDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===========================
            // PERSONAL INFORMATION
            // ===========================
            const SectionTitle("Personal Information"),
            const SizedBox(height: 8),

            InputField(label: "Full Name *", controller: controllers.name),
            InputField(label: "Email Address *", controller: controllers.email),
            InputField(
                label: "Password *",
                controller: controllers.password,
                isPassword: true),
            InputField(label: "Phone Number", controller: controllers.phone),
            InputField(label: "Age", controller: controllers.age),

            const SizedBox(height: 16),

            // ===========================
            // DEMOGRAPHICS
            // ===========================
            const SectionTitle("Demographics"),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              decoration: _decor("Select your gender"),
              value: gender,
              items: ["Male", "Female"].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) => setState(() => gender = v),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              decoration: _decor("Select your country"),
              value: country,
              items: [
                "Yemen",
                "Saudi Arabia",
                "UAE",
                "Egypt",
                "Jordan",
                "Other"
              ].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) => setState(() => country = v),
            ),

            const SizedBox(height: 20),

            // ===========================
            // DATE & TIME
            // ===========================
            const SectionTitle("Date & Time"),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(1950),
                  lastDate: DateTime.now(),
                  initialDate: DateTime.now(),
                );
                if (picked != null) {
                  setState(() => birthDate = picked);
                }
              },
              child: Text(birthDate == null
                  ? "Birth Date"
                  : "Birth Date: ${birthDate!.toString().split(" ").first}"),
            ),

            const SizedBox(height: 20),

            // ===========================
            // SKILLS & EXPERIENCE
            // ===========================
            const SectionTitle("Skills & Experience"),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              decoration: _decor("Select your experience level"),
              value: experienceLevel,
              items: ["Beginner", "Intermediate", "Advanced"].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (v) => setState(() => experienceLevel = v),
            ),

            const SizedBox(height: 16),

            Wrap(
              spacing: 10,
              children: const [
                CustomChip("Flutter"),
                CustomChip("Dart"),
                CustomChip("Firebase"),
                CustomChip("API Integration"),
                CustomChip("Testing"),
              ],
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controllers.bio,
              decoration: _decor("Bio / Description"),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            // ===========================
            // RATINGS & PREFERENCES
            // ===========================
            const SectionTitle("Ratings & Preferences"),

            const SizedBox(height: 16),
            Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
            Slider(
              value: satisfaction,
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (v) => setState(() => satisfaction = v),
            ),

            const SizedBox(height: 16),
            Text("Progress Level: ${progress.toInt()}%"),
            Slider(
              value: progress,
              min: 0,
              max: 100,
              onChanged: (v) => setState(() => progress = v),
            ),

            const SizedBox(height: 16),
            Text("Budget Range: \$${budget.start.toInt()} - \$${budget.end.toInt()}"),
            RangeSlider(
              values: budget,
              min: 0,
              max: 100,
              onChanged: (v) => setState(() => budget = v),
            ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Submit Form"),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  InputDecoration _decor(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}