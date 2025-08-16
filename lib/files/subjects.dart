import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubjectPage extends StatelessWidget {
  const SubjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      {"name": "Flutter", "icon": Icons.flutter_dash, "color": Colors.orange, "questions": "10 Questions"},
      {"name": "Dart", "icon": Icons.code, "color": Colors.blue, "questions": "8 Questions"},
      {"name": "Firebase", "icon": Icons.fireplace, "color": Colors.red, "questions": "12 Questions"},
      {"name": "Python", "icon": Icons.bug_report, "color": Colors.green, "questions": "15 Questions"},
      {"name": "AI", "icon": Icons.smart_toy, "color": Colors.purple, "questions": "20 Questions"},
      {"name": "Sports", "icon": Icons.car_crash, "color": Colors.black, "questions": "12 Questions"},
      {"name": "GK", "icon": Icons.gesture, "color": Colors.redAccent, "questions": "12 Questions"},
      {"name": "Java", "icon": Icons.javascript, "color": Colors.brown, "questions": "12 Questions"},
      {"name": "Language", "icon": Icons.language, "color": Colors.purpleAccent, "questions": "12 Questions"},
      {"name": "Flowers", "icon": Icons.sunny, "color": Colors.greenAccent, "questions": "12 Questions"},
      {"name": "Technology", "icon": Icons.military_tech, "color": Colors.deepOrange, "questions": "12 Questions"},
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.blueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Foreground content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children:[
                      GestureDetector(
                      onTap: ()=>Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 28,
                        )
                    ),
                  ),
                  const SizedBox(width: 40),
                  Text(
                    "Select the Subjects",
                    style: GoogleFonts.montserrat(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Grid
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1/1,
                      children: subjects.map((subject) {
                        return buildCategoryCard(
                          context,
                          subject['name'] as String,
                          subject['icon'] as IconData,
                          subject['color'] as Color,
                          subject['questions'] as String,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
    ),
          ),
    ]
    )
    );
  }

  Widget buildCategoryCard(BuildContext context, String title, IconData icon, Color color, String questions) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Selected: $title")),
        );
        // Navigate to quiz page here
      },
      child: Container(
        decoration: BoxDecoration(

          color: color.withOpacity(0.8),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.black),
            const SizedBox(height: 10),
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              questions,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
