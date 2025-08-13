import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/question.dart';
import 'question_page.dart';

class WrongNotePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wrongBox = Hive.box<int>('wrong_notes');
    final questionBox = Hive.box<Question>('questions');
    final wrongQuestions = wrongBox.keys
        .map((id) => questionBox.get(id))
        .whereType<Question>()
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('오답노트')),
      body: ListView.builder(
        itemCount: wrongQuestions.length,
        itemBuilder: (context, index) {
          final q = wrongQuestions[index];
          return ListTile(
            title: Text(q.question),
            subtitle: Text('선택 답: ${wrongBox.get(q.id)}'),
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
