import '../../../auth/domain/entities/app_user.dart';

sealed class QuestionsEvent {}

class QuestionsSubscribed extends QuestionsEvent {}

class QuestionAsked extends QuestionsEvent {
  QuestionAsked({required this.author, required this.text});

  final AppUser author;
  final String text;
}

class QuestionEdited extends QuestionsEvent {
  QuestionEdited({required this.questionId, required this.text});

  final String questionId;
  final String text;
}

class QuestionDeleted extends QuestionsEvent {
  QuestionDeleted(this.questionId);

  final String questionId;
}

class QuestionRestored extends QuestionsEvent {
  QuestionRestored(this.questionId);

  final String questionId;
}
