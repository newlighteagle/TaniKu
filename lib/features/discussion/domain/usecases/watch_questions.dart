import '../entities/question.dart';
import '../repositories/discussion_repository.dart';

class WatchQuestions {
  const WatchQuestions(this.repository);

  final DiscussionRepository repository;

  Stream<List<Question>> call() => repository.watchQuestions();
}
