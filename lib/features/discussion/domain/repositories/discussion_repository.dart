import '../../../auth/domain/entities/app_user.dart';
import '../entities/answer.dart';
import '../entities/question.dart';

abstract class DiscussionRepository {
  Stream<List<Question>> watchQuestions();

  Future<void> askQuestion({required AppUser author, required String text});

  Stream<List<Answer>> watchAnswers(String questionId);

  Future<void> addAnswer({
    required String questionId,
    required AppUser author,
    required String text,
  });
}
