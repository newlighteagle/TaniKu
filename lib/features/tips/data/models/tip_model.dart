import '../../domain/entities/tip.dart';

class TipModel extends Tip {
  const TipModel({
    required super.id,
    required super.title,
    required super.category,
    required super.content,
  });

  factory TipModel.fromMap(String id, Map<String, dynamic> map) {
    return TipModel(
      id: id,
      title: map['title'] as String,
      category: map['category'] as String,
      content: map['content'] as String,
    );
  }
}
