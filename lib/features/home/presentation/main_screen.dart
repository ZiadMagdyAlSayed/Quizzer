import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/features/home/data/categories.dart';
import 'package:quizer/features/home/presentation/home_screen.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:quizer/features/result/presentation/last_score_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(categories: categories),
       LastScoreScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          if (index == selectedIndex) return;

          // Cancel the current quiz when returning to Home.
          if (index == 0) {
            context.read<QuizCubit>().cancelQuiz();
          }

          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events_outlined),
            activeIcon: Icon(Icons.emoji_events),
            label: 'My Score',
          ),
        ],
      ),
    );
  }
}