import 'package:home_decor/core/constant/image_asset.dart';

class OnboardingModel {
  final String title;

  final String description;

  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });

  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
      title: "Confortable Space",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit\n,sed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua. ",
      image: ImageAsset.onboarding1,
    ),
    OnboardingModel(
      title: "Modern Design",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit\n,sed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua. ",
      image: ImageAsset.onboarding2,
    ),
    OnboardingModel(
      title: "Styled Living",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit\n,sed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua. ",
      image: ImageAsset.onboarding3,
    ),
    OnboardingModel(
      title: "Relaxing Furniture",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit\n,sed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua. ",
      image: ImageAsset.onboarding4,
    ),
  ];
}
