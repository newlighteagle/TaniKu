import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/answer.dart';
import '../../domain/usecases/add_answer.dart';
import '../../domain/usecases/delete_answer.dart';
import '../../domain/usecases/edit_answer.dart';
import '../../domain/usecases/restore_answer.dart';
import '../../domain/usecases/watch_answers.dart';
import 'answers_event.dart';
import 'answers_state.dart';

class AnswersBloc extends Bloc<AnswersEvent, AnswersState> {
  AnswersBloc({
    required this.watchAnswers,
    required this.addAnswer,
    required this.editAnswer,
    required this.deleteAnswer,
    required this.restoreAnswer,
  }) : super(AnswersLoading()) {
    on<AnswersSubscribed>((event, emit) {
      return emit.forEach<List<Answer>>(
        watchAnswers(event.questionId),
        onData: (answers) => AnswersLoaded(answers),
        onError: (error, _) => AnswersError(_message(error)),
      );
    });

    on<AnswerAdded>((event, emit) {
      return _send(
        emit,
        () => addAnswer(
          questionId: event.questionId,
          author: event.author,
          text: event.text,
        ),
      );
    });

    on<AnswerEdited>((event, emit) {
      return _send(
        emit,
        () => editAnswer(
          questionId: event.questionId,
          answerId: event.answerId,
          text: event.text,
        ),
      );
    });

    on<AnswerDeleted>((event, emit) {
      return _send(
        emit,
        () => deleteAnswer(
          questionId: event.questionId,
          answerId: event.answerId,
        ),
      );
    });

    on<AnswerRestored>((event, emit) {
      return _send(
        emit,
        () => restoreAnswer(
          questionId: event.questionId,
          answerId: event.answerId,
        ),
      );
    });
  }

  final WatchAnswers watchAnswers;
  final AddAnswer addAnswer;
  final EditAnswer editAnswer;
  final DeleteAnswer deleteAnswer;
  final RestoreAnswer restoreAnswer;

  Future<void> _send(
    Emitter<AnswersState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } catch (e) {
      final current = state;
      final answers = current is AnswersLoaded ? current.answers : <Answer>[];
      emit(AnswerSendFailed(answers, _message(e)));
    }
  }

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');
}
