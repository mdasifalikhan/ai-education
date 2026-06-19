import 'package:flutter/material.dart';

class LearningModule {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final int colorIndex;
  final String category;
  final String difficulty;
  final List<Lesson> lessons;

  const LearningModule({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.colorIndex,
    required this.category,
    required this.difficulty,
    required this.lessons,
  });

  int get totalLessons => lessons.length;
}

class Lesson {
  final String id;
  final String moduleId;
  final String title;
  final String subtitle;
  final List<ContentSection> sections;
  final int estimatedMinutes;

  const Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.subtitle,
    required this.sections,
    required this.estimatedMinutes,
  });
}

class ContentSection {
  final String type; // 'text', 'code', 'heading', 'tip', 'warning', 'list', 'bestPractice', 'commonMistake'
  final String content;
  final String? language; // for code blocks
  final String? title; // for expandable sections
  final List<String>? items; // for list type

  const ContentSection({
    required this.type,
    required this.content,
    this.language,
    this.title,
    this.items,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String difficulty;
  final String category;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.difficulty,
    required this.category,
  });
}

class InterviewQuestion {
  final String id;
  final String question;
  final String answer;
  final String category;
  final String difficulty;
  final List<String> tips;

  const InterviewQuestion({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    required this.difficulty,
    required this.tips,
  });
}

class Project {
  final String id;
  final String title;
  final String description;
  final String difficulty;
  final List<String> concepts;
  final String architecture;
  final List<ProjectStep> steps;

  const Project({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.concepts,
    required this.architecture,
    required this.steps,
  });
}

class ProjectStep {
  final String title;
  final String description;
  final String? code;
  final String? language;

  const ProjectStep({
    required this.title,
    required this.description,
    this.code,
    this.language,
  });
}

class Resource {
  final String id;
  final String title;
  final String description;
  final String url;
  final String category;
  final IconData icon;

  const Resource({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    required this.category,
    required this.icon,
  });
}
