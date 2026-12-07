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

class AnswerEdited extends AnswersEvent {
  AnswerEdited({
    required this.questionId,
    required this.answerId,
    required this.text,
  });

  final String questionId;
  final String answerId;
  final String text;
}

class AnswerDeleted extends AnswersEvent {
  AnswerDeleted({required this.questionId, required this.answerId});

  final String questionId;
  final String answerId;
}

class AnswerRestored extends AnswersEvent {
  AnswerRestored({required this.questionId, required this.answerId});

  final String questionId;
  final String answerId;
}
