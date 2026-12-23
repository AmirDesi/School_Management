import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../core/theme/app_colors.dart';

/// Executive Staff Dashboard: Calm, clean, dignified layout with
/// soft shadows, large fl_chart weekly attendance graph, and approval queue.
class PrincipalDashboard extends StatelessWidget {
  const PrincipalDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.darkCard : Colors.white;
    final borderCol = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final shadowList = [
      BoxShadow(
        color: Colors.black.withOpacity(isDark ? 0.28 : 0.05),
        blurRadius: 16,
        offset: const Offset(0, 5),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Calm Executive Header Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.staffPrimary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Iconsax.buildings, color: AppColors.staffPrimary, size: 26),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نمای کلی وضعیت مدرسه (امروز)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '۱۶ کلاس از ۱۸ کلاس ثبت حضور شده‌اند • نرخ حضور ۹۶.۴٪',
                      style: TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'وضعیت پایدار',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.success),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // 4-Metric Grid with Shadows
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth > 850 ? 4 : 2;
            return GridView.count(
              crossAxisCount: cols,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.5,
              children: [
                _execMetric(cardBg, borderCol, shadowList, Iconsax.people, AppColors.staffPrimary, '۴۵۰ نفر', 'کل دانش‌آموزان'),
                _execMetric(cardBg, borderCol, shadowList, Iconsax.tick_square, AppColors.success, '۹۶.۴٪', 'نرخ حضور امروز'),
                _execMetric(cardBg, borderCol, shadowList, Iconsax.teacher, AppColors.staffAccent, '۳۸ نفر', 'کادر آموزشی و اداری'),
                _execMetric(cardBg, borderCol, shadowList, Iconsax.timer_pause, AppColors.warning, '۱۰ مورد', 'در انتظار تأیید'),
              ],
            );
          },
        ),
        const SizedBox(height: 20),

        // LARGE Prominent Weekly Attendance fl_chart
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Iconsax.chart_2, size: 20, color: AppColors.staffPrimary),
                  SizedBox(width: 8),
                  Text('نمودار روند حضور هفتگی دانش‌آموزان (درصد)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 230,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 100,
                    minY: 85,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, _, rod, __) {
                          const days = ['شنبه', 'یکشنبه', 'دوشنبه', 'سه‌شنبه', 'چهارشنبه'];
                          return BarTooltipItem(
                            '${days[group.x.toInt()]}\n${rod.toY}٪',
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
                          reservedSize: 32,
                          interval: 5,
                          getTitlesWidget: (val, _) => Text(
                            '${val.toInt()}٪',
                            style: const TextStyle(fontSize: 10.5, color: AppColors.lightTextMuted),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                          getTitlesWidget: (val, _) {
                            const days = ['شنبه', 'یکشنبه', 'دوشنبه', 'سه‌شنبه', 'چهارشنبه'];
                            final idx = val.toInt();
                            if (idx < 0 || idx >= days.length) return const SizedBox.shrink();
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(days[idx], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                            );
                          },
                        ),
                      ),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 5,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: borderCol.withOpacity(0.6),
                        strokeWidth: 1,
                        dashArray: [4, 4],
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      _bar(0, 96.4, AppColors.staffPrimary),
                      _bar(1, 98.1, AppColors.staffAccent),
                      _bar(2, 95.2, AppColors.warning),
                      _bar(3, 97.8, AppColors.staffPrimary),
                      _bar(4, 96.9, AppColors.staffAccent),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Pending Approval Queue
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderCol),
            boxShadow: shadowList,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Iconsax.notification_bing, size: 19, color: AppColors.warning),
                  SizedBox(width: 8),
                  Text('صف تصمیم‌گیری و تأییدهای فوری', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 14),
              _queueItem('نمرات پیش‌نویس فیزیک ۲ (کلاس ۲۰۱)', 'ارسال‌شده توسط استاد تقوی', AppColors.staffPrimary, isDark),
              const SizedBox(height: 10),
              _queueItem('۵ درخواست صدور گواهی اشتغال به تحصیل', 'تأیید و مهر دیجیتال دفتر', AppColors.staffAccent, isDark),
              const SizedBox(height: 10),
              _queueItem('پرونده انضباطی ارجاعی پایه یازدهم', 'نیازمند بررسی در شورا', AppColors.danger, isDark),
            ],
          ),
        ),
      ],
    );
  }

  BarChartGroupData _bar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 24,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          color: color,
        ),
      ],
    );
  }

  Widget _execMetric(
    Color bg,
    Color border,
    List<BoxShadow> shadows,
    IconData icon,
    Color color,
    String val,
    String label,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
        boxShadow: shadows,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, size: 20, color: color),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(val, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _queueItem(String title, String sub, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(width: 4, height: 32, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                Text(sub, style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
          const Icon(Iconsax.arrow_left_2, size: 17, color: AppColors.lightTextMuted),
        ],
      ),
    );
  }
}
