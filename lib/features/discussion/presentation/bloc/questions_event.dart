import '../../../auth/domain/entities/app_user.dart';

sealed class QuestionsEvent {}

class QuestionsSubscribed extends QuestionsEvent {}

class QuestionAsked extends QuestionsEvent {
  QuestionAsked({required this.author, required this.text});

  final AppUser author;
  final String text;
}
