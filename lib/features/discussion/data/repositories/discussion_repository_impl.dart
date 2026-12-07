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
  Future<void> askQuestion({
    required AppUser author,
    required String text,
  }) async {
    try {
      await remoteDataSource.askQuestion(author: author, text: text);
    } catch (e) {
      _rethrow(e);
    }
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
  }) async {
    try {
      await remoteDataSource.addAnswer(
        questionId: questionId,
        author: author,
        text: text,
      );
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
