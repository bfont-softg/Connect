import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

/// GetIt Service Locator
/// Dependency injection for the entire app
final GetIt sl = GetIt.instance;

/// Initialize all dependencies
Future<void> initializeDependencies() async {
  // ═══════════════════════════════════════════════════════════════════════════════════
  // EXTERNAL DEPENDENCIES
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // HTTP Client
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // ═══════════════════════════════════════════════════════════════════════════════════
  // CORE SERVICES
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Supabase is initialized in main.dart
  // We provide access via service locator
  // Note: SupabaseClientManager is a static class, not an instance
  // Skip registration - access directly via SupabaseClientManager.instance

  // ═══════════════════════════════════════════════════════════════════════════════════
  // FEATURES - AUTH
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Data Sources
  // sl.registerLazySingleton<AuthRemoteDataSource>(
  //   () => SupabaseAuthDataSource(sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(sl()),
  // );

  // Use Cases
  // sl.registerLazySingleton<LoginUseCase>(
  //   () => LoginUseCase(sl()),
  // );
  // sl.registerLazySingleton<RegisterUseCase>(
  //   () => RegisterUseCase(sl()),
  // );
  // sl.registerLazySingleton<LogoutUseCase>(
  //   () => LogoutUseCase(sl()),
  // );

  // BLoC
  // sl.registerFactory<AuthBloc>(() => AuthBloc(
  //   loginUseCase: sl(),
  //   registerUseCase: sl(),
  //   logoutUseCase: sl(),
  // ));

  // ═══════════════════════════════════════════════════════════════════════════════════
  // FEATURES - MBTI
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Data Sources
  // sl.registerLazySingleton<MbtiRemoteDataSource>(
  //   () => MbtiApiDataSource(sl(), sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<MbtiRepository>(
  //   () => MbtiRepositoryImpl(sl()),
  // );

  // Use Cases
  // sl.registerLazySingleton<GetQuestionsUseCase>(
  //   () => GetQuestionsUseCase(sl()),
  // );
  // sl.registerLazySingleton<SubmitAnswersUseCase>(
  //   () => SubmitAnswersUseCase(sl()),
  // );

  // Cubit
  // sl.registerFactory<MbtiCubit>(() => MbtiCubit(
  //   getQuestionsUseCase: sl(),
  //   submitAnswersUseCase: sl(),
  // ));

  // ═══════════════════════════════════════════════════════════════════════════════════
  // FEATURES - VOICE VERIFICATION
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Data Sources
  // sl.registerLazySingleton<VoiceStorageDataSource>(
  //   () => SupabaseVoiceStorageDataSource(sl()),
  // );
  // sl.registerLazySingleton<VoiceAnalysisDataSource>(
  //   () => HuggingFaceVoiceAnalysisDataSource(sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<VoiceRepository>(
  //   () => VoiceRepositoryImpl(
  //     storageDataSource: sl(),
  //     analysisDataSource: sl(),
  //   ),
  // );

  // Use Cases
  // sl.registerLazySingleton<SubmitVoiceNoteUseCase>(
  //   () => SubmitVoiceNoteUseCase(sl()),
  // );

  // Cubit
  // sl.registerFactory<VoiceCubit>(() => VoiceCubit(
  //   submitVoiceNoteUseCase: sl(),
  // ));

  // ═══════════════════════════════════════════════════════════════════════════════════
  // FEATURES - MATCHING
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Data Sources
  // sl.registerLazySingleton<MatchingDataSource>(
  //   () => SupabaseMatchingDataSource(sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<MatchingRepository>(
  //   () => MatchingRepositoryImpl(sl()),
  // );

  // Use Cases
  // sl.registerLazySingleton<GetMatchMomentsUseCase>(
  //   () => GetMatchMomentsUseCase(sl()),
  // );
  // sl.registerLazySingleton<ConnectUseCase>(
  //   () => ConnectUseCase(sl()),
  // );

  // BLoC
  // sl.registerFactory<MatchingBloc>(() => MatchingBloc(
  //   getMatchMomentsUseCase: sl(),
  //   connectUseCase: sl(),
  // ));

  // ═══════════════════════════════════════════════════════════════════════════════════
  // FEATURES - COMMUNITIES
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Data Sources
  // sl.registerLazySingleton<CommunitiesDataSource>(
  //   () => SupabaseCommunitiesDataSource(sl()),
  // );

  // Repositories
  // sl.registerLazySingleton<CommunitiesRepository>(
  //   () => CommunitiesRepositoryImpl(sl()),
  // );

  // Use Cases
  // sl.registerLazySingleton<GetCultureRoomsUseCase>(
  //   () => GetCultureRoomsUseCase(sl()),
  // );
  // sl.registerLazySingleton<JoinRoomUseCase>(
  //   () => JoinRoomUseCase(sl()),
  // );

  // BLoC
  // sl.registerFactory<CommunitiesBloc>(() => CommunitiesBloc(
  //   getCultureRoomsUseCase: sl(),
  //   joinRoomUseCase: sl(),
  // ));

  // ═���═��═══════════════════════════════════════════════════════════════════════════════
  // FEATURES - NOTIFICATIONS
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // Service
  // sl.registerLazySingleton<NotificationService>(
  //   () => NotificationServiceImpl(),
  // );

  debugPrint('[DI] Dependencies initialized');
}

/// Reset all dependencies (for testing)
Future<void> resetDependencies() async {
  await sl.reset();
  await initializeDependencies();
}