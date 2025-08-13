import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/question.dart';
import 'question_page.dart';

class QuestionListPage extends StatelessWidget {
  final String examType;
  final String subject;

  QuestionListPage({required this.examType, required this.subject});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Question>('questions');
    final questions = box.values
        .where((q) => q.examType == examType && q.subject == subject)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('$subject 문제 리스트')),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final q = questions[index];
          return ListTile(
            title: Text(q.question),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => QuestionPage(question: q)),
            ),
          );
        },
      ),
    );
  }
}
