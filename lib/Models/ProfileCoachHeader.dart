class CoachHeaderModel {
  final String name;
  final String role;
  final String academy;
  final String buttonText;
  final String? imageUrl;

  const CoachHeaderModel({
    required this.name,
    required this.role,
    required this.academy,
    required this.buttonText,
    this.imageUrl,
  });
}
