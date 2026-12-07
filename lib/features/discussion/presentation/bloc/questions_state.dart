import '../../domain/entities/question.dart';

sealed class QuestionsState {}

class QuestionsLoading extends QuestionsState {}

class QuestionsLoaded extends QuestionsState {
  QuestionsLoaded(this.questions);

  final List<Question> questions;
}

class QuestionSendFailed extends QuestionsLoaded {
  QuestionSendFailed(super.questions, this.message);

  final String message;
}

class QuestionsError extends QuestionsState {
  QuestionsError(this.message);

  final String message;
}
