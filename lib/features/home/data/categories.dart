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
    numberOfQuestions: 10,
  ),
  Category(
    id: 'science',
    name: 'Science',
    description: 'Physics, chemistry, biology, and space',
    icon: Icons.science,
    questions: scienceQuestions,
    numberOfQuestions: 10,
  ),
  Category(
    id: 'technology',
    name: 'Technology',
    description: 'Computers, programming, and modern technology',
    icon: Icons.computer,
    questions: technologyQuestions,
    numberOfQuestions: 10,
  ),
  Category(
    id: 'history',
    name: 'History',
    description: 'Historical events and famous figures',
    icon: Icons.account_balance,
    questions: historyQuestions,
    numberOfQuestions: 10,
  ),
  Category(
    id: 'sports',
    name: 'Sports',
    description: 'Football, basketball, and Olympic sports',
    icon: Icons.sports_soccer,
    questions: sportsQuestions,
    numberOfQuestions: 10,
  ),
  Category(
    id: 'geography',
    name: 'Geography',
    description: 'Countries, capitals, landmarks, and nature',
    icon: Icons.map,
    questions: geographyQuestions,
    numberOfQuestions: 10,
  ),
];