import 'package:flutter/material.dart';
import 'question_list_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedExam;
  String? selectedSubject;
  final exams = ['세무사', '감정평가사'];
  final subjects = ['회계학', '경제학', '법규'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('기출의왕')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedExam,
              hint: Text('시험 선택'),
              items: exams.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (val) => setState(() => selectedExam = val),
            ),
            DropdownButton<String>(
              value: selectedSubject,
              hint: Text('과목 선택'),
              items: subjects.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => setState(() => selectedSubject = val),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: (selectedExam != null && selectedSubject != null)
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuestionListPage(
                              examType: selectedExam!, subject: selectedSubject!),
                        ),
                      );
                    }
                  : null,
              child: Text('문제 풀기'),
            )
          ],
        ),
      ),
    );
  }
}
