import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:internee_learningapp/screens/resultsscreen.dart';
import '../Models/CourseModel.dart';

class QuizScreen extends StatefulWidget {
  final String courseTitle;
  const QuizScreen({super.key, required this.courseTitle});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  String? _selectedOption;
  List<String> userAnswers = [];
  List<String> correctAnswers = [];
  Future<CourseModel> getApi() async {
    final response = await http.get(
      Uri.parse(
        'https://raw.githubusercontent.com/hanzla-farooq77/flutterapi/main/db.json',
      ),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return CourseModel.fromJson(data);
    } else {
      throw Exception("Failed to load courses");
    }
  }

  void _nextQuestion(List quizList) {

    if (_selectedOption != null) {
      userAnswers.add(_selectedOption!);
      correctAnswers.add(quizList[_currentIndex].answer!);
    } else {
      userAnswers.add("Not Answered");
    }

    if (_currentIndex < quizList.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
      } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(useranswer: userAnswers, correctAnswers: correctAnswers),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        elevation: 6,
        toolbarHeight: 70,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade500, Colors.blue.shade900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        title: Text(
          "Quiz - ${widget.courseTitle}",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border, color: Colors.white),
          ),
        ],
      ),
      body: FutureBuilder(
        future: getApi(),
        builder: (context, AsyncSnapshot<CourseModel> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("No data found"));
          } else {
            final courses = snapshot.data!.courses!;
            final course =
            courses.firstWhere((c) => c.title == widget.courseTitle);
            final quizList = course.quiz!;
            final options = quizList[_currentIndex].options;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
                shadowColor: Colors.black.withOpacity(0.2),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Question
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue.shade400, Colors.blue.shade700],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          "Q${_currentIndex + 1}. ${quizList[_currentIndex].question}",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Options
                      ...options!.map(
                            (option) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedOption == option
                                  ? Colors.blue.shade600
                                  : Colors.white,
                              foregroundColor: _selectedOption == option
                                  ? Colors.white
                                  : Colors.black87,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(
                                  color: _selectedOption == option
                                      ? Colors.blue.shade700
                                      : Colors.grey.shade300,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 12),
                              elevation: _selectedOption == option ? 6 : 2,
                            ),
                            onPressed: () {
                              setState(() {
                                _selectedOption = option;
                              });
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  option,
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                if (_selectedOption == option)
                                  const Icon(Icons.check_circle,
                                      color: Colors.white),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => _nextQuestion(quizList),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade800,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 6,
                          ),
                          child: Text(
                            _currentIndex < quizList.length - 1
                                ? "Next ➡️"
                                : "Finish Quiz 🎉 and see results",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
