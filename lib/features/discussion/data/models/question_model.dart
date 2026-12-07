import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  const QuestionModel({
    required super.id,
    required super.text,
    required super.authorId,
    required super.authorName,
    required super.authorRole,
    required super.createdAt,
  });

  factory QuestionModel.fromMap(String id, Map<String, dynamic> map) {
    return QuestionModel(
      id: id,
      text: map['text'] as String,
      authorId: map['authorId'] as String,
      authorName: map['authorName'] as String,
      authorRole: map['authorRole'] as String,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
