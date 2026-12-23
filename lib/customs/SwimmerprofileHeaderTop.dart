import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';

/////////////اسم الجروب والهيدر/////////////

class ProfileTopBar extends StatelessWidget {
  const ProfileTopBar({
    super.key,
    required this.groupName,
    this.onShare,
    this.onMore,
  });
  final String groupName;
  final VoidCallback? onShare;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_back, size: 20, color: AppColors.navy),
                const SizedBox(width: 6),
                Text(groupName, style: style(15, FontWeight.bold)),
              ],
            ),
          ),
        ),
        const Spacer(),
        _CircleBtn(icon: Icons.share_outlined, onTap: onShare),
        const SizedBox(width: 8),
        _CircleBtn(icon: Icons.more_vert, onTap: onMore),
      ],
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: AppColors.navy),
      ),
    );
  }
}