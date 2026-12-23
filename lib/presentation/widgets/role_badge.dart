import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/user_model.dart';

class RoleBadge extends StatelessWidget {
  final UserRoleType role;
  final bool isCompact;

  const RoleBadge({
    super.key,
    required this.role,
    this.isCompact = false,
  });

  IconData _getRoleIcon(UserRoleType role) {
    switch (role) {
      case UserRoleType.principal:
        return Iconsax.crown_1;
      case UserRoleType.eduVice:
        return Iconsax.book_1;
      case UserRoleType.execVice:
        return Iconsax.briefcase;
      case UserRoleType.discipline:
        return Iconsax.shield_tick;
      case UserRoleType.teacher:
        return Iconsax.teacher;
      case UserRoleType.counselor:
        return Iconsax.heart_tick;
      case UserRoleType.student:
        return Iconsax.user_octagon;
      case UserRoleType.parent:
        return Iconsax.people;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppColors.getRoleColor(role.code);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 10 : 12,
        vertical: isCompact ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.11),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.28), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getRoleIcon(role), size: isCompact ? 14 : 16, color: color),
          const SizedBox(width: 6),
          Text(
            role.title,
            style: TextStyle(
              fontSize: isCompact ? 11 : 12.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
