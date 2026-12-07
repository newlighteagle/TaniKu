import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../auth/domain/entities/app_user.dart';
import '../models/answer_model.dart';
import '../models/question_model.dart';

class DiscussionRemoteDataSource {
  const DiscussionRemoteDataSource(this.firestore);

  final FirebaseFirestore firestore;

  CollectionReference<Map<String, dynamic>> get _questions =>
      firestore.collection('questions');

  CollectionReference<Map<String, dynamic>> _answers(String questionId) =>
      _questions.doc(questionId).collection('answers');

  Stream<List<QuestionModel>> watchQuestions() {
    return _questions
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => QuestionModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> askQuestion({required AppUser author, required String text}) {
    return _questions.add(_post(author, text));
  }

  Future<void> editQuestion({
    required String questionId,
    required String text,
  }) {
    return _questions.doc(questionId).update(_edit(text));
  }

  Future<void> deleteQuestion(String questionId) {
    return _questions.doc(questionId).update({'deleted': true});
  }

  Future<void> restoreQuestion(String questionId) {
    return _questions.doc(questionId).update({'deleted': false});
  }

  Stream<List<AnswerModel>> watchAnswers(String questionId) {
    return _answers(questionId)
        .orderBy('createdAt')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AnswerModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addAnswer({
    required String questionId,
    required AppUser author,
    required String text,
  }) {
    return _answers(questionId).add(_post(author, text));
  }

  Future<void> editAnswer({
    required String questionId,
    required String answerId,
    required String text,
  }) {
    return _answers(questionId).doc(answerId).update(_edit(text));
  }

  Future<void> deleteAnswer({
    required String questionId,
    required String answerId,
  }) {
    return _answers(questionId).doc(answerId).update({'deleted': true});
  }

  Future<void> restoreAnswer({
    required String questionId,
    required String answerId,
  }) {
    return _answers(questionId).doc(answerId).update({'deleted': false});
  }

  Map<String, dynamic> _post(AppUser author, String text) {
    return {
      'text': text,
      'authorId': author.uid,
      'authorName': author.name,
      'authorRole': author.role,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  Map<String, dynamic> _edit(String text) {
    return {'text': text, 'editedAt': FieldValue.serverTimestamp()};
  }
}
