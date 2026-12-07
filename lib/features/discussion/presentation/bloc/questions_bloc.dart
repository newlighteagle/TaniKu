import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/question.dart';
import '../../domain/usecases/ask_question.dart';
import '../../domain/usecases/delete_question.dart';
import '../../domain/usecases/edit_question.dart';
import '../../domain/usecases/restore_question.dart';
import '../../domain/usecases/watch_questions.dart';
import 'questions_event.dart';
import 'questions_state.dart';

class QuestionsBloc extends Bloc<QuestionsEvent, QuestionsState> {
  QuestionsBloc({
    required this.watchQuestions,
    required this.askQuestion,
    required this.editQuestion,
    required this.deleteQuestion,
    required this.restoreQuestion,
  }) : super(QuestionsLoading()) {
    on<QuestionsSubscribed>((event, emit) {
      return emit.forEach<List<Question>>(
        watchQuestions(),
        onData: (questions) => QuestionsLoaded(questions),
        onError: (error, _) => QuestionsError(_message(error)),
      );
    });

    on<QuestionAsked>((event, emit) {
      return _send(
        emit,
        () => askQuestion(author: event.author, text: event.text),
      );
    });

    on<QuestionEdited>((event, emit) {
      return _send(
        emit,
        () => editQuestion(questionId: event.questionId, text: event.text),
      );
    });

    on<QuestionDeleted>((event, emit) {
      return _send(emit, () => deleteQuestion(event.questionId));
    });

    on<QuestionRestored>((event, emit) {
      return _send(emit, () => restoreQuestion(event.questionId));
    });
  }

  final WatchQuestions watchQuestions;
  final AskQuestion askQuestion;
  final EditQuestion editQuestion;
  final DeleteQuestion deleteQuestion;
  final RestoreQuestion restoreQuestion;

  Future<void> _send(
    Emitter<QuestionsState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } catch (e) {
      final current = state;
      final questions = current is QuestionsLoaded
          ? current.questions
          : <Question>[];
      emit(QuestionSendFailed(questions, _message(e)));
    }
  }

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');
}
