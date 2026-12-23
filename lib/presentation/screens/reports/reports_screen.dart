import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/phase6_provider.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p6 = context.watch<Phase6Provider>();
    final auth = context.watch<AuthProvider>();
    final exporterName = auth.currentUser?.fullName ?? 'مدیر مدرسه';
    final exporterRole = auth.currentUser?.activeRole.title ?? 'مدیر';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header & Filters
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'گزارش‌های مدیریتی و پایش فعالیت‌های سامانه',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'گزارش‌های تجمیعی قابل فیلتر و خروجی PDF/Excel همراه با ثبت نام تهیه‌کننده و زمان خروجی',
                style: TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 170,
                    child: DropdownButtonFormField<String>(
                      value: p6.reportAcademicYear,
                      decoration: const InputDecoration(labelText: 'سال تحصیلی', isDense: true),
                      items: ['۱۴۰۴ - ۱۴۰۵', '۱۴۰۳ - ۱۴۰۴']
                          .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                          .toList(),
                      onChanged: (v) => p6.setReportFilters(year: v),
                    ),
                  ),
                  SizedBox(
                    width: 160,
                    child: DropdownButtonFormField<String>(
                      value: p6.reportGrade,
                      decoration: const InputDecoration(labelText: 'پایه تحصیلی', isDense: true),
                      items: ['همه پایه‌ها', 'دهم', 'یازدهم', 'دوازدهم']
                          .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                          .toList(),
                      onChanged: (v) => p6.setReportFilters(grade: v),
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: DropdownButtonFormField<String>(
                      value: p6.reportClass,
                      decoration: const InputDecoration(labelText: 'کلاس', isDense: true),
                      items: ['همه کلاس‌ها', 'کلاس ۱۰۱', 'کلاس ۲۰۱', 'کلاس ۳۰۲']
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => p6.setReportFilters(className: v),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Aggregate Report Modules Grid
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 850;
            final cards = [
              _buildReportCard(
                context: context,
                p6: p6,
                isDark: isDark,
                title: 'گزارش حضور، غیبت و تأخیرها',
                summary: 'میانگین نرخ حضور ماهانه: ۹۶.۸٪ • ۱۶ غیبت موجه و ۵ تأخیر نیازمند بررسی',
                icon: Icons.fact_check_rounded,
                color: AppColors.success,
                exporterName: exporterName,
                exporterRole: exporterRole,
              ),
              _buildReportCard(
                context: context,
                p6: p6,
                isDark: isDark,
                title: 'وضعیت ثبت نمرات و تکالیف کلاس‌ها',
                summary: '۸۹٪ نمرات میان‌ترم ثبت شده • ۳ درس در وضعیت پیش‌نویس منتظر انتشار',
                icon: Icons.grade_rounded,
                color: AppColors.primary,
                exporterName: exporterName,
                exporterRole: exporterRole,
              ),
              _buildReportCard(
                context: context,
                p6: p6,
                isDark: isDark,
                title: 'گزارش درخواست‌های باز و زمان پاسخ‌گویی',
                summary: 'میانگین زمان پاسخ به درخواست‌های اداری: ۴.۲ ساعت • ۲ مورد در حال بررسی',
                icon: Icons.assignment_turned_in_rounded,
                color: AppColors.info,
                exporterName: exporterName,
                exporterRole: exporterRole,
              ),
              _buildReportCard(
                context: context,
                p6: p6,
                isDark: isDark,
                title: 'آمار تجمیعی انضباطی (محرمانه)',
                summary: 'کل موارد ثبت‌شده: ۳ پرونده (۱ مختومه، ۱ نیازمند توضیح، ۱ مشاوره‌ای) — بدون نمایش نام',
                icon: Icons.shield_outlined,
                color: AppColors.warning,
                exporterName: exporterName,
                exporterRole: exporterRole,
              ),
            ];

            if (isWide) {
              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2.3,
                children: cards,
              );
            }
            return Column(
              children: cards
                  .map((c) => Padding(padding: const EdgeInsets.only(bottom: 14), child: c))
                  .toList(),
            );
          },
        ),
        const SizedBox(height: 24),

        // Tracked Export History
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.file_download_done_rounded, color: AppColors.primaryLight),
                  SizedBox(width: 8),
                  Text(
                    'تاریخچه خروجی‌های تهیه‌شده (ردگیری دسترسی به گزارش‌ها)',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...p6.exportLogs.map((exp) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${exp.reportTitle} (${exp.format})',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 3),
                          Text(
                            'تهیه‌کننده: ${exp.exportedBy} • زمان: ${exp.exportedAt}',
                            style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary),
                          ),
                        ],
                      ),
                      Chip(
                        label: Text(exp.filterSummary, style: const TextStyle(fontSize: 10.5)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // System Audit Logs
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.security_rounded, color: AppColors.danger),
                  SizedBox(width: 8),
                  Text(
                    'گزارش رویدادها و تغییرات مهم سامانه (Audit Logs)',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...p6.auditLogs.map((log) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: log.isSensitive
                          ? AppColors.warning.withOpacity(0.4)
                          : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        log.isSensitive ? Icons.verified_user_rounded : Icons.history_rounded,
                        color: log.isSensitive ? AppColors.warning : AppColors.primaryLight,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(log.action, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            const SizedBox(height: 2),
                            Text(
                              '${log.actorName} (${log.actorRole}) • بخش: ${log.entity} • ${log.timestamp}',
                              style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReportCard({
    required BuildContext context,
    required Phase6Provider p6,
    required bool isDark,
    required String title,
    required String summary,
    required IconData icon,
    required Color color,
    required String exporterName,
    required String exporterRole,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 3),
                    Text(summary, style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  p6.exportReport(
                    reportTitle: title,
                    format: 'Excel',
                    exporterName: exporterName,
                    exporterRole: exporterRole,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('خروجی Excel با نام تهیه‌کننده ($exporterName) صادر و ثبت شد')),
                  );
                },
                icon: const Icon(Icons.table_chart_outlined, size: 15),
                label: const Text('خروجی Excel', style: TextStyle(fontSize: 11.5)),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () {
                  p6.exportReport(
                    reportTitle: title,
                    format: 'PDF',
                    exporterName: exporterName,
                    exporterRole: exporterRole,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('خروجی PDF با نام تهیه‌کننده ($exporterName) صادر و ثبت شد')),
                  );
                },
                icon: const Icon(Icons.picture_as_pdf_rounded, size: 15),
                label: const Text('خروجی PDF', style: TextStyle(fontSize: 11.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
