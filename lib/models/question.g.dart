// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionAdapter extends TypeAdapter<Question> {
  @override
  final int typeId = 0;

  @override
  Question read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Question(
      id: fields[0] as int,
      examType: fields[1] as String,
      subject: fields[2] as String,
      year: fields[3] as int,
      question: fields[4] as String,
      choices: (fields[5] as List).cast<String>(),
      correct: fields[6] as int,
      explanation: fields[7] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Question obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.examType)
      ..writeByte(2)
      ..write(obj.subject)
      ..writeByte(3)
      ..write(obj.year)
      ..writeByte(4)
      ..write(obj.question)
      ..writeByte(5)
      ..write(obj.choices)
      ..writeByte(6)
      ..write(obj.correct)
      ..writeByte(7)
      ..write(obj.explanation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
