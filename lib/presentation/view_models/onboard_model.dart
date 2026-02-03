class OnboardModel {
  final String image, title, description;
  OnboardModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

final List<OnboardModel> onboardData = [
  OnboardModel(
    image: "assets/images/onboard1.png",
    title: 'Discover Delicious Recipes',
    description:
        'Explore a world of hand-picked recipes made for every taste, mood, and moment—right at your fingertips.',
  ),
  OnboardModel(
    image: "assets/images/onboard2.png",
    title: 'Cook With Confidence',
    description:
        'Keep all your favorite recipes in one place and come back anytime to cook what you love',
  ),
  OnboardModel(
    image: "assets/images/onboard3.png",
    title: 'Cook Like a Pro',
    description:
        'Smart instructions and helpful tips guide you through every step',
  ),
];
