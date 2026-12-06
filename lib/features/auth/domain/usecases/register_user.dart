import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class RegisterUser {
  const RegisterUser(this.repository);

  final AuthRepository repository;

  Future<AppUser> call({
    required String name,
    required String email,
    required String password,
  }) => repository.register(name: name, email: email, password: password);
}
