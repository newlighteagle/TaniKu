import '../repositories/discussion_repository.dart';

class RestoreQuestion {
  const RestoreQuestion(this.repository);

  final DiscussionRepository repository;

  Future<void> call(String questionId) =>
      repository.restoreQuestion(questionId);
}
