// lib/pages/question_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';
import 'wrong_note_page.dart';

class QuestionPage extends StatefulWidget {
  final Question question;

  const QuestionPage({super.key, required this.question});

  @override
  _QuestionPageState createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuestionPage> {
  int? selectedAnswer;

  final CollectionReference wrongNotesCollection =
      FirebaseFirestore.instance.collection('wrong_notes');

  Future<void> _saveToWrongNotes() async {
    final data = {
      'id': widget.question.id,
      'examType': widget.question.examType,
      'subject': widget.question.subject,
      'year': widget.question.year,
      'question': widget.question.question,
      'choices': widget.question.choices,
      'correct': widget.question.correct,
      'explanation': widget.question.explanation ?? '',
      'selectedAnswer': selectedAnswer ?? 0,
      'timestamp': FieldValue.serverTimestamp(),
    };

    // Firestore 문서 ID를 문제 ID로 지정
    await wrongNotesCollection.doc(widget.question.id.toString()).set(data);
  }

  void _checkAnswer() {
    if (selectedAnswer == null) return;

    bool correct = selectedAnswer == widget.question.correct;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(correct ? '정답!' : '오답'),
        content: Text(widget.question.explanation ?? ''),
        actions: [
          TextButton(
            child: const Text('오답노트에 저장하기'),
            onPressed: () async {
              await _saveToWrongNotes();
              if (!mounted) return;
              Navigator.pop(context); // 다이얼로그 닫기
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('문제가 오답노트에 저장되었습니다.'),
                  action: SnackBarAction(
                    label: '보기',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const WrongNotePage()),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          TextButton(
            child: const Text('닫기'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('문제 풀이')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.question.question,
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            ...List.generate(widget.question.choices.length, (i) {
              return RadioListTile<int>(
                value: i + 1,
                groupValue: selectedAnswer,
                title: Text(widget.question.choices[i]),
                onChanged: (val) => setState(() => selectedAnswer = val),
              );
            }),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _checkAnswer,
                  child: const Text('정답 확인'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  child: const Text('문제저장'),
                  onPressed: () async {
                    await _saveToWrongNotes();
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('문제가 오답노트에 저장되었습니다.'),
                        action: SnackBarAction(
                          label: '보기',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const WrongNotePage()),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text('저장된 오답노트 문제보기'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WrongNotePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
