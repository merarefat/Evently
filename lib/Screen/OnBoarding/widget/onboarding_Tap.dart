class OnboardingModel {
  final String image;
  final String title;
  final String description;
  final bool showConfig;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
    this.showConfig = false,
  });
}