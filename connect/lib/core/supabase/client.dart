import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

/// Supabase Client Singleton
/// Handles all Supabase connections: Auth, Database, Realtime, Storage
class SupabaseClientManager {
  SupabaseClientManager._();

  static SupabaseClient? _instance;
  static bool _initialized = false;

  /// Initialize Supabase
  /// Call this before runApp()
  static Future<void> initialize({
    required String url,
    required String anonKey,
    bool debug = false,
  }) async {
    if (_initialized) return;

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
      debug: debug,
    );

    _instance = Supabase.instance.client;
    _initialized = true;

    if (kDebugMode) {
      debugPrint('[Supabase] Initialized: $url');
    }
  }

  /// Get the Supabase client instance
  static SupabaseClient get instance {
    if (_instance == null) {
      throw Exception(
        'SupabaseClient not initialized. Call SupabaseClientManager.initialize() first.',
      );
    }
    return _instance!;
  }

  /// Check if initialized
  static bool get isInitialized => _initialized;

  /// Sign out
  static Future<void> signOut() async {
    await instance.auth.signOut();
  }
}

/// Storage helpers
class SupabaseStorageHelper {
  SupabaseStorageHelper._();

  static SupabaseClient get _client => SupabaseClientManager.instance;

  /// Voice notes bucket
  static dynamic get voiceNotes => _client.storage.from('voice-notes');

  /// Avatars bucket
  static dynamic get avatars => _client.storage.from('avatars');

  /// Story cards bucket
  static dynamic get storyCards => _client.storage.from('story-cards');

  /// Vibe capsules bucket
  static dynamic get vibeCapsules => _client.storage.from('vibe-capsules');
}

/// Realtime helpers
class SupabaseRealtime {
  SupabaseRealtime._();

  static SupabaseClient get _client => SupabaseClientManager.instance;

  /// Subscribe to table changes
  static RealtimeChannel subscribeToTable(String table) {
    return _client.channel('public:$table');
  }

  /// Subscribe to a specific row
  static RealtimeChannel subscribeToRow(String table, String rowId) {
    return _client.channel(
      'public:$table:eq.id=$rowId',
    );
  }

  /// Subscribe to user's messages
  static RealtimeChannel subscribeToMessages(String conversationId) {
    return _client.channel('messages:conversation_id=eq.$conversationId');
  }
}