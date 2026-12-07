import '../entities/answer.dart';
import '../repositories/discussion_repository.dart';

class WatchAnswers {
  const WatchAnswers(this.repository);

  final DiscussionRepository repository;

  Stream<List<Answer>> call(String questionId) =>
      repository.watchAnswers(questionId);
}
