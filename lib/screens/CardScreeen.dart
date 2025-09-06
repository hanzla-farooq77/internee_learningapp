import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // 👈 Google Fonts import
import 'package:internee_learningapp/screens/quize_screen.dart';
import 'package:internee_learningapp/widget/CustomButton.dart';

class CardScreen extends StatefulWidget {
  final String title;
  final String description;
  const CardScreen({super.key, required this.title, required this.description});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          height: 450,
          width: 420,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade500, Colors.blue.shade700],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 15),
                  Text(
                    widget.title,
                    style: GoogleFonts.poppins(   // 👈 Google Fonts
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.description,
                    style: GoogleFonts.poppins(   // 👈 Google Fonts
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.4,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  CustomButton(
                    text: "🎥 Watch Video",
                    icon: Icons.play_circle_fill,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 15),
                  CustomButton(
                    text: "📝 Attempt Quiz",
                    icon: Icons.quiz,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(
                            courseTitle: widget.title,
                          ),
                        ),
                      );
                    },
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
