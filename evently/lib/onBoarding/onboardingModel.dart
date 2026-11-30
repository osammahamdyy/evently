class OnboardingModel {
  final String image;
  final String title;
  final String description;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

const List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    image: 'lib/Assets/images/being-creative.png',
    title: 'Personalize Your Experience',
    description:
        'Choose your preferred theme to get started with a comfortable, '
        'tailored experience that suits your style.',
  ),
  OnboardingModel(
    image: 'lib/Assets/images/hot-trending.png',
    title: 'Find Events That Inspire You',
    description:
        'Dive into a world of events crafted to fit your unique interests. '
        'Whether it\'s live music, art workshops, networking, or sports, '
        'find it all here.',
  ),
  OnboardingModel(
    image: 'lib/Assets/images/manager-desk.png',
    title: 'Effortless Event Planning',
    description:
        'Take the hassle out of organizing events. Create, manage, and '
        'track all your events in one place, from invitations to RSVPs.',
  ),
  OnboardingModel(
    image: 'lib/Assets/images/social-media.png',
    title: 'Connect with Friends & Share Moments',
    description:
        'Make every event memorable by sharing the experience with others. '
        'Invite friends, keep the conversation going, and celebrate together.',
  ),
];