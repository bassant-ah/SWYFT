class SwimmerProfileModel {
  final int id;
  final String name;
  final String? imageUrl; // ممكن تبقى null
  final String groupName; // Group A
  final int lane; // Lane 4
  final int age;
  final int level;
  final String specialty; // Competitive Sprinter
  final String academy; // Aquamarine Academy
  final String parentName;
  final String parentPhone;

  const SwimmerProfileModel({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.groupName,
    required this.lane,
    required this.age,
    required this.level,
    required this.specialty,
    required this.academy,
    required this.parentName,
    required this.parentPhone,
  });
}