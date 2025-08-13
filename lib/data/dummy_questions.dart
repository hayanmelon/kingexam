import 'package:kingexam/models/question.dart';
import 'package:hive/hive.dart';

Future<void> addDummyQuestions() async {
  final box = Hive.box<Question>('questions');

  // 기존 데이터 초기화
  await box.clear();

  // 더미 문제 리스트
  List<Question> dummyQuestions = [
    Question(
      id: 1,
      examType: '세무사',
      subject: '회계학',
      year: 2023,
      question: '다음 중 자산에 해당하지 않는 것은?',
      choices: ['현금', '재고자산', '부채', '토지'],
      correct: 3,
      explanation: '부채는 자산이 아니라 채무입니다.',
    ),
    Question(
      id: 2,
      examType: '감정평가사',
      subject: '법규',
      year: 2022,
      question: '감정평가사법의 목적은 무엇인가?',
      choices: ['세금 부과', '공정한 감정평가 보장', '회계 규정 마련', '부동산 거래 촉진'],
      correct: 2,
      explanation: '공정한 감정평가를 보장하기 위해 제정되었습니다.',
    ),
  ];

  // Hive에 저장
  for (var q in dummyQuestions) {
    await box.put(q.id, q);
  }
}
