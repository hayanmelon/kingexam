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
}
