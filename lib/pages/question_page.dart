import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/question.dart';
import 'wrong_note_page.dart'; // 오답노트 화면 import

class QuestionPage extends StatefulWidget {
  final Question question;

  const QuestionPage({super.key, required this.question});

  @override
  _QuestionPageState createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuestionPage> {
  int? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    final wrongBox = Hive.box<int>('wrong_notes');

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
                  child: const Text('정답 확인'),
                  onPressed: () {
                    bool correct = selectedAnswer == widget.question.correct;

                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(correct ? '정답!' : '오답'),
                        content: Text(widget.question.explanation ?? ''),
                        actions: [
                          // 1️⃣ 오답노트에 저장하기 버튼
                          TextButton(
                            child: const Text('오답노트에 저장하기'),
                            onPressed: () {
                              final wrongBox = Hive.box<int>('wrong_notes');
                              wrongBox.put(
                                  widget.question.id, selectedAnswer ?? 0);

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
                                            builder: (_) => WrongNotePage()),
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          // 2️⃣ 닫기 버튼
                          TextButton(
                            child: const Text('닫기'),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  child: const Text('문제저장'),
                  onPressed: () {
                    wrongBox.put(widget.question.id, selectedAnswer ?? 0);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('문제가 오답노트에 저장되었습니다.'),
                        action: SnackBarAction(
                          label: '보기',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => WrongNotePage()),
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
                  MaterialPageRoute(builder: (_) => WrongNotePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
