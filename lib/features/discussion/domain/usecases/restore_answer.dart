import '../repositories/discussion_repository.dart';

class RestoreAnswer {
  const RestoreAnswer(this.repository);

  final DiscussionRepository repository;

  Future<void> call({required String questionId, required String answerId}) =>
      repository.restoreAnswer(questionId: questionId, answerId: answerId);
}
