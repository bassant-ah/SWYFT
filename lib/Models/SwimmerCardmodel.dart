class SwimmerCardModel {/////cadr in Group Detales
  final int id;
  final String name;
  final bool isPresent;
  final String status;     // On Deck
  final int level;         // 5
  final String specialty;  // Sprint Sp
  final String event;      // 50m Freestyle
  final double bestTime;
  final String? imageUrl; // ممكن تبقى null لو مفيش صورة   // 26.4

  const SwimmerCardModel({
    required this.id,
    required this.name,
    required this.isPresent,
    required this.status,
    required this.level,
    required this.specialty,
    required this.event,
    required this.bestTime, this.imageUrl,
  });
}