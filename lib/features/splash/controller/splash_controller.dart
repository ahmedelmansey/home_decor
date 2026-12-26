import 'package:flutter/material.dart';
import 'package:home_decor/core/auth/local_data/preferences_manager.dart';
import 'package:home_decor/core/enums/splash_destination.dart';
import 'package:home_decor/features/auth/presentaion/screens/sign_in_screen.dart';
import 'package:home_decor/features/main/main_screen.dart';
import 'package:home_decor/features/onboarding/onboarding_screen.dart';

class SplashController extends ChangeNotifier {
  bool _hasNavigated = false;

  Future<SplashDestination> resolveDestination() async {
    await Future.delayed(Duration(seconds: 3));

    final bool isLoggedIn =
        PreferencesManager().getBool("is_loggedIn") ?? false;
    final bool onboardingCompleted =
        PreferencesManager().getBool("onboarding_complete") ?? false;

    if (!onboardingCompleted) {
      return SplashDestination.onboarding;
    } else if (!isLoggedIn) {
      return SplashDestination.signIn;
    } else {
      return SplashDestination.main;
    }
  }

  void navigateOnce(BuildContext context, SplashDestination destination) {
    if (_hasNavigated || !context.mounted) return;
    _hasNavigated = true;

    final Widget targetScreen = switch (destination) {
      SplashDestination.onboarding => OnboardingScreen(),
      SplashDestination.signIn => SignInPage(),
      SplashDestination.main => MainScreen(),
    };

    Navigator.push(
      context,
      MaterialPageRoute(builder: (BuildContext context) => targetScreen),
    );
  }
}
