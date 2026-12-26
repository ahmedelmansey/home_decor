import 'package:flutter/material.dart';
import 'package:home_decor/features/onboarding/controller/onboarding_controller.dart';
import 'package:home_decor/features/onboarding/models/onboarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => OnboardingController(),
      builder: (BuildContext context, Widget? child) {
        final controller = context.read<OnboardingController>();
        return Scaffold(
          backgroundColor: Color(0xFFFFFFFF),
          body: Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    PageView.builder(
                      onPageChanged: (int index) {
                        controller.onPageChanged(index);
                      },
                      controller: controller.pageController,
                      itemCount: OnboardingModel.onboardingList.length,
                      itemBuilder: (BuildContext context, int index) {
                        final onboardingPage =
                            OnboardingModel.onboardingList[index];
                        return Column(
                          children: [
                            Image.asset(
                              onboardingPage.image,
                              width: double.infinity,
                              height: MediaQuery.sizeOf(context).height * 0.65,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(height: 30),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24),
                              child: Text(
                                onboardingPage.title,
                                style: TextStyle(
                                  color: Color(0xFF000000),
                                  fontWeight: FontWeight.w800,
                                  fontSize: 24,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24),
                              child: Text(
                                onboardingPage.description,
                                style: TextStyle(
                                  color: Color(0xFFA8A8A9),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    Consumer<OnboardingController>(
                      builder:
                          (
                            BuildContext context,
                            OnboardingController value,
                            Widget? child,
                          ) {
                            if (value.isLastPage) return SizedBox.shrink();
                            return Positioned(
                              top: 120,
                              right: 15,
                              child: TextButton(
                                onPressed: () =>
                                    value.completeOnboarding(context),
                                child: Row(
                                  children: [
                                    Text(
                                      'Skip',
                                      style: TextStyle(
                                        color: Color(0xFF4B4544),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(
                                      Icons.arrow_forward,
                                      color: Color(0xFF4B4544),
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer<OnboardingController>(
                      builder:
                          (
                            BuildContext context,
                            OnboardingController value,
                            Widget? child,
                          ) => value.currentIndex == 0
                          ? SizedBox()
                          : TextButton(
                              onPressed: () => value.prevPage(),
                              child: Text(
                                "prev",
                                style: TextStyle(
                                  color: Color(0xFFCC7861),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                    ),
                    SmoothPageIndicator(
                      controller: controller.pageController,
                      count: OnboardingModel.onboardingList.length,
                      effect: ExpandingDotsEffect(
                        dotColor: Color(0xFFFAF0E6),
                        activeDotColor: Color(0xFFF4B5A4),
                        dotHeight: 7,
                        dotWidth: 15,
                      ),
                    ),
                    Consumer<OnboardingController>(
                      builder:
                          (
                            BuildContext context,
                            OnboardingController value,
                            Widget? child,
                          ) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFF4B5A4),
                                foregroundColor: Color(0xFFCC7861),
                                fixedSize: Size(160, 40),
                              ),
                              onPressed: () => value.nextPage(
                                OnboardingModel.onboardingList.length,
                                context,
                              ),
                              child: Text(
                                value.isLastPage ? "Get Started" : "Next",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                ),
                              ),
                            );
                          },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
