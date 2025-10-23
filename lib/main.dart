// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Uses local images from assets/images/*.png
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Cards (Local Assets)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const CourseListPage(),
    );
  }
}

class Course {
  final String title;
  final String assetPath; // local asset path
  final String leftTag;
  final String rightTag;

  const Course({
    required this.title,
    required this.assetPath,
    required this.leftTag,
    required this.rightTag,
  });
}

const List<Course> courses = [
  Course(
    title: 'Full Stack Web Development with JavaScript (MERN)',
    assetPath: 'assets/images/mern.png',
    leftTag: 'ব্যাচ ১৯',
    rightTag: '৬ মাসের কোর্স',
  ),
  Course(
    title: 'Full Stack Web Development with Python, Django & React',
    assetPath: 'assets/images/python_django_react.png',
    leftTag: 'ব্যাচ ২০',
    rightTag: '৬ মাসের কোর্স',
  ),
  Course(
    title: 'Full Stack Web Development with ASP.Net Core',
    assetPath: 'assets/images/aspnet.png',
    leftTag: 'ব্যাচ ২১',
    rightTag: '৬ মাসের কোর্স',
  ),
  Course(
    title: 'SQA: Manual & Automated Testing',
    assetPath: 'assets/images/sqa.png',
    leftTag: 'ব্যাচ ২২',
    rightTag: '৬ মাসের কোর্স',
  ),
];

class CourseListPage extends StatelessWidget {
  const CourseListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('মডিউল ১০ এর অ্যাসাইনমেন্ট'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
          children: courses.map((c) => CourseCard(course: c)).toList(),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          // top image
          SizedBox(
            height: 120,
            width: double.infinity,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    course.assetPath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image, size: 36),
                      );
                    },
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 8,
                  child: _tagContainer(course.leftTag),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: _tagContainer(course.rightTag),
                ),
              ],
            ),
          ),

          // body
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.info_outline, size: 14, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text(
                        'ইনফরমেশন',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      ),
                      const Spacer(),
                      Text(
                        'আরো দেখুন',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 36,
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow, size: 18),
                      label: const Text('বিস্তারিত দেখুন'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade200,
                        foregroundColor: Colors.black87,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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

  Widget _tagContainer(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 2))],
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
