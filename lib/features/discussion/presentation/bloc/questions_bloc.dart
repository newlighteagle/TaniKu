import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/question.dart';
import '../../domain/usecases/ask_question.dart';
import '../../domain/usecases/watch_questions.dart';
import 'questions_event.dart';
import 'questions_state.dart';

class QuestionsBloc extends Bloc<QuestionsEvent, QuestionsState> {
  QuestionsBloc({required this.watchQuestions, required this.askQuestion})
    : super(QuestionsLoading()) {
    on<QuestionsSubscribed>((event, emit) {
      return emit.forEach<List<Question>>(
        watchQuestions(),
        onData: (questions) => QuestionsLoaded(questions),
        onError: (error, _) => QuestionsError(_message(error)),
      );
    });

    on<QuestionAsked>((event, emit) async {
      try {
        await askQuestion(author: event.author, text: event.text);
      } catch (e) {
        final current = state;
        final questions = current is QuestionsLoaded
            ? current.questions
            : <Question>[];
        emit(QuestionSendFailed(questions, _message(e)));
      }
    });
  }

  final WatchQuestions watchQuestions;
  final AskQuestion askQuestion;

  String _message(Object error) =>
      error.toString().replaceFirst('Exception: ', '');
}
