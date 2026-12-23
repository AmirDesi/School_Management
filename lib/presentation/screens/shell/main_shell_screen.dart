import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/shamsi_helper.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_sidebar.dart';
import '../../widgets/role_badge.dart';
import '../attendance/attendance_screen.dart';
import '../communications/communications_screen.dart';
import '../dashboard/dashboard_view_router.dart';
import '../discipline/discipline_screen.dart';
import '../education/education_screen.dart';
import '../reports/reports_screen.dart';
import '../schedule/schedule_screen.dart';
import '../settings/settings_screen.dart';
import '../students/students_management_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _isDrawerOpen = false;
  late final AnimationController _drawerController;
  late final Animation<Offset> _drawerSlide;
  late final Animation<double> _drawerFade;

  @override
  void initState() {
    super.initState();
    _drawerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _drawerSlide = Tween<Offset>(
      begin: const Offset(1.0, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _drawerController, curve: Curves.easeOutCubic));
    _drawerFade = CurvedAnimation(parent: _drawerController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _drawerController.dispose();
    super.dispose();
  }

  void _toggleDrawer(bool open) {
    setState(() => _isDrawerOpen = open);
    if (open) {
      _drawerController.forward();
    } else {
      _drawerController.reverse();
    }
  }

  void _navigateTo(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
    if (_isDrawerOpen) _toggleDrawer(false);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;
    final activeRole = user?.activeRole ?? UserRoleType.student;
    final isDesktop = Responsive.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            Row(
              children: [
                if (isDesktop)
                  AppSidebar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _navigateTo,
                  ),
                Expanded(
                  child: Column(
                    children: [
                      // Clean Production Top Bar (with soft shadow)
                      Container(
                        height: 66,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightCard,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(isDark ? 0.25 : 0.04),
                              blurRadius: 12,
                              offset: const Offset(0, 3),
                            ),
                          ],
                          border: Border(
                            bottom: BorderSide(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            if (!isDesktop)
                              IconButton(
                                icon: const Icon(Iconsax.menu_1, size: 22),
                                onPressed: () => _toggleDrawer(true),
                                tooltip: 'منوی اصلی',
                              ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  AppConstants.academicYear,
                                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  ShamsiHelper.formatCurrentPersianDate(),
                                  style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                                ),
                              ],
                            ),
                            const Spacer(),
                            if (activeRole == UserRoleType.parent && user?.childrenNames != null) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.accent.withOpacity(0.35)),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: user?.activeChild ?? user!.childrenNames!.first,
                                    icon: const Icon(Iconsax.arrow_down_1, size: 15, color: AppColors.accent),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                    items: user!.childrenNames!
                                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                                        .toList(),
                                    onChanged: (val) {
                                      if (val != null) auth.switchChild(val);
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                            RoleBadge(role: activeRole, isCompact: true),
                            const SizedBox(width: 6),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                IconButton(
                                  icon: const Icon(Iconsax.notification, size: 20),
                                  onPressed: () => _navigateTo(6),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: Container(
                                    width: 7,
                                    height: 7,
                                    decoration: const BoxDecoration(
                                      color: AppColors.danger,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Smooth Animated Page Transition Body
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.03),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: SingleChildScrollView(
                            key: ValueKey('${activeRole.code}_$_selectedIndex'),
                            padding: EdgeInsets.fromLTRB(
                              20,
                              20,
                              20,
                              isDesktop ? 24 : 104, // Clearance for floating pill bottom bar
                            ),
                            child: _buildSelectedScreen(context, user, activeRole),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Floating Pill Bottom Navigation Bar (like uploaded screenshot!)
            if (!isDesktop)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: SafeArea(
                  top: false,
                  child: _FloatingPillNavBar(
                    selectedIndex: _selectedIndex,
                    primaryColor: primaryColor,
                    isDark: isDark,
                    onSelect: _navigateTo,
                  ),
                ),
              ),

            // Animated Overlay Drawer for Mobile/Tablet
            if (!isDesktop && (_isDrawerOpen || _drawerController.isAnimating)) ...[
              FadeTransition(
                opacity: _drawerFade,
                child: GestureDetector(
                  onTap: () => _toggleDrawer(false),
                  child: Container(color: Colors.black.withOpacity(0.45)),
                ),
              ),
              SlideTransition(
                position: _drawerSlide,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SafeArea(
                    child: AppSidebar(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: _navigateTo,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedScreen(
    BuildContext context,
    UserModel? user,
    UserRoleType activeRole,
  ) {
    final allowed = AppSidebar.allMenuItems
        .any((item) => item.index == _selectedIndex && item.allowedRoles.contains(activeRole));
    final effectiveIndex = allowed ? _selectedIndex : 0;

    switch (effectiveIndex) {
      case 0:
        return const DashboardViewRouter();
      case 1:
        return const StudentsManagementScreen();
      case 2:
        return const AttendanceScreen();
      case 3:
        return const EducationScreen();
      case 4:
        return const ScheduleScreen();
      case 5:
        return const DisciplineScreen();
      case 6:
        return const CommunicationsScreen();
      case 7:
        return const ReportsScreen();
      case 8:
        return const SettingsScreen();
      default:
        return const DashboardViewRouter();
    }
  }
}

/// Floating Pill Bottom Navigation Bar with smooth sliding active color indicator
class _FloatingPillNavBar extends StatelessWidget {
  final int selectedIndex;
  final Color primaryColor;
  final bool isDark;
  final Function(int) onSelect;

  const _FloatingPillNavBar({
    required this.selectedIndex,
    required this.primaryColor,
    required this.isDark,
    required this.onSelect,
  });

  static const _items = [
    (index: 0, label: 'داشبورد', icon: Iconsax.home_2),
    (index: 2, label: 'حضور و غیاب', icon: Iconsax.tick_square),
    (index: 3, label: 'آموزش', icon: Iconsax.book_1),
    (index: 6, label: 'ارتباطات', icon: Iconsax.messages_2),
    (index: 8, label: 'تنظیمات', icon: Iconsax.setting_2),
  ];

  @override
  Widget build(BuildContext context) {
    final activeSlot = _items.indexWhere((e) => e.index == selectedIndex);
    final safeSlot = activeSlot == -1 ? 0 : activeSlot;

    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard.withOpacity(0.96) : Colors.white.withOpacity(0.97),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder.withOpacity(0.8),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.42 : 0.10),
            blurRadius: 24,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotWidth = constraints.maxWidth / _items.length;
          // In RTL, slot 0 is on the right side!
          final rightOffset = safeSlot * slotWidth;

          return Stack(
            children: [
              // Sliding Animated Colored Pill Indicator
              AnimatedPositioned(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                right: rightOffset + 4,
                top: 2,
                bottom: 2,
                width: slotWidth - 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(isDark ? 0.24 : 0.13),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: _items.map((item) {
                  final isSelected = item.index == selectedIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => onSelect(item.index),
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TweenAnimationBuilder<Color?>(
                            duration: const Duration(milliseconds: 240),
                            tween: ColorTween(
                              end: isSelected
                                  ? primaryColor
                                  : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                            ),
                            builder: (_, color, __) => Icon(item.icon, size: 22, color: color),
                          ),
                          const SizedBox(height: 2),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 220),
                            style: TextStyle(
                              fontSize: isSelected ? 10 : 9.5,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected
                                  ? primaryColor
                                  : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextMuted),
                            ),
                            child: Text(item.label, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
