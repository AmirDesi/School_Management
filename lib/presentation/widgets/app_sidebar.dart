import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/user_model.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import 'role_badge.dart';

class NavMenuItem {
  final int index;
  final String title;
  final IconData icon;
  final IconData activeIcon;
  final List<UserRoleType> allowedRoles;

  const NavMenuItem({
    required this.index,
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.allowedRoles,
  });
}

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onDestinationSelected;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  static const List<NavMenuItem> allMenuItems = [
    NavMenuItem(
      index: 0,
      title: 'داشبورد هوشمند',
      icon: Iconsax.home_2,
      activeIcon: Iconsax.home_2_copy,
      allowedRoles: UserRoleType.values,
    ),
    NavMenuItem(
      index: 1,
      title: 'مدیریت دانش‌آموزان',
      icon: Iconsax.people,
      activeIcon: Iconsax.people_copy,
      allowedRoles: [
        UserRoleType.principal,
        UserRoleType.eduVice,
        UserRoleType.execVice,
        UserRoleType.teacher,
      ],
    ),
    NavMenuItem(
      index: 2,
      title: 'حضور و غیاب هوشمند',
      icon: Iconsax.tick_square,
      activeIcon: Iconsax.tick_square_copy,
      allowedRoles: [
        UserRoleType.principal,
        UserRoleType.eduVice,
        UserRoleType.discipline,
        UserRoleType.teacher,
        UserRoleType.parent,
        UserRoleType.student,
      ],
    ),
    NavMenuItem(
      index: 3,
      title: 'آموزش، نمرات و تکالیف',
      icon: Iconsax.book_1,
      activeIcon: Iconsax.book_1_copy,
      allowedRoles: [
        UserRoleType.principal,
        UserRoleType.eduVice,
        UserRoleType.teacher,
        UserRoleType.student,
        UserRoleType.parent,
      ],
    ),
    NavMenuItem(
      index: 4,
      title: 'برنامه هفتگی و تقویم',
      icon: Iconsax.calendar_1,
      activeIcon: Iconsax.calendar_1_copy,
      allowedRoles: UserRoleType.values,
    ),
    NavMenuItem(
      index: 5,
      title: 'انضباط و رفتار',
      icon: Iconsax.shield_tick,
      activeIcon: Iconsax.shield_tick_copy,
      allowedRoles: [
        UserRoleType.principal,
        UserRoleType.discipline,
        UserRoleType.counselor,
        UserRoleType.execVice,
        UserRoleType.student,
        UserRoleType.parent,
      ],
    ),
    NavMenuItem(
      index: 6,
      title: 'ارتباطات و درخواست‌ها',
      icon: Iconsax.messages_2,
      activeIcon: Iconsax.messages_2_copy,
      allowedRoles: UserRoleType.values,
    ),
    NavMenuItem(
      index: 7,
      title: 'گزارش‌های مدیریتی',
      icon: Iconsax.chart_2,
      activeIcon: Iconsax.chart_2_copy,
      allowedRoles: [
        UserRoleType.principal,
        UserRoleType.eduVice,
        UserRoleType.execVice,
      ],
    ),
    NavMenuItem(
      index: 8,
      title: 'تنظیمات سامانه',
      icon: Iconsax.setting_2,
      activeIcon: Iconsax.setting_2_copy,
      allowedRoles: UserRoleType.values,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final theme = context.watch<ThemeProvider>();
    final user = auth.currentUser;
    final activeRole = user?.activeRole ?? UserRoleType.student;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    final visibleMenuItems = allMenuItems
        .where((item) => item.allowedRoles.contains(activeRole))
        .toList();

    return Container(
      width: 272,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border(
          left: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryColor, primaryColor.withOpacity(0.75)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Iconsax.teacher, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'سامانه مدین',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppConstants.schoolName,
                        style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(),

          // Assigned Role Badge (Switchable only if user holds >1 assigned role from backend)
          Padding(
            padding: const EdgeInsets.all(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBg : const Color(0xFFF4F6FA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
              child: Row(
                children: [
                  Expanded(child: RoleBadge(role: activeRole, isCompact: true)),
                  if (user != null && user.availableRoles.length > 1)
                    PopupMenuButton<UserRoleType>(
                      icon: const Icon(Iconsax.arrow_swap_horizontal, size: 18),
                      tooltip: 'تغییر نقش سازمانی',
                      onSelected: auth.switchAssignedRole,
                      itemBuilder: (_) => user.availableRoles
                          .map((r) => PopupMenuItem(value: r, child: Text(r.title)))
                          .toList(),
                    ),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: visibleMenuItems.length,
              itemBuilder: (context, idx) {
                final item = visibleMenuItems[idx];
                final isSelected = selectedIndex == item.index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: InkWell(
                    onTap: () => onDestinationSelected(item.index),
                    borderRadius: BorderRadius.circular(14),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor.withOpacity(0.12) : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected ? item.activeIcon : item.icon,
                            size: 20,
                            color: isSelected
                                ? primaryColor
                                : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.title,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                color: isSelected
                                    ? primaryColor
                                    : (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary),
                              ),
                            ),
                          ),
                          if (isSelected)
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(color: primaryColor, shape: BoxShape.circle),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: primaryColor.withOpacity(0.14),
                  child: Text(
                    user?.fullName.isNotEmpty == true ? user!.fullName.substring(0, 1) : 'ک',
                    style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.fullName ?? '',
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        activeRole.title,
                        style: const TextStyle(fontSize: 10.5, color: AppColors.lightTextSecondary),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(theme.isDarkMode ? Iconsax.sun_1 : Iconsax.moon, size: 19),
                  onPressed: theme.toggleTheme,
                  tooltip: 'تغییر پوسته',
                ),
                IconButton(
                  icon: const Icon(Iconsax.logout, size: 19, color: AppColors.danger),
                  onPressed: auth.logout,
                  tooltip: 'خروج از حساب',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
