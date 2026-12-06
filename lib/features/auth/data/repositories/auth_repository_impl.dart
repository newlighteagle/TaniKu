import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this.remoteDataSource);

  final AuthRemoteDataSource remoteDataSource;

  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) => _guard(
    () =>
        remoteDataSource.register(name: name, email: email, password: password),
  );

  @override
  Future<AppUser> login({required String email, required String password}) =>
      _guard(() => remoteDataSource.login(email: email, password: password));

  @override
  Future<void> logout() => _guard(remoteDataSource.logout);

  @override
  Future<AppUser?> getCurrentUser() => _guard(remoteDataSource.getCurrentUser);

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      throw Exception(_authMessage(e.code));
    } on FirebaseException catch (e) {
      throw Exception('Gagal mengakses data pengguna (${e.code}).');
    }
  }

  String _authMessage(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan masuk.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'weak-password':
        return 'Password minimal 6 karakter.';
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'Email atau password salah.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi nanti.';
      default:
        return 'Terjadi kesalahan ($code).';
    }
  }
}
