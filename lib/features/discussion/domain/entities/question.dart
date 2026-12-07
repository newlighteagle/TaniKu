class Question {
  const Question({
    required this.id,
    required this.text,
    required this.authorId,
    required this.authorName,
    required this.authorRole,
    required this.createdAt,
    this.isEdited = false,
    this.isDeleted = false,
  });

  final String id;
  final String text;
  final String authorId;
  final String authorName;
  final String authorRole;
  final DateTime createdAt;
  final bool isEdited;
  final bool isDeleted;

  bool get isFromAgronomist => authorRole == 'agronomis';
}
