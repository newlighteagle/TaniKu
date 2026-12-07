import '../repositories/discussion_repository.dart';

class EditQuestion {
  const EditQuestion(this.repository);

  final DiscussionRepository repository;

  Future<void> call({required String questionId, required String text}) =>
      repository.editQuestion(questionId: questionId, text: text);
}
