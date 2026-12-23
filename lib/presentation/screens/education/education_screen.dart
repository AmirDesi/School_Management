import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import 'assignments_exams_tab_view.dart';
import 'grades_tab_view.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isStudentOrParent =
        role == UserRoleType.student || role == UserRoleType.parent;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Navigation Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 14,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isStudentOrParent
                        ? 'امور آموزشی، کارنامه، تکالیف و امتحانات'
                        : 'مدیریت آموزش، ثبت و انتشار نمرات، تکالیف و امتحانات',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isStudentOrParent
                        ? 'مشاهده نمرات منتشرشده رسمی، ارسال تکالیف، کتابخانه منابع و برنامه امتحانات'
                        : 'ثبت پیش‌نویس نمرات با فرمول وزنی قابل‌تنظیم، انتشار رسمی و بررسی تکالیف',
                    style: const TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildTabChip(
                    isStudentOrParent ? 'کارنامه و نمرات' : 'دفتر نمرات و انتشار',
                    0,
                    Icons.grade_rounded,
                  ),
                  _buildTabChip('تکالیف و منابع درسی', 1, Icons.assignment_rounded),
                  _buildTabChip('برنامه امتحانات', 2, Icons.quiz_rounded),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          child: KeyedSubtree(
            key: ValueKey(_selectedTab),
            child: _selectedTab == 0
                ? const GradesTabView()
                : (_selectedTab == 1
                    ? const AssignmentsTabView()
                    : const ExamsTabView()),
          ),
        ),
      ],
    );
  }

  Widget _buildTabChip(String label, int index, IconData icon) {
    final selected = _selectedTab == index;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _selectedTab = index),
      avatar: Icon(
        icon,
        size: 16,
        color: selected ? Colors.white : AppColors.primary,
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: selected ? Colors.white : null,
        ),
      ),
      selectedColor: AppColors.primary,
    );
  }
}
