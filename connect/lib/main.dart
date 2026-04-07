import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme/theme.dart';
import 'core/theme/colors.dart';
import 'core/router/app_router.dart';
import 'core/di/injection.dart';
import 'core/constants/constants.dart';
import 'features/auth/application/auth_bloc.dart';
import 'features/auth/data/datasources/supabase_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ═══════════════════════════════════════════════════════════════════════════════════
  // SETUP: Orientation, Status Bar, System UI
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: ConnectColors.softIvory,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  // ═══════════════════════════════════════════════════════════════════════════════════
  // SETUP: Supabase
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // TODO: Replace with your actual Supabase credentials
  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
    debug: true, // Set to false in production
  );

  // ═══════════════════════════════════════════════════════════════════════════════════
  // SETUP: Firebase (for Push Notifications)
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  // TODO: Initialize Firebase when you have google-services.json
  // await Firebase.initializeApp();

  // ═══════════════════════════════════════════════════════════════════════════════════
  // SETUP: Dependency Injection
  // ═══════════════════════════════════════════════════════════════════════════════════
  
  await initializeDependencies();

  runApp(const ConnectApp());
}

/// Main App Widget
class ConnectApp extends StatefulWidget {
  const ConnectApp({super.key});

  @override
  State<ConnectApp> createState() => _ConnectAppState();
}

class _ConnectAppState extends State<ConnectApp> {
  late final GoRouter _router;
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    
    // Create router
    _router = AppRouter.createRouter();
    
    // Create Auth BLoC
    final authDataSource = SupabaseAuthDataSource(Supabase.instance.client);
    final authRepository = AuthRepositoryImpl(authDataSource);
    _authBloc = AuthBloc(repository: authRepository);
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(value: _authBloc),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: true,
        theme: ConnectTheme.lightTheme,
        routerConfig: _router,
      ),
    );
  }
}