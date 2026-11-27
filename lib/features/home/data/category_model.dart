import 'package:flutter/material.dart';
import 'package:quizer/features/quiz/data/question_model.dart';

class Category {
  final String id;
  final String name;
  final List<Question> questions;
  final String description;
  final IconData icon;
  final int numberOfQuestions;

  Category({
    required this.id,
    required this.description,
    required this.icon,
    required this.name,
    required this.questions,
    required this.numberOfQuestions
  });
}
