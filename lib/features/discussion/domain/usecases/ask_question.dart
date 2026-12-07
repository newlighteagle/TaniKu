import '../../../auth/domain/entities/app_user.dart';
import '../repositories/discussion_repository.dart';

class AskQuestion {
  const AskQuestion(this.repository);

  final DiscussionRepository repository;

  Future<void> call({required AppUser author, required String text}) =>
      repository.askQuestion(author: author, text: text);
}
