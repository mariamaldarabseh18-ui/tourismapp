import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'careers_tab.dart';
import 'quiz_tab.dart';
import 'rating_tab.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  int selectedIndex = 0;

  List<Widget> get pages => [
    HomeTab(
      onGoToCareers: () => setState(() => selectedIndex = 1),
      onGoToQuiz: () => setState(() => selectedIndex = 2),
      onGoToRating: () => setState(() => selectedIndex = 3),
    ),
    const CareersTab(),
    const QuizTab(),
    const RatingTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'الوظائف'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'الاختبار'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'التقييم'),
        ],
      ),
    );
  }
}
