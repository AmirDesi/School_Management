import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/dashboard_models.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/dashboard/quick_action_button.dart';
import '../../widgets/dashboard/section_header.dart';
import '../../widgets/dashboard/stat_card_widget.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;
    final activeChild = user?.activeChild ?? 'امیرعلی رضایی (یازدهم تجربی)';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'وضعیت حضور امروز',
        value: 'حاضر در مدرسه',
        subtitle: 'ثبت ورود: ساعت ۰۷:۴۲',
        icon: Icons.check_circle_rounded,
        color: AppColors.success,
        badgeText: 'به‌موقع',
        isPositive: true,
      ),
      const StatCardModel(
        title: 'غیبت‌های ماه جاری',
        value: '۱ روز',
        subtitle: 'موجه شده با تأیید معاونت',
        icon: Icons.fact_check_rounded,
        color: Color(0xFF0284C7),
      ),
      const StatCardModel(
        title: 'آخرین معدل ثبت‌شده',
        value: '۱۹.۴۵',
        subtitle: 'آزمون‌های دوره اول آبان',
        icon: Icons.auto_graph_rounded,
        color: AppColors.accent,
        badgeText: 'پیشرفت +۰.۴',
        isPositive: true,
      ),
      const StatCardModel(
        title: 'پیام‌های جدید کادر مدرسه',
        value: '۲ پیام',
        subtitle: 'از مشاور و دبیر ریاضی',
        icon: Icons.mark_chat_unread_rounded,
        color: const Color(0xFF9333EA),
        badgeText: 'خوانده‌نشده',
        isPositive: false,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Active Child Banner Card with Switcher
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: AppColors.accent.withOpacity(0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.08),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.accent.withOpacity(0.2),
                child: const Icon(Icons.school_rounded, color: AppColors.accent, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'پرونده در حال مشاهده:',
                      style: TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      activeChild,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      'دبیرستان هوشمند البرز • سال تحصیلی ۱۴۰۴ - ۱۴۰۵',
                      style: TextStyle(fontSize: 11, color: AppColors.lightTextMuted),
                    ),
                  ],
                ),
              ),
              if (user?.childrenNames != null && user!.childrenNames!.length > 1)
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: activeChild,
                    icon: const Icon(Icons.swap_horiz_rounded, color: AppColors.accent),
                    items: user.childrenNames!.map((name) {
                      return DropdownMenuItem(
                        value: name,
                        child: Text(
                          name,
                          style: const TextStyle(fontFamily: 'Vazirmatn', fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) auth.switchChild(val);
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Quick Actions for Parents
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'ثبت درخواست توجیه غیبت (پزشکی)',
              icon: Icons.note_add_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'فرم بارگذاری گواهی پزشکی باز شد'),
            ),
            QuickActionButton(
              label: 'درخواست ملاقات با مشاور یا دبیر',
              icon: Icons.calendar_today_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'فرم زمان‌بندی ملاقات حضوری باز شد'),
            ),
            QuickActionButton(
              label: 'مشاهده کامل کارنامه و ریز نمرات',
              icon: Icons.menu_book_rounded,
              color: AppColors.success,
              onTap: () => _notify(context, 'کارنامه رسمی ترم فرزند باز شد'),
            ),
            QuickActionButton(
              label: 'پرداخت آنلاین شهریه و هزینه‌ها',
              icon: Icons.credit_card_rounded,
              color: const Color(0xFF0284C7),
              onTap: () => _notify(context, 'درگاه خدمات مالی و شهریه باز شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Stats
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

        // Recent Teacher Feedback & Attendance History
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 850) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: _buildTeacherFeedback(context, isDark)),
                  const SizedBox(width: 20),
                  Expanded(flex: 4, child: _buildAttendanceSummary(context, isDark)),
                ],
              );
            } else {
              return Column(
                children: [
                  _buildTeacherFeedback(context, isDark),
                  const SizedBox(height: 20),
                  _buildAttendanceSummary(context, isDark),
                ],
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildTeacherFeedback(BuildContext context, bool isDark) {
    final feedbacks = [
      {
        'teacher': 'استاد علیرضا تقوی (دبیر فیزیک)',
        'text': 'امیرعلی در حل تمرین‌های قانون کولن تسلط فوق‌العاده‌ای نشان داد و به عنوان سرگروه آزمایشگاه انتخاب شد.',
        'date': '۴ آبان ۱۴۰۵',
        'type': 'تشویق کلاسی',
        'color': AppColors.success,
      },
      {
        'teacher': 'دکتر حسنی (دبیر زیست‌شناسی)',
        'text': 'لطفاً به تحویل به موقع گزارش کار میکروسکوپ توجه بیشتری شود.',
        'date': '۲ آبان ۱۴۰۵',
        'type': 'یادآوری آموزشی',
        'color': AppColors.warning,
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
          const SectionHeader(
            title: 'یادداشت‌ها و بازخورد دبیران برای اولیا',
            icon: Icons.chat_bubble_outline_rounded,
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: feedbacks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final f = feedbacks[idx];
              final color = f['color'] as Color;

              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          f['teacher'] as String,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            f['type'] as String,
                            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: color),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      f['text'] as String,
                      style: const TextStyle(fontSize: 12, height: 1.5, color: AppColors.lightTextSecondary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      f['date'] as String,
                      style: const TextStyle(fontSize: 10, color: AppColors.lightTextMuted),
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

  Widget _buildAttendanceSummary(BuildContext context, bool isDark) {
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
          const SectionHeader(
            title: 'تقویم حضور و تردد در هفته اخیر',
            icon: Icons.calendar_month_rounded,
          ),
          const SizedBox(height: 16),
          _buildDayRow('شنبه ۷ آبان', 'حاضر (ورود ۰۷:۴۲)', AppColors.success),
          _buildDayRow('چهارشنبه ۴ آبان', 'حاضر (ورود ۰۷:۳۵)', AppColors.success),
          _buildDayRow('سه‌شنبه ۳ آبان', 'غیبت موجه (گواهی پزشکی تأیید شد)', Color(0xFF0284C7)),
          _buildDayRow('دوشنبه ۲ آبان', 'حاضر با تأخیر (ورود ۰۸:۱۰)', AppColors.warning),
          _buildDayRow('یکشنبه ۱ آبان', 'حاضر (ورود ۰۷:۴۰)', AppColors.success),
        ],
      ),
    );
  }

  Widget _buildDayRow(String day, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              status,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color),
            ),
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
