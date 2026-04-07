import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/user.dart' as domain;

/// Supabase Auth Data Source
/// Handles all Supabase Auth operations
class SupabaseAuthDataSource {
  final SupabaseClient _client;

  SupabaseAuthDataSource(this._client);

  /// Sign in with email/password
  Future<domain.User> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Login failed. Please try again.');
    }

    return await _getUserProfile(response.user!.id);
  }

  /// Sign up with email/password
  Future<domain.User> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Registration failed. Please try again.');
    }

    // Create user profile
    await _client.from('profiles').insert({
      'id': response.user!.id,
      'email': email,
      'name': name,
    });

    return await _getUserProfile(response.user!.id);
  }

  /// Sign out
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Get current user
  domain.User? getCurrentUser() {
    final session = _client.auth.currentSession;
    if (session == null) return null;
    return domain.User(
      id: session.user.id,
      email: session.user.email ?? '',
      createdAt: DateTime.now(),
    );
  }

  /// Get user profile from database
  Future<domain.User> _getUserProfile(String userId) async {
    final response = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) {
      // Create basic profile if not exists
      return domain.User(
        id: userId,
        email: _client.auth.currentSession?.user.email ?? '',
        createdAt: DateTime.now(),
      );
    }

    return domain.User.fromMap(response);
  }

  /// Get user profile by ID
  Future<domain.User?> getUserProfile(String userId) async {
    final response = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) return null;
    return domain.User.fromMap(response);
  }

  /// Update user profile
  Future<domain.User> updateProfile(domain.User user) async {
    await _client.from('profiles').update(user.toMap()).eq(
          'id',
          user.id,
        );

    return user;
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  /// Join waitlist
  Future<void> joinWaitlist(String email) async {
    // Check if already on waitlist
    final existing = await _client
        .from('waitlist')
        .select()
        .eq('email', email)
        .maybeSingle();

    if (existing != null) return; // Already on waitlist

    await _client.from('waitlist').insert({
      'email': email,
    });
  }

  /// Check if on waitlist
  Future<bool> isOnWaitlist(String email) async {
    final response = await _client
        .from('waitlist')
        .select()
        .eq('email', email)
        .maybeSingle();

    return response != null;
  }

  /// Refresh session
  Future<void> refreshSession() async {
    await _client.auth.refreshSession();
  }
}