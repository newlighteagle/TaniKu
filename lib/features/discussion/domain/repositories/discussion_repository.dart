import '../../../auth/domain/entities/app_user.dart';
import '../entities/answer.dart';
import '../entities/question.dart';

abstract class DiscussionRepository {
  Stream<List<Question>> watchQuestions();

  Future<void> askQuestion({required AppUser author, required String text});

  Future<void> editQuestion({required String questionId, required String text});

  Future<void> deleteQuestion(String questionId);

  Future<void> restoreQuestion(String questionId);

  Stream<List<Answer>> watchAnswers(String questionId);

  Future<void> addAnswer({
    required String questionId,
    required AppUser author,
    required String text,
  });

  Future<void> editAnswer({
    required String questionId,
    required String answerId,
    required String text,
  });

  Future<void> deleteAnswer({
    required String questionId,
    required String answerId,
  });

  Future<void> restoreAnswer({
    required String questionId,
    required String answerId,
  });
}
