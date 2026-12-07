import '../repositories/discussion_repository.dart';

class DeleteQuestion {
  const DeleteQuestion(this.repository);

  final DiscussionRepository repository;

  Future<void> call(String questionId) => repository.deleteQuestion(questionId);
}
