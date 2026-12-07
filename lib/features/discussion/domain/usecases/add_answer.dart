import '../../../auth/domain/entities/app_user.dart';
import '../repositories/discussion_repository.dart';

class AddAnswer {
  const AddAnswer(this.repository);

  final DiscussionRepository repository;

  Future<void> call({
    required String questionId,
    required AppUser author,
    required String text,
  }) =>
      repository.addAnswer(questionId: questionId, author: author, text: text);
}
