import 'package:equatable/equatable.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Login Use Case
/// Authenticates a user with email and password
class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  /// Execute login
  Future<User> call(LoginParams params) async {
    return await _repository.signIn(
      email: params.email,
      password: params.password,
    );
  }
}

/// Login Parameters
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}