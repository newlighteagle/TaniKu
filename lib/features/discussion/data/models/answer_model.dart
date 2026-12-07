import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/answer.dart';

class AnswerModel extends Answer {
  const AnswerModel({
    required super.id,
    required super.text,
    required super.authorId,
    required super.authorName,
    required super.authorRole,
    required super.createdAt,
    super.isEdited,
    super.isDeleted,
  });

  factory AnswerModel.fromMap(String id, Map<String, dynamic> map) {
    return AnswerModel(
      id: id,
      text: map['text'] as String,
      authorId: map['authorId'] as String,
      authorName: map['authorName'] as String,
      authorRole: map['authorRole'] as String,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isEdited: map['editedAt'] != null,
      isDeleted: map['deleted'] as bool? ?? false,
    );
  }
}
