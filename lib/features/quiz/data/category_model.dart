import 'package:flutter/material.dart';
import 'package:quizer/features/quiz/data/question_model.dart';

class Category {
  final int categoryId;
  final String name;
  final List<Question> questions;
  final String description;
  final Icon icon;

  Category({
    required this.categoryId,
    required this.description,
    required this.icon,
    required this.name,
    required this.questions,
  });
}
