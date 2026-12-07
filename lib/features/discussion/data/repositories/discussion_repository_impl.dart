import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/answer.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/discussion_repository.dart';
import '../datasources/discussion_remote_data_source.dart';

class DiscussionRepositoryImpl implements DiscussionRepository {
  const DiscussionRepositoryImpl(this.remoteDataSource);

  final DiscussionRemoteDataSource remoteDataSource;

  @override
  Stream<List<Question>> watchQuestions() {
    return remoteDataSource.watchQuestions().handleError(_rethrow);
  }

  @override
  Future<void> askQuestion({required AppUser author, required String text}) {
    return _guard(
      () => remoteDataSource.askQuestion(author: author, text: text),
    );
  }

  @override
  Future<void> editQuestion({
    required String questionId,
    required String text,
  }) {
    return _guard(
      () => remoteDataSource.editQuestion(questionId: questionId, text: text),
    );
  }

  @override
  Future<void> deleteQuestion(String questionId) {
    return _guard(() => remoteDataSource.deleteQuestion(questionId));
  }

  @override
  Future<void> restoreQuestion(String questionId) {
    return _guard(() => remoteDataSource.restoreQuestion(questionId));
  }

  @override
  Stream<List<Answer>> watchAnswers(String questionId) {
    return remoteDataSource.watchAnswers(questionId).handleError(_rethrow);
  }

  @override
  Future<void> addAnswer({
    required String questionId,
    required AppUser author,
    required String text,
  }) {
    return _guard(
      () => remoteDataSource.addAnswer(
        questionId: questionId,
        author: author,
        text: text,
      ),
    );
  }

  @override
  Future<void> editAnswer({
    required String questionId,
    required String answerId,
    required String text,
  }) {
    return _guard(
      () => remoteDataSource.editAnswer(
        questionId: questionId,
        answerId: answerId,
        text: text,
      ),
    );
  }

  @override
  Future<void> deleteAnswer({
    required String questionId,
    required String answerId,
  }) {
    return _guard(
      () => remoteDataSource.deleteAnswer(
        questionId: questionId,
        answerId: answerId,
      ),
    );
  }

  @override
  Future<void> restoreAnswer({
    required String questionId,
    required String answerId,
  }) {
    return _guard(
      () => remoteDataSource.restoreAnswer(
        questionId: questionId,
        answerId: answerId,
      ),
    );
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      _rethrow(e);
    }
  }

  Never _rethrow(Object error) {
    if (error is FirebaseException && error.code == 'permission-denied') {
      throw Exception('Tidak punya izin. Cek Rules Firestore.');
    }
    throw Exception('Gagal terhubung ke server. Periksa koneksi internet.');
  }
}
