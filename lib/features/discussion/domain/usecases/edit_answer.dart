import '../repositories/discussion_repository.dart';

class EditAnswer {
  const EditAnswer(this.repository);

  final DiscussionRepository repository;

  Future<void> call({
    required String questionId,
    required String answerId,
    required String text,
  }) => repository.editAnswer(
    questionId: questionId,
    answerId: answerId,
    text: text,
  );
}
