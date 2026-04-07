import 'package:equatable/equatable.dart';

/// User Entity
/// Represents the authenticated user in the domain layer
class User extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? avatarUrl;
  final String? bio;
  final String? mbtiType;
  final String? voiceTone;
  final String? voiceEmotion;
  final bool isVerified;
  final bool isVip;
  final List<String> badges;
  final DateTime createdAt;
  final DateTime? lastActiveAt;

  const User({
    required this.id,
    required this.email,
    this.name,
    this.avatarUrl,
    this.bio,
    this.mbtiType,
    this.voiceTone,
    this.voiceEmotion,
    this.isVerified = false,
    this.isVip = false,
    this.badges = const [],
    required this.createdAt,
    this.lastActiveAt,
  });

  /// Check if user has completed onboarding
  bool get hasCompletedOnboarding => mbtiType != null;

  /// Check if user has verified voice
  bool get hasVerifiedVoice => voiceTone != null;

  /// Get user display name
  String get displayName => name ?? email.split('@').first;

  /// Create from Supabase data
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['name'] as String?,
      avatarUrl: map['avatar_url'] as String?,
      bio: map['bio'] as String?,
      mbtiType: map['mbti_type'] as String?,
      voiceTone: map['voice_tone'] as String?,
      voiceEmotion: map['voice_emotion'] as String?,
      isVerified: map['is_verified'] as bool? ?? false,
      isVip: map['is_vip'] as bool? ?? false,
      badges: (map['badges'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: DateTime.parse(map['created_at'] as String),
      lastActiveAt: map['last_active_at'] != null
          ? DateTime.parse(map['last_active_at'] as String)
          : null,
    );
  }

  /// Convert to Map for Supabase
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'avatar_url': avatarUrl,
      'bio': bio,
      'mbti_type': mbtiType,
      'voice_tone': voiceTone,
      'voice_emotion': voiceEmotion,
      'is_verified': isVerified,
      'is_vip': isVip,
      'badges': badges,
      'last_active_at': lastActiveAt?.toIso8601String(),
    };
  }

  /// Copy with modified fields
  User copyWith({
    String? id,
    String? email,
    String? name,
    String? avatarUrl,
    String? bio,
    String? mbtiType,
    String? voiceTone,
    String? voiceEmotion,
    bool? isVerified,
    bool? isVip,
    List<String>? badges,
    DateTime? createdAt,
    DateTime? lastActiveAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      mbtiType: mbtiType ?? this.mbtiType,
      voiceTone: voiceTone ?? this.voiceTone,
      voiceEmotion: voiceEmotion ?? this.voiceEmotion,
      isVerified: isVerified ?? this.isVerified,
      isVip: isVip ?? this.isVip,
      badges: badges ?? this.badges,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        avatarUrl,
        bio,
        mbtiType,
        voiceTone,
        voiceEmotion,
        isVerified,
        isVip,
        badges,
        createdAt,
        lastActiveAt,
      ];
}