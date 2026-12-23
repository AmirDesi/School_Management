import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../core/theme/app_colors.dart';

/// Upgraded Student Dashboard:
/// - Modern teen aesthetic (Electric Indigo + Cyan + Violet)
/// - Elevated shadows, Live Class progress, Large interactive fl_chart,
/// - Today's full class strip & interactive study checklist.
class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final List<({String title, String sub, bool done})> _studyTasks = [
    (title: 'مرور مسائل قانون کولن (فیزیک ۲)', sub: 'تا امشب ساعت ۲۱:۰۰', done: true),
    (title: 'تکمیل گزارش آزمایشگاه بافت‌شناسی', sub: 'زیست ۲ • مهلت فردا', done: false),
    (title: 'حل ۱۰ تست سینتیک شیمیایی', sub: 'آمادگی آزمون شیمی ۲', done: false),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.darkCard : Colors.white;
    final borderCol = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final shadowList = [
      BoxShadow(
        color: Colors.black.withOpacity(isDark ? 0.28 : 0.06),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Live Class & GPA Hero Card
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.studentPrimary, AppColors.studentViolet, Color(0xFF0E7490)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: AppColors.studentPrimary.withOpacity(0.32),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Iconsax.flash_1, size: 13, color: Color(0xFF67E8F9)),
                          SizedBox(width: 5),
                          Text(
                            'زنگ در حال برگزاری • کلاس ۲۰۱',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'زیست‌شناسی ۲',
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'دکتر حسنی • ۱۰:۰۰ تا ۱۱:۳۰ (۳۵ دقیقه باقیمانده)',
                      style: TextStyle(color: Colors.white.withOpacity(0.88), fontSize: 12.5),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 0.62,
                        minHeight: 7,
                        backgroundColor: Colors.white.withOpacity(0.22),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF67E8F9)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white.withOpacity(0.25)),
                ),
                child: const Column(
                  children: [
                    Text('معدل ترم', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    SizedBox(height: 2),
                    Text('۱۹.۴۵', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                    Text('رتبه ۲ کلاس', style: TextStyle(color: Color(0xFF67E8F9), fontSize: 10.5, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // 2. 3 Elevated Metric Cards
        Row(
          children: [
            Expanded(
              child: _metricBox(cardBg, borderCol, shadowList, Iconsax.task_square, AppColors.studentPrimary, '۲ تکلیف', 'مهلت نزدیک'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metricBox(cardBg, borderCol, shadowList, Iconsax.shield_tick, AppColors.success, '۲۰.۰۰', 'انضباط'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metricBox(cardBg, borderCol, shadowList, Iconsax.timer_1, AppColors.studentSecondary, '۳ روز', 'تا آزمون شیمی'),
            ),
          ],
        ),
        const SizedBox(height: 22),

        // 3. LARGE Prominent fl_chart Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Iconsax.chart_21, size: 20, color: AppColors.studentPrimary),
                      SizedBox(width: 8),
                      Text('نمودار تحلیلی نمرات دروس اخیر', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'میانگین: ۱۹.۳۱',
                      style: TextStyle(fontSize: 11.5, color: AppColors.success, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 230, // Large, prominent chart
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 20,
                    minY: 12,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          const subjects = ['ریاضی ۲', 'شیمی ۲', 'فیزیک ۲', 'زیست ۲', 'فارسی ۲'];
                          return BarTooltipItem(
                            '${subjects[group.x.toInt()]}\n${rod.toY}',
                            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          interval: 2,
                          getTitlesWidget: (val, _) => Text(
                            '${val.toInt()}',
                            style: const TextStyle(fontSize: 11, color: AppColors.lightTextMuted),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (val, _) {
                            const labels = ['ریاضی', 'شیمی', 'فیزیک', 'زیست', 'فارسی'];
                            final idx = val.toInt();
                            if (idx < 0 || idx >= labels.length) return const SizedBox.shrink();
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                labels[idx],
                                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 2,
                      getDrawingHorizontalLine: (val) => FlLine(
                        color: borderCol.withOpacity(0.6),
                        strokeWidth: 1,
                        dashArray: [4, 4],
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      _barGroup(0, 18.75, AppColors.studentPrimary),
                      _barGroup(1, 19.0, AppColors.studentSecondary),
                      _barGroup(2, 19.5, AppColors.studentViolet),
                      _barGroup(3, 20.0, AppColors.success),
                      _barGroup(4, 19.25, AppColors.studentPrimary),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // 4. Today's Schedule Strip
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Iconsax.calendar_tick, size: 19, color: AppColors.studentSecondary),
                  SizedBox(width: 8),
                  Text('برنامه زنگ‌های امروز من', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 14),
              _scheduleItem('۰۸:۰۰ - ۰۹:۳۰', 'فیزیک ۲', 'استاد تقوی • برگزار شد', false, isDark),
              const SizedBox(height: 10),
              _scheduleItem('۱۰:۰۰ - ۱۱:۳۰', 'زیست‌شناسی ۲', 'دکتر حسنی • در حال برگزاری', true, isDark),
              const SizedBox(height: 10),
              _scheduleItem('۱۲:۰۰ - ۱۳:۳۰', 'شیمی ۲', 'استاد کریمی • آزمایشگاه مرکزی', false, isDark),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // 5. Interactive Study Checklist
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Iconsax.note_favorite, size: 19, color: AppColors.studentViolet),
                  SizedBox(width: 8),
                  Text('چک‌لیست مطالعه و تکالیف امروز', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 12),
              ...List.generate(_studyTasks.length, (i) {
                final t = _studyTasks[i];
                return InkWell(
                  onTap: () {
                    setState(() {
                      _studyTasks[i] = (title: t.title, sub: t.sub, done: !t.done);
                    });
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          t.done ? Iconsax.tick_circle : Iconsax.record_circle,
                          color: t.done ? AppColors.success : AppColors.studentPrimary,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t.title,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  decoration: t.done ? TextDecoration.lineThrough : null,
                                  color: t.done ? AppColors.lightTextMuted : null,
                                ),
                              ),
                              Text(t.sub, style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  BarChartGroupData _barGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 24,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ],
    );
  }

  Widget _metricBox(
    Color bg,
    Color border,
    List<BoxShadow> shadows,
    IconData icon,
    Color color,
    String val,
    String label,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
        boxShadow: shadows,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 10),
          Text(val, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary)),
        ],
      ),
    );
  }

  Widget _scheduleItem(String time, String subj, String sub, bool isNow, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isNow
            ? AppColors.studentPrimary.withOpacity(0.1)
            : (isDark ? AppColors.darkBg : const Color(0xFFF8FAFC)),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isNow ? AppColors.studentPrimary : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isNow ? AppColors.studentPrimary : Colors.grey.withOpacity(0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              time,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: isNow ? Colors.white : null,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(subj, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
