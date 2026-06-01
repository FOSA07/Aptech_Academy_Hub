import 'package:flutter/material.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final String level;
  final String duration;
  final Color color;
  final List<String> syllabus;
  final String quizId;
  double progress; // Represented as 0.0 to 1.0

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.duration,
    required this.color,
    required this.syllabus,
    required this.quizId,
    this.progress = 0.0,
  });

  factory Course.fromMap(Map<String, dynamic> map) {
    // Parse hexadecimal color
    final colorHex = map['colorHex'] ?? '3B82F6';
    final parsedColor = Color(int.parse('FF$colorHex', radix: 16));

    return Course(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      category: map['category'],
      level: map['level'],
      duration: map['duration'],
      color: parsedColor,
      syllabus: List<String>.from(map['syllabus'] ?? []),
      quizId: map['quizId'],
      progress: (map['progress'] ?? 0.0).toDouble(),
    );
  }
}
