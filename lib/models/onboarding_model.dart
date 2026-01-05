class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

List<OnboardingModel> contents = [
  OnboardingModel(
    title: "Easy Time Management",
    image: "assets/images/2.png",
    description:
        "With management based on priority and daily tasks, it will give you convenience in managing and determining the tasks that must be done first",
  ),
  OnboardingModel(
    title: "Increase Work Effectiveness",
    image: "assets/images/3.png",
    description:
        "Time management and the determination of more important tasks will give your job statistics better and always improve",
  ),
  OnboardingModel(
    title: "Reminder Notification",
    image: "assets/images/4.png",
    description:
        "The advantage of this application is that it also provides reminders for you so you don't forget to keep doing your assignments well",
  ),
];
