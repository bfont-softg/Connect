import '../entities/user.dart';

/// Auth Repository Abstract
/// Defines the contract for authentication operations
abstract class AuthRepository {
  /// Sign in with email and password
  Future<User> signIn({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<User> signUp({
    required String email,
    required String password,
    String? name,
  });

  /// Sign out
  Future<void> signOut();

  /// Get current authenticated user
  Future<User?> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Get user profile from database
  Future<User?> getUserProfile(String userId);

  /// Update user profile
  Future<User> updateProfile(User user);

  /// Reset password (send reset email)
  Future<void> resetPassword(String email);

  /// Join waitlist
  Future<void> joinWaitlist(String email);

  /// Check if email is on waitlist
  Future<bool> isOnWaitlist(String email);

  /// Refresh token
  Future<void> refreshToken();
}