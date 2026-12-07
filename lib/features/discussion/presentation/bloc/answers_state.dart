import '../../domain/entities/answer.dart';

sealed class AnswersState {}

class AnswersLoading extends AnswersState {}

class AnswersLoaded extends AnswersState {
  AnswersLoaded(this.answers);

  final List<Answer> answers;
}

class AnswerSendFailed extends AnswersLoaded {
  AnswerSendFailed(super.answers, this.message);

  final String message;
}

class AnswersError extends AnswersState {
  AnswersError(this.message);

  final String message;
}
