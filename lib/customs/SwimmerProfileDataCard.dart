import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileModel.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key, required this.swimmer});
  final SwimmerProfileModel swimmer;//////////داتا الريئسيه للسباح/////SwimmerProfileModel

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Avatar(imageUrl: swimmer.imageUrl),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(swimmer.name, style: style(24, FontWeight.w800)),
                        _LaneBadge(lane: swimmer.lane),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Age: ${swimmer.age} • Level ${swimmer.level} '
                      '${swimmer.specialty} • ${swimmer.academy}',
                      style: style(13, FontWeight.w500, Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.basic,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.family_restroom,
                    size: 20, color: AppColors.activecolor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Parent: ${swimmer.parentName}  •  ${swimmer.parentPhone}',
                    style: style(13, FontWeight.bold, AppColors.activecolor),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({this.imageUrl});
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 84,
          height: 84,
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.smallcontanir,
          ),
          child: CircleAvatar(
            backgroundColor: AppColors.basic,
            backgroundImage:
                imageUrl != null ? NetworkImage(imageUrl!) : null,
            child: imageUrl == null
                ? const Icon(Icons.person, size: 40, color: AppColors.navy)
                : null,
          ),
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppColors.aqua,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Icon(Icons.pool, size: 14, color: AppColors.navy),
          ),
        ),
      ],
    );
  }
}

class _LaneBadge extends StatelessWidget {
  const _LaneBadge({required this.lane});
  final int lane;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.smallcontanir,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified, size: 14, color: AppColors.activecolor),
          const SizedBox(width: 4),
          Text('Lane $lane',
              style: style(12, FontWeight.bold, AppColors.activecolor)),
        ],
      ),
    );
  }
}