import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:http/http.dart' as http;

import 'package:internee_learningapp/Models/CourseModel.dart';

import 'CardScreeen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final firestore = FirebaseFirestore.instance.collection('users').snapshots();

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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final isSmallScreen = screenWidth < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        leading: Padding(
          padding: const EdgeInsets.all(8.0),

          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: Colors.blue.shade50,

              boxShadow: [
                BoxShadow(
                  color: Colors.blue.shade100,

                  blurRadius: 4,

                  offset: const Offset(0, 2),
                ),
              ],
            ),

            child: IconButton(
              icon: Icon(
                Icons.logout_rounded,

                color: Colors.blue.shade700,

                size: isSmallScreen ? 20 : 24,
              ),

              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),

        centerTitle: true,

        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

          decoration: BoxDecoration(
            color: Colors.blue.shade50,

            borderRadius: BorderRadius.circular(20),

            boxShadow: [
              BoxShadow(
                color: Colors.blue.shade100,

                blurRadius: 4,

                offset: const Offset(0, 2),
              ),
            ],
          ),

          child: Text(
            'Internee.PK',

            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 16 : 20,

              fontWeight: FontWeight.w700,

              color: Colors.blue.shade800,

              letterSpacing: 1,
            ),
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),

            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: Colors.blue.shade50,

                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade100,

                    blurRadius: 4,

                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Stack(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.notifications_none_rounded,

                      color: Colors.blue.shade700,

                      size: isSmallScreen ? 20 : 24,
                    ),

                    onPressed: () {},
                  ),

                  // Notification indicator
                  Positioned(
                    right: 10,

                    top: 10,

                    child: Container(
                      width: 10,

                      height: 10,

                      decoration: BoxDecoration(
                        color: Colors.red.shade500,

                        shape: BoxShape.circle,

                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 12 : 16),

        child: Column(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: firestore,

              builder:
                  (
                    BuildContext context,

                    AsyncSnapshot<QuerySnapshot> snapshot,
                  ) {
                    if (snapshot.hasError) {
                      return Container(
                        padding: EdgeInsets.all(isSmallScreen ? 16 : 20),

                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,

                            end: Alignment.bottomRight,

                            colors: [
                              Colors.blue.shade700,

                              Colors.blue.shade500,
                            ],
                          ),

                          borderRadius: BorderRadius.circular(
                            isSmallScreen ? 12 : 15,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade200,

                              blurRadius: 15,

                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Center(
                          child: Text(
                            'Error Loading Data',

                            style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 14 : 16,

                              fontWeight: FontWeight.w500,

                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Container(
                        padding: EdgeInsets.all(isSmallScreen ? 16 : 20),

                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,

                            end: Alignment.bottomRight,

                            colors: [
                              Colors.blue.shade700,

                              Colors.blue.shade500,
                            ],
                          ),

                          borderRadius: BorderRadius.circular(
                            isSmallScreen ? 12 : 15,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade200,

                              blurRadius: 15,

                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                      );
                    }

                    if (snapshot.data!.docs.isEmpty) {
                      return Container(
                        padding: EdgeInsets.all(isSmallScreen ? 16 : 20),

                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,

                            end: Alignment.bottomRight,

                            colors: [
                              Colors.blue.shade700,

                              Colors.blue.shade500,
                            ],
                          ),

                          borderRadius: BorderRadius.circular(
                            isSmallScreen ? 12 : 15,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade200,

                              blurRadius: 15,

                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Center(
                          child: Text(
                            'No User Data Found',

                            style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 14 : 16,

                              fontWeight: FontWeight.w500,

                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    }

                    final data = snapshot.data!.docs;

                    final userData = data[0];

                    return Container(
                      padding: EdgeInsets.all(isSmallScreen ? 16 : 20),

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,

                          end: Alignment.bottomRight,

                          colors: [Colors.blue.shade700, Colors.blue.shade500],
                        ),

                        borderRadius: BorderRadius.circular(
                          isSmallScreen ? 12 : 15,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.shade200,

                            blurRadius: 15,

                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'Hey Welcome,',

                                  style: GoogleFonts.poppins(
                                    fontSize: isSmallScreen ? 14 : 16,

                                    fontWeight: FontWeight.w500,

                                    letterSpacing: 1,

                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),

                                SizedBox(height: isSmallScreen ? 2 : 4),

                                Text(
                                  userData['fullname'] ??
                                      'User', // Access the field correctly

                                  style: GoogleFonts.poppins(
                                    letterSpacing: 1,

                                    fontSize: isSmallScreen ? 16 : 20,

                                    fontWeight: FontWeight.bold,

                                    color: Colors.white,
                                  ),
                                ),

                                SizedBox(height: isSmallScreen ? 4 : 8),

                                Text(
                                  'Start your learning journey',

                                  style: GoogleFonts.poppins(
                                    letterSpacing: 1,

                                    fontSize: isSmallScreen ? 14 : 16,

                                    fontWeight: FontWeight.w500,

                                    color: Colors.white.withOpacity(0.9),
                                  ),

                                  maxLines: 2,

                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: isSmallScreen ? 12 : 16),

                          Container(
                            width: isSmallScreen ? 60 : 80,

                            height: isSmallScreen ? 60 : 80,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              border: Border.all(color: Colors.white, width: 2),

                              image: const DecorationImage(
                                image: NetworkImage(
                                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
                                ),

                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
            ),

            SizedBox(height: isSmallScreen ? 16 : 24),

            SizedBox(height: isSmallScreen ? 16 : 24),

            _buildAllCoursesSection(isSmallScreen),

            SizedBox(height: isSmallScreen ? 20 : 30),
          ],
        ),
      ),
    );
  }

  Widget _buildAllCoursesSection(bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text(
              'All Courses',

              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 16 : 18,

                fontWeight: FontWeight.w600,

                color: Colors.black87,
              ),
            ),
          ],
        ),

        SizedBox(height: isSmallScreen ? 12 : 16),
        FutureBuilder<CourseModel>(
          future: getApi(),
          builder: (context, AsyncSnapshot<CourseModel> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Card(
                  color: Colors.red.shade100,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error, color: Colors.red, size: 40),
                        const SizedBox(height: 8),
                        Text(
                          "Error Occurred!",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          snapshot.error.toString(),
                          style: TextStyle(color: Colors.black87, fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            } else if (!snapshot.hasData) {
              return const Center(child: Text("No courses found"));
            } else {
              final courseData = snapshot.data!.courses;
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: courseData!.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CardScreen(
                        title:  courseData[index].title??'No Course Name',
                          description:  courseData[index].description??'No Description Provided'
                      )));
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 8,
                      margin: const EdgeInsets.symmetric(
                        vertical: 10,

                        horizontal: 16,
                      ),

                      child: Container(
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          gradient: LinearGradient(
                            colors: [
                              Colors.blue.shade500,
                              Colors.blue.shade700,
                            ],

                            begin: Alignment.topLeft,

                            end: Alignment.bottomRight,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade800.withOpacity(0.4),

                              blurRadius: 8,

                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Row(
                          children: [
                            Container(
                              width: 50,

                              height: 50,

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),

                                shape: BoxShape.circle,
                              ),

                              child: Icon(
                                Icons.school_rounded,

                                color: Colors.white,

                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    courseData[index].title??'No Course Name',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    courseData[index].description??'No Description Provided',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 17,

                                      fontWeight: FontWeight.w500,

                                      color: Colors.white.withOpacity(0.9),

                                      height: 1.4,
                                    ),
                                  ),

                                  const SizedBox(height: 8),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            // Enhanced arrow icon
                            Container(
                              width: 36,

                              height: 36,

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),

                                shape: BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.arrow_forward,

                                color: Colors.white,

                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildCourseCard(
    Map<String, dynamic> course,

    bool isFeatured,

    bool isSmallScreen,
  ) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(isSmallScreen ? 14 : 16),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),

            blurRadius: 10,

            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(isSmallScreen ? 14 : 16),

              bottomLeft: Radius.circular(isSmallScreen ? 14 : 16),
            ),

            child: Image.network(
              course['thumbnail'],

              height: isSmallScreen ? 120 : 140,

              width: isSmallScreen ? 120 : 140,

              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isSmallScreen ? 12 : 16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    'name here',

                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 16 : 18,

                      fontWeight: FontWeight.w600,

                      color: Colors.black87,
                    ),

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: isSmallScreen ? 6 : 8),

                  Text(
                    'no data',

                    style: GoogleFonts.poppins(
                      fontSize: isSmallScreen ? 14 : 16,

                      fontWeight: FontWeight.w400,

                      color: Colors.grey.shade600,
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 8 : 12),

                  Wrap(
                    spacing: isSmallScreen ? 8 : 12,

                    runSpacing: isSmallScreen ? 8 : 10,

                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            Icons.star_rounded,

                            color: Colors.amber,

                            size: isSmallScreen ? 16 : 18,
                          ),

                          SizedBox(width: isSmallScreen ? 4 : 6),

                          Text(
                            course['rating'].toString(),

                            style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 12 : 14,

                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            Icons.people_alt_rounded,

                            color: Colors.grey,

                            size: isSmallScreen ? 16 : 18,
                          ),

                          SizedBox(width: isSmallScreen ? 4 : 6),

                          Text(
                            '${course['students']}',

                            style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 12 : 14,

                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            Icons.access_time_rounded,

                            color: Colors.grey,

                            size: isSmallScreen ? 16 : 18,
                          ),

                          SizedBox(width: isSmallScreen ? 4 : 6),

                          Text(
                            course['duration'],

                            style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 12 : 14,

                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  Center(
                    child: SizedBox(
                      width: double.maxFinite,

                      height: isSmallScreen ? 40 : 44,

                      child: ElevatedButton(
                        onPressed: () {},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700,

                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              isSmallScreen ? 6 : 8,
                            ),
                          ),
                        ),

                        child: Text(
                          'Start Learning',

                          style: GoogleFonts.poppins(
                            fontSize: isSmallScreen ? 12 : 14,

                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
