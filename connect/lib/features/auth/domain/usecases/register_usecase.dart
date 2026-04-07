import 'package:equatable/equatable.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Register Use Case
/// Registers a new user with email and password
class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  /// Execute registration
  Future<User> call(RegisterParams params) async {
    return await _repository.signUp(
      email: params.email,
      password: params.password,
      name: params.name,
    );
  }
}

/// Register Parameters
class RegisterParams extends Equatable {
  final String email;
  final String password;
  final String? name;

  const RegisterParams({
    required this.email,
    required this.password,
    this.name,
  });

  @override
  List<Object?> get props => [email, password, name];
}