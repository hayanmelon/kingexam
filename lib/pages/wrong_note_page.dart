// lib/pages/wrong_note_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';
import 'question_page.dart';

class WrongNotePage extends StatefulWidget {
  const WrongNotePage({super.key});

  @override
  State<WrongNotePage> createState() => _WrongNotePageState();
}

class _WrongNotePageState extends State<WrongNotePage> {
  Map<String, dynamic>? _lastDeletedData;
  String? _lastDeletedDocId;

  final CollectionReference wrongNotesCollection =
      FirebaseFirestore.instance.collection('wrong_notes');

  void _deleteItem(
      BuildContext context, String docId, Map<String, dynamic> data) async {
    // 삭제 전에 복구용 백업
    _lastDeletedDocId = docId;
    _lastDeletedData = data;

    // Firestore 삭제
    await wrongNotesCollection.doc(docId).delete();

    // 위젯이 아직 화면에 있을 때만 실행
    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('저장된 문제가 삭제되었습니다.'),
        action: SnackBarAction(
          label: '실행취소',
          onPressed: () async {
            if (_lastDeletedDocId != null && _lastDeletedData != null) {
              await wrongNotesCollection
                  .doc(_lastDeletedDocId!)
                  .set(_lastDeletedData!);
            }
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('오답노트')),
      body: StreamBuilder<QuerySnapshot>(
        stream: wrongNotesCollection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('오류가 발생했습니다.'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('저장된 오답이 없습니다.'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              // Firestore에 저장된 question 정보 불러오기
              final q = Question(
                id: data['id'],
                examType: data['examType'],
                subject: data['subject'],
                year: data['year'],
                question: data['question'],
                choices: List<String>.from(data['choices']),
                correct: data['correct'],
                explanation: data['explanation'],
              );

              final selected = data['selectedAnswer'];

              return ListTile(
                title: Text(q.question),
                subtitle: Text(
                    '선택 답: ${selected == 0 ? '-' : selected} / 정답: ${q.correct}'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => QuestionPage(question: q)),
                ),
                trailing: InkWell(
                  onTap: () => _deleteItem(context, doc.id, data),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    child: Text('삭제', style: TextStyle(color: Colors.red)),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
