import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/containarGroupDetailsmodel.dart';
import 'package:swimmer_app/customs/infoRowinGroupCountainer.dart';
import 'package:swimmer_app/views/GroupDetals.dart';

class Groupcardview extends StatelessWidget {
  const Groupcardview({super.key, required this.dataGroup});
  final GroupModel dataGroup; //////مودل//////
  @override
  Widget build(BuildContext context) {
    final dotColor =
        dataGroup.statusColor ??
        (dataGroup.isActive ? AppColors.activecolor : const Color(0xFFA0A4AB));
    final labelColor =
        dataGroup.statusTextColor ??
        (dataGroup.isActive ? AppColors.activecolor : const Color(0xFF8A8F98));
    final pillBg =
        dataGroup.levelBg ??
        (dataGroup.isActive ? AppColors.navy : const Color(0xFFB8EEF7));
    final pillText =
        dataGroup.levelTextColor ??
        (dataGroup.isActive ? const Color(0xFF6FE3F5) : AppColors.activecolor);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => Groupdetals(group: dataGroup)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor: dotColor,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    dataGroup.statusLabel ??
                                        (dataGroup.isActive
                                            ? 'ACTIVE BLOCK'
                                            : 'REST PERIOD'),
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: labelColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 130),
                              child: Text(
                                dataGroup.title,
                                style: TextStyle(
                                  color: AppColors.navy,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  height: 1.25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 110),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: pillBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            dataGroup.level,
                            style: TextStyle(
                              color: pillText,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  infoRow(
                    icon: Icons.access_time,
                    first: dataGroup.days,
                    second: dataGroup.time,
                    boldFirst: true,
                    boldSecond: false,
                  ),
                  const SizedBox(height: 12),
                  infoRow(
                    icon: Icons.pool,
                    first: dataGroup.pool,
                    second: dataGroup.lanes,
                    boldSecond: true,
                    boldFirst: false,
                  ),
                  const SizedBox(height: 12),
                  infoRow(
                    icon: Icons.groups,
                    first: '${dataGroup.swimmersCount} Swimmers',
                    second: dataGroup.coaches,
                    boldSecond: false,
                    boldFirst: false,
                  ),
                ],
              ),
            ),

            // الفوتر: جزء من نفس الكارت، ملتصق بالحواف
            Container(
              width: double.infinity,
              color: const Color(0xFFF1F8FD),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: dataGroup.footerNote != null
                        ? Row(
                            children: [
                              Icon(
                                dataGroup.footerIcon ?? Icons.timer_outlined,
                                color:
                                    dataGroup.footerIconColor ??
                                    AppColors.activecolor,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  dataGroup.footerNote!,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFF42474E),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              SizedBox(
                                width: 46,
                                height: 28,
                                child: Stack(
                                  children: const [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor: Color(0xFF6FE3F5),
                                      child: Text(
                                        'A',
                                        style: TextStyle(
                                          color: Color(0xFF053B5C),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 18,
                                      child: CircleAvatar(
                                        radius: 14,
                                        backgroundColor: Color(0xFFD6E9FB),
                                        child: Text(
                                          'S',
                                          style: TextStyle(
                                            color: Color(0xFF053B5C),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  '${dataGroup.attendance}% Attendance',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.activecolor,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View Swimmer List',
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          color: AppColors.navy,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
