import 'package:hive/hive.dart';
part 'question.g.dart';

@HiveType(typeId: 0)
class Question extends HiveObject {
  @HiveField(0)
  int id;
  @HiveField(1)
  String examType;
  @HiveField(2)
  String subject;
  @HiveField(3)
  int year;
  @HiveField(4)
  String question;
  @HiveField(5)
  List<String> choices;
  @HiveField(6)
  int correct;
  @HiveField(7)
  String? explanation;

  Question({
    required this.id,
    required this.examType,
    required this.subject,
    required this.year,
    required this.question,
    required this.choices,
    required this.correct,
    this.explanation,
  });

  // Firestore → Hive 변환
  factory Question.fromFirestore(Map<String, dynamic> data) {
    return Question(
      id: data['id'],
      examType: data['examType'],
      subject: data['subject'],
      year: data['year'],
      question: data['question'],
      choices: List<String>.from(data['choices']),
      correct: data['correct'],
      explanation: data['explanation'],
    );
  }

  // Hive → Firestore 변환
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'examType': examType,
      'subject': subject,
      'year': year,
      'question': question,
      'choices': choices,
      'correct': correct,
      'explanation': explanation,
    };
  }
}
