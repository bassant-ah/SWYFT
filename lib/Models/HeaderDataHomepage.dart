import 'dart:ui';

class Dataofheaderofhomepage {/////الهيدر فوق اول الصفحه

  final String name;
  final DateTime date;
  final String profileImage;
  final bool hasNotification;
  final VoidCallback? onBellTap;
  Dataofheaderofhomepage({
    required this.name,
    required this.date,
    required this.profileImage,
    required this.hasNotification,
    this.onBellTap,
  });
}
