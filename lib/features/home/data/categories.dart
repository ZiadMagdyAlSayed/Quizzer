
import 'package:flutter/material.dart';
import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/quiz/data/quesions.dart';

final List<Category> categories = [
  Category(
    id: 'general',
    name: 'General Knowledge',
    description: 'Everyday facts and interesting information',
    icon: Icons.public,
    questions: generalQuestions,
  ),
  Category(
    id: 'science',
    name: 'Science',
    description: 'Physics, chemistry, biology, and space',
    icon: Icons.science,
    questions: scienceQuestions,
  ),
  Category(
    id: 'technology',
    name: 'Technology',
    description: 'Computers, programming, and modern technology',
    icon: Icons.computer,
    questions: technologyQuestions,
  ),
  Category(
    id: 'history',
    name: 'History',
    description: 'Historical events and famous figures',
    icon: Icons.account_balance,
    questions: historyQuestions,
  ),
  Category(
    id: 'sports',
    name: 'Sports',
    description: 'Football, basketball, and Olympic sports',
    icon: Icons.sports_soccer,
    questions: sportsQuestions,
  ),
  Category(
    id: 'geography',
    name: 'Geography',
    description: 'Countries, capitals, landmarks, and nature',
    icon: Icons.map,
    questions: geographyQuestions,
  ),
];