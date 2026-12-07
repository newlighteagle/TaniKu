import '../../../auth/domain/entities/app_user.dart';

sealed class AnswersEvent {}

class AnswersSubscribed extends AnswersEvent {
  AnswersSubscribed(this.questionId);

  final String questionId;
}

class AnswerAdded extends AnswersEvent {
  AnswerAdded({
    required this.questionId,
    required this.author,
    required this.text,
  });

  final String questionId;
  final AppUser author;
  final String text;
}
