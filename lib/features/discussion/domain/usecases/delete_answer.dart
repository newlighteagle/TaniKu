import '../repositories/discussion_repository.dart';

class DeleteAnswer {
  const DeleteAnswer(this.repository);

  final DiscussionRepository repository;

  Future<void> call({required String questionId, required String answerId}) =>
      repository.deleteAnswer(questionId: questionId, answerId: answerId);
}
