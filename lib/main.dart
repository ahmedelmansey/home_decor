import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:home_decor/core/auth/di/injection_container.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/session_bloc/session_auth_state.dart';
import 'package:home_decor/features/main/main_screen.dart';
import 'package:home_decor/features/splash/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SessionBloc>()..add(CheckAuthStatusEvent()),
      child: MaterialApp(
        title: 'Home Decor',
        debugShowCheckedModeBanner: false,
        home: AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionAuthState>(
      builder: (BuildContext context, state) {
        if (state is SessionInitial || state is SessionLoading) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFFFAF0E6)),
            ),
          );
        } else if (state is Authenticated) {
          return MainScreen();
        } else {
          return SplashScreen();
        }
      },
    );
  }
}
