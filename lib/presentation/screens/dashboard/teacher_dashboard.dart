import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/dashboard_models.dart';
import '../../widgets/dashboard/quick_action_button.dart';
import '../../widgets/dashboard/schedule_timeline_widget.dart';
import '../../widgets/dashboard/section_header.dart';
import '../../widgets/dashboard/stat_card_widget.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'کلاس‌های امروز من',
        value: '۳ زنگ',
        subtitle: 'فیزیک یازدهم و دوازدهم',
        icon: Icons.access_time_rounded,
        color: AppColors.primary,
        badgeText: '۱ زنگ برگزار شده',
        isPositive: true,
      ),
      const StatCardModel(
        title: 'تکالیف در انتظار تصحیح',
        value: '۱۸ پاسخ',
        subtitle: 'تکلیف فصل ۲ الکترواستاتیک',
        icon: Icons.assignment_turned_in_rounded,
        color: AppColors.accent,
        badgeText: 'نیازمند بررسی',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'حضور و غیاب ثبت‌نشده',
        value: '۱ جلسه',
        subtitle: 'کلاس ۲۰۱ (زنگ دوم)',
        icon: Icons.warning_amber_rounded,
        color: AppColors.danger,
        badgeText: 'اقدام فوری',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'نمرات پیش‌نویس آماده ارسال',
        value: '۲ کلاس',
        subtitle: 'کویز فیزیک یازدهم تجربی',
        icon: Icons.edit_note_rounded,
        color: AppColors.success,
      ),
    ];

    final scheduleList = [
      const ScheduleItemModel(
        time: '۰۸:۰۰ - ۰۹:۳۰',
        subject: 'فیزیک ۲ (یازدهم تجربی ۱)',
        detail: 'مبحث: قانون کولن و میدان الکتریکی',
        room: 'کلاس ۲۰۱',
        isNow: false,
      ),
      const ScheduleItemModel(
        time: '۱۰:۰۰ - ۱۱:۳۰',
        subject: 'فیزیک ۳ (دوازدهم ریاضی)',
        detail: 'مبحث: حرکت بر خط راست و شتاب ثابت',
        room: 'کلاس ۳۰۲',
        isNow: true,
      ),
      const ScheduleItemModel(
        time: '۱۲:۰۰ - ۱۳:۳۰',
        subject: 'آزمایشگاه فیزیک پایه یازدهم',
        detail: 'آزمایش اندازه‌گیری مقاومت الکتریکی',
        room: 'آزمایشگاه مرکزی',
        isNow: false,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Action Buttons
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'ثبت حضور و غیاب جلسه جاری',
              icon: Icons.fact_check_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'صفحه ثبت حضور و غیاب جلسه جاری باز شد'),
            ),
            QuickActionButton(
              label: 'تعریف تکلیف جدید برای کلاس',
              icon: Icons.add_task_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'فرم ایجاد تکلیف جدید باز شد'),
            ),
            QuickActionButton(
              label: 'ورود به دفتر نمرات مستمر',
              icon: Icons.grading_rounded,
              color: AppColors.success,
              onTap: () => _notify(context, 'دفتر نمرات کلاسی باز شد'),
            ),
            QuickActionButton(
              label: 'ارسال پیام آموزشی به اولیا',
              icon: Icons.chat_bubble_outline_rounded,
              color: const Color(0xFF0284C7),
              onTap: () => _notify(context, 'فرم ارسال پیام رسمی به والدین باز شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Stats Cards
        LayoutBuilder(
          builder: (context, constraints) {
            int count = constraints.maxWidth > 900 ? 4 : (constraints.maxWidth > 600 ? 2 : 1);
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stats.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: count,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 175,
              ),
              itemBuilder: (_, idx) => StatCardWidget(stat: stats[idx]),
            );
          },
        ),
        const SizedBox(height: 28),

        // Two Column: Schedule Timeline & Assignment Reviews
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 850) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: ScheduleTimelineWidget(scheduleList: scheduleList, title: 'کلاس‌های امروز استاد تقوی')),
                  const SizedBox(width: 20),
                  Expanded(flex: 4, child: _buildPendingSubmissions(context, isDark)),
                ],
              );
            } else {
              return Column(
                children: [
                  ScheduleTimelineWidget(scheduleList: scheduleList, title: 'کلاس‌های امروز استاد تقوی'),
                  const SizedBox(height: 20),
                  _buildPendingSubmissions(context, isDark),
                ],
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildPendingSubmissions(BuildContext context, bool isDark) {
    final submissions = [
      {
        'title': 'پاسخ تکلیف شماره ۳ فیزیک',
        'student': 'امیرعلی رضایی',
        'class': 'کلاس ۲۰۱ (یازدهم تجربی)',
        'time': '۱ ساعت پیش',
      },
      {
        'title': 'پاسخ مسئله مقاومت مدار',
        'student': 'محمدامین کاوه',
        'class': 'کلاس ۲۰۱ (یازدهم تجربی)',
        'time': '۳ ساعت پیش',
      },
      {
        'title': 'گزارش کار آزمایشگاه خازن‌ها',
        'student': 'علی‌اکبر اکبری',
        'class': 'کلاس ۳۰۲ (دوازدهم ریاضی)',
        'time': 'دیروز',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'تکالیف ارسالی دانش‌آموزان',
            icon: Icons.inbox_rounded,
            actionTitle: 'مشاهده همه (۱۸)',
            onActionTap: () => _notify(context, 'کارتابل تکالیف باز شد'),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: submissions.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, idx) {
              final sub = submissions[idx];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.accent.withOpacity(0.15),
                      child: Text(
                        sub['student']!.substring(0, 1),
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sub['student']!,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${sub['title']} • ${sub['class']}',
                            style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        textStyle: const TextStyle(fontSize: 11),
                      ),
                      onPressed: () => _notify(context, 'فرم ثبت نمره برای ${sub['student']} باز شد'),
                      child: const Text('تصحیح'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _notify(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }
}
