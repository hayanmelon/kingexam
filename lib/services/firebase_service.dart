import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:kingexam/models/question.dart';

class QuestionService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final Box<Question> questionBox = Hive.box<Question>('questions');

  Future<void> syncQuestions() async {
    final snapshot = await firestore.collection('questions').get();

    for (var doc in snapshot.docs) {
      Question q = Question.fromFirestore(doc.data());
      questionBox.put(q.id, q);
    }
  }

  List<Question> getLocalQuestions() {
    return questionBox.values.toList();
  }

  Future<void> saveWrongNote(Question q) async {
    final Box<Question> wrongBox = await Hive.openBox<Question>('wrongNotes');
    wrongBox.put(q.id, q);
  }

  List<Question> getWrongNotes() {
    final Box<Question> wrongBox = Hive.box<Question>('wrongNotes');
    return wrongBox.values.toList();
  }
}
