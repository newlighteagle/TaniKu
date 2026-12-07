import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/tip.dart';
import '../../domain/repositories/tip_repository.dart';
import '../datasources/tip_remote_data_source.dart';

class TipRepositoryImpl implements TipRepository {
  const TipRepositoryImpl(this.remoteDataSource);

  final TipRemoteDataSource remoteDataSource;

  @override
  Future<List<Tip>> getTips() async {
    try {
      return await remoteDataSource.getTips();
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw Exception('Tidak punya izin membaca tips. Cek Rules Firestore.');
      }
      throw Exception('Gagal memuat tips. Periksa koneksi internet.');
    }
  }
}
