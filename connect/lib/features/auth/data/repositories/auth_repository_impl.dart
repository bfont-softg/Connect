import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/supabase_auth_datasource.dart';

/// Auth Repository Implementation
/// Implements AuthRepository using Supabase
class AuthRepositoryImpl implements AuthRepository {
  final SupabaseAuthDataSource _dataSource;

  AuthRepositoryImpl(this._dataSource);

  @override
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    return await _dataSource.signIn(
      email: email,
      password: password,
    );
  }

  @override
  Future<User> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    return await _dataSource.signUp(
      email: email,
      password: password,
      name: name,
    );
  }

  @override
  Future<void> signOut() async {
    await _dataSource.signOut();
  }

  @override
  Future<User?> getCurrentUser() async {
    final user = _dataSource.getCurrentUser();
    if (user == null) return null;
    return await _dataSource.getUserProfile(user.id);
  }

  @override
  Future<bool> isAuthenticated() async {
    return _dataSource.getCurrentUser() != null;
  }

  @override
  Future<User?> getUserProfile(String userId) async {
    return await _dataSource.getUserProfile(userId);
  }

  @override
  Future<User> updateProfile(User user) async {
    return await _dataSource.updateProfile(user);
  }

  @override
  Future<void> resetPassword(String email) async {
    await _dataSource.resetPassword(email);
  }

  @override
  Future<void> joinWaitlist(String email) async {
    await _dataSource.joinWaitlist(email);
  }

  @override
  Future<bool> isOnWaitlist(String email) async {
    return await _dataSource.isOnWaitlist(email);
  }

  @override
  Future<void> refreshToken() async {
    await _dataSource.refreshSession();
  }
}