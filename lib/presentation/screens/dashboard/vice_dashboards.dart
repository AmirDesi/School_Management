import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/dashboard_models.dart';
import '../../widgets/dashboard/quick_action_button.dart';
import '../../widgets/dashboard/section_header.dart';
import '../../widgets/dashboard/stat_card_widget.dart';

/// ----------------------------------------------------
/// 1. داشبورد معاون آموزشی (Edu Vice Dashboard)
/// ----------------------------------------------------
class EduViceDashboard extends StatelessWidget {
  const EduViceDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'کلاس‌های ثبت‌شده امروز',
        value: '۱۶ از ۱۸ کلاس',
        subtitle: '۲ کلاس در حال ثبت',
        icon: Icons.checklist_rtl_rounded,
        color: AppColors.primary,
        badgeText: '۸۸٪ تکمیل',
        isPositive: true,
      ),
      const StatCardModel(
        title: 'نمرات پیش‌نویس در انتظار',
        value: '۳ درس',
        subtitle: 'فیزیک، شیمی و زبان انگلیسی',
        icon: Icons.edit_note_rounded,
        color: AppColors.accent,
        badgeText: 'نیازمند تأیید',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'امتحانات پیش‌رو این هفته',
        value: '۴ آزمون',
        subtitle: 'آزمون‌های هماهنگ پایه دهم و یازدهم',
        icon: Icons.event_note_rounded,
        color: Color(0xFF0284C7),
      ),
      const StatCardModel(
        title: 'اعتراضات نمره ثبت‌شده',
        value: '۱ مورد',
        subtitle: 'ریاضی یازدهم تجربی',
        icon: Icons.assignment_late_rounded,
        color: AppColors.warning,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'بررسی و تأیید انتشار نمرات',
              icon: Icons.verified_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'کارتابل انتشار نمرات باز شد'),
            ),
            QuickActionButton(
              label: 'تنظیم جدول برنامه هفتگی',
              icon: Icons.calendar_month_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'محیط مدیریت برنامه هفتگی باز شد'),
            ),
            QuickActionButton(
              label: 'ارسال هشدار ثبت غیبت به دبیران',
              icon: Icons.notification_important_rounded,
              color: AppColors.danger,
              onTap: () => _notify(context, 'پیامک یادآوری به دبیران ارسال شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildStatGrid(stats),
        const SizedBox(height: 28),
        _buildViceActionCard(
          context: context,
          isDark: isDark,
          title: 'وضعیت ثبت حضور و غیاب کلاس‌های شیفت صبح',
          icon: Icons.fact_check_rounded,
          items: [
            {'title': 'کلاس ۲۰۱ (یازدهم تجربی ۱) - فیزیک ۲', 'status': 'ثبت شده توسط استاد تقوی', 'color': AppColors.success},
            {'title': 'کلاس ۳۰۲ (دوازدهم ریاضی) - حسابان', 'status': 'ثبت شده توسط استاد حسینی', 'color': AppColors.success},
            {'title': 'کلاس ۱۰۱ (دهم تجربی) - زیست‌شناسی ۱', 'status': 'در انتظار ثبت دبیر', 'color': AppColors.danger},
            {'title': 'کلاس ۲۰۳ (یازدهم انسانی) - تاریخ ۲', 'status': 'ثبت شده با ۲ غایب', 'color': AppColors.warning},
          ],
        ),
      ],
    );
  }
}

/// ----------------------------------------------------
/// 2. داشبورد مسئول انضباطی (Discipline Dashboard)
/// ----------------------------------------------------
class DisciplineDashboard extends StatelessWidget {
  const DisciplineDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'رویدادهای نیازمند اقدام',
        value: '۲ پرونده',
        subtitle: 'در انتظار جلسه با اولیا',
        icon: Icons.gavel_rounded,
        color: AppColors.danger,
        badgeText: 'محرمانه',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'درخواست‌های توجیه غیبت',
        value: '۴ درخواست',
        subtitle: 'ضمیمه گواهی پزشک',
        icon: Icons.fact_check_rounded,
        color: AppColors.accent,
        badgeText: 'نیازمند بررسی',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'تأخیرهای ثبت‌شده امروز',
        value: '۵ دانش‌آموز',
        subtitle: 'ثبت در سامانه با درج علت',
        icon: Icons.timer_rounded,
        color: Color(0xFF0284C7),
      ),
      const StatCardModel(
        title: 'جلسات شورای انضباطی',
        value: '۱ جلسه',
        subtitle: 'فردا ساعت ۱۳:۰۰',
        icon: Icons.groups_rounded,
        color: Color(0xFF9333EA),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'ثبت رویداد انضباطی جدید',
              icon: Icons.add_moderator_rounded,
              color: AppColors.danger,
              onTap: () => _notify(context, 'فرم ثبت رویداد انضباطی محرمانه باز شد'),
            ),
            QuickActionButton(
              label: 'بررسی مدارک و گواهی‌های غیبت',
              icon: Icons.rule_folder_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'کارتابل درخواست‌های توجیه غیبت باز شد'),
            ),
            QuickActionButton(
              label: 'تنظیم صورت‌جلسه شورا',
              icon: Icons.description_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'فرم صورت‌جلسه شورا باز شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildStatGrid(stats),
        const SizedBox(height: 28),
        _buildViceActionCard(
          context: context,
          isDark: isDark,
          title: 'پرونده‌های انضباطی در حال پیگیری (سطح محرمانگی بالا)',
          icon: Icons.security_rounded,
          items: [
            {'title': 'پرونده شماره ۱۴۰۵/۱۲ - تأخیرهای مکرر', 'status': 'لایحه توضیح دانش‌آموز ثبت شد • در انتظار جلسه والد', 'color': AppColors.warning},
            {'title': 'پرونده شماره ۱۴۰۵/۱۴ - عدم رعایت قوانین کارگاه', 'status': 'ارجاع به مشاور جهت گفت‌وگوی تربیتی', 'color': Color(0xFF9333EA)},
            {'title': 'توجیه غیبت امیرعلی رضایی (گواهی پزشکی)', 'status': 'تأیید شد و از کسر نمره انضباط جلوگیری گردید', 'color': AppColors.success},
          ],
        ),
      ],
    );
  }
}

/// ----------------------------------------------------
/// 3. داشبورد مشاور / پرورشی (Counselor Dashboard)
/// ----------------------------------------------------
class CounselorDashboard extends StatelessWidget {
  const CounselorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'نوبت‌های مشاوره امروز',
        value: '۳ جلسه',
        subtitle: '۲ دانش‌آموز + ۱ جلسه اولیا',
        icon: Icons.psychology_rounded,
        color: const Color(0xFF9333EA),
        badgeText: 'برنامه‌ریزی شده',
        isPositive: true,
      ),
      const StatCardModel(
        title: 'پرونده‌های هدایت تحصیلی',
        value: '۱۲۰ پرونده',
        subtitle: 'پایه نهم و دهم',
        icon: Icons.auto_stories_rounded,
        color: AppColors.primary,
      ),
      const StatCardModel(
        title: 'ارجاعات از سوی معلمان',
        value: '۲ مورد',
        subtitle: 'افت تحصیلی ناگهانی',
        icon: Icons.assignment_late_rounded,
        color: AppColors.accent,
        badgeText: 'نیازمند پیگیری',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'کارگاه‌های برگزار شده',
        value: '۴ کارگاه',
        subtitle: 'مدیریت استرس و روش مطالعه',
        icon: Icons.co_present_rounded,
        color: AppColors.success,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'ثبت پرونده مشاوره فردی',
              icon: Icons.person_add_alt_1_rounded,
              color: const Color(0xFF9333EA),
              onTap: () => _notify(context, 'فرم محرمانه مشاوره فردی باز شد'),
            ),
            QuickActionButton(
              label: 'هماهنگی جلسه با خانواده',
              icon: Icons.family_restroom_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'سامانه وقت‌دهی اولیا باز شد'),
            ),
            QuickActionButton(
              label: 'ثبت کارنامه هدایت تحصیلی',
              icon: Icons.school_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'آزمون رغبت و استعداد باز شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildStatGrid(stats),
        const SizedBox(height: 28),
        _buildViceActionCard(
          context: context,
          isDark: isDark,
          title: 'برنامه جلسات مشاوره امروز',
          icon: Icons.event_available_rounded,
          items: [
            {'title': 'ساعت ۱۰:۳۰ - مشاوره تحصیلی و برنامه‌ریزی کنکور', 'status': 'با دانش‌آموز پایه دوازدهم ریاضی', 'color': Color(0xFF9333EA)},
            {'title': 'ساعت ۱۲:۰۰ - جلسه پیگیری وضعیت افت نمرات', 'status': 'با حضور ولی محترم دانش‌آموز', 'color': AppColors.warning},
            {'title': 'ساعت ۱۳:۳۰ - آزمون سنجش رغبت شغلی', 'status': 'کلاس ۱۰۱ پایه دهم', 'color': AppColors.primaryLight},
          ],
        ),
      ],
    );
  }
}

/// ----------------------------------------------------
/// 4. داشبورد معاون اجرایی (Exec Vice Dashboard)
/// ----------------------------------------------------
class ExecViceDashboard extends StatelessWidget {
  const ExecViceDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final stats = [
      const StatCardModel(
        title: 'درخواست‌های باز صدور گواهی',
        value: '۵ درخواست',
        subtitle: 'اشتغال به تحصیل و معرفی‌نامه',
        icon: Icons.description_rounded,
        color: AppColors.primary,
        badgeText: 'نیازمند صدور',
        isPositive: false,
      ),
      const StatCardModel(
        title: 'پرونده‌های فعال ثبت‌نام',
        value: '۴۵۰ پرونده',
        subtitle: 'تکمیل مدارک و شناسنامه‌ای',
        icon: Icons.folder_shared_rounded,
        color: AppColors.success,
      ),
      const StatCardModel(
        title: 'کلاس‌های ساماندهی‌شده',
        value: '۱۸ کلاس',
        subtitle: 'ظرفیت ۲۵ الی ۲۸ نفر',
        icon: Icons.meeting_room_rounded,
        color: Color(0xFF0284C7),
      ),
      const StatCardModel(
        title: 'اصلاح اطلاعات پرونده',
        value: '۲ مورد',
        subtitle: 'تغییر آدرس یا شماره تماس',
        icon: Icons.manage_accounts_rounded,
        color: AppColors.accent,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            QuickActionButton(
              label: 'صدور آنی گواهی اشتغال به تحصیل',
              icon: Icons.print_rounded,
              color: AppColors.primary,
              onTap: () => _notify(context, 'ماژول صدور گواهی رسمی باز شد'),
            ),
            QuickActionButton(
              label: 'ثبت‌نام دانش‌آموز جدید',
              icon: Icons.person_add_rounded,
              color: AppColors.success,
              onTap: () => _notify(context, 'فرم تشکیل پرونده جدید باز شد'),
            ),
            QuickActionButton(
              label: 'مدیریت کلاس‌بندی و انتقال',
              icon: Icons.move_up_rounded,
              color: AppColors.accent,
              onTap: () => _notify(context, 'میز انتقال دانش‌آموز باز شد'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildStatGrid(stats),
        const SizedBox(height: 28),
        _buildViceActionCard(
          context: context,
          isDark: isDark,
          title: 'درخواست‌های اداری در صف بررسی و صدور',
          icon: Icons.inbox_rounded,
          items: [
            {'title': 'گواهی اشتغال به تحصیل جهت سازمان نظام وظیفه', 'status': 'متقاضی: امیرعلی رضایی • مدارک کامل است', 'color': AppColors.primaryLight},
            {'title': 'گواهی اشتغال به تحصیل جهت بیمه خدمات درمانی', 'status': 'متقاضی: سارا کاوه • آماده پرینت و مهر', 'color': AppColors.success},
            {'title': 'درخواست اصلاح آدرس منزل و شماره تماس پدر', 'status': 'نیازمند بارگذاری مدرک احراز محل سکونت', 'color': AppColors.warning},
          ],
        ),
      ],
    );
  }
}

/// Common Helpers
Widget _buildStatGrid(List<StatCardModel> stats) {
  return LayoutBuilder(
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
  );
}

Widget _buildViceActionCard({
  required BuildContext context,
  required bool isDark,
  required String title,
  required IconData icon,
  required List<Map<String, dynamic>> items,
}) {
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
        SectionHeader(title: title, icon: icon),
        const SizedBox(height: 16),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, idx) {
            final it = items[idx];
            final color = it['color'] as Color;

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
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          it['title'] as String,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          it['status'] as String,
                          style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                        ),
                      ],
                    ),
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
