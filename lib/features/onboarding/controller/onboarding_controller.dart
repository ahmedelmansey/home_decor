import 'package:flutter/material.dart';
import 'package:home_decor/core/auth/local_data/preferences_manager.dart';
import 'package:home_decor/features/auth/presentaion/screens/sign_in_screen.dart';

class OnboardingController extends ChangeNotifier {
  final PageController pageController = PageController();
  int currentIndex = 0;

  bool get isLastPage => currentIndex == 3;

  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void nextPage(int totalPage, BuildContext context) {
    if (!isLastPage) {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding(context);
    }
  }

  Future<void> completeOnboarding(BuildContext context) async {
    await PreferencesManager().setBool("onboarding_complete", true);
    if (!context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) {
          return SignInPage();
        },
      ),
    );
  }

  void prevPage() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }
}
