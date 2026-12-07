import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/answer.dart';
import '../../domain/usecases/add_answer.dart';
import '../../domain/usecases/watch_answers.dart';
import 'answers_event.dart';
import 'answers_state.dart';

class AnswersBloc extends Bloc<AnswersEvent, AnswersState> {
  AnswersBloc({required this.watchAnswers, required this.addAnswer})
    : super(AnswersLoading()) {
    on<AnswersSubscribed>((event, emit) {
      return emit.forEach<List<Answer>>(
        watchAnswers(event.questionId),
        onData: (answers) => AnswersLoaded(answers),
        onError: (error, _) => AnswersError(_message(error)),
      );
    });

    on<AnswerAdded>((event, emit) async {
      try {
        await addAnswer(
          questionId: event.questionId,
          author: event.author,
          text: event.text,
        );
      } catch (e) {
        final current = state;
        final answers = current is AnswersLoaded ? current.answers : <Answer>[];
        emit(AnswerSendFailed(answers, _message(e)));
      }
    });
  }

  final WatchAnswers watchAnswers;
  final AddAnswer addAnswer;

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');
}
