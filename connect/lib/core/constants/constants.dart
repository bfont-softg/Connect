/// Connect App Constants
/// App-wide configuration and constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Connect';
  static const String appTagline = "World's Connection Movement";
  static const String appVersion = '1.0.0';

  // API Configuration
  // TODO: Replace with your actual Supabase URL and key
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // MBTI API
  static const String mbtiApiBaseUrl = '/api/personality';
  static const String mbtiQuestionsEndpoint = '/questions';
  static const String mbtiSubmitEndpoint = '/submit';

  // Supabase Storage Buckets
  static const String voiceNotesBucket = 'voice-notes';
  static const String avatarsBucket = 'avatars';
  static const String storyCardsBucket = 'story-cards';
  static const String vibeCapsulesBucket = 'vibe-capsules';

  // Auth Configuration
  static const int authSessionDurationMinutes = 60 * 24 * 7; // 7 days
  static const int passwordMinLength = 8;

  // Matching Configuration
  static const int matchMomentsPerDay = 3;
  static const int matchMomentsRefreshHours = 24;

  // Voice Verification
  static const int voiceNoteMinDurationSeconds = 5;
  static const int voiceNoteMaxDurationSeconds = 30;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const int apiTimeoutSeconds = 30;
  static const int uploadTimeoutSeconds = 120;

  // Cache Duration
  static const int cacheDurationHours = 24;
  static const int profileCacheDurationMinutes = 15;

  // Feature Flags
  static const bool enableWaitlist = true;
  static const bool enableVip = true;
  static const bool enableVoiceVerification = true;
  static const bool enableCultureRooms = true;
  static const bool enableTravelBuddy = true;
  static const bool enablePricing = true;
}