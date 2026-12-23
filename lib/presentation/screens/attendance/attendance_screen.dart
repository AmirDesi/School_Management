import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/attendance_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/attendance_provider.dart';
import '../../providers/auth_provider.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  int _staffTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final activeRole = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isStudentOrParent =
        activeRole == UserRoleType.student || activeRole == UserRoleType.parent;

    if (isStudentOrParent) {
      return _buildStudentParentAttendanceView(context, auth, activeRole);
    }

    return _buildStaffAttendanceView(context, auth, activeRole);
  }

  Widget _buildStaffAttendanceView(
    BuildContext context,
    AuthProvider auth,
    UserRoleType activeRole,
  ) {
    final att = context.watch<AttendanceProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pendingJustifications = att.allJustifications
        .where((j) => j.status == JustificationStatus.pending)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Header + Mode Tabs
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
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'سامانه حضور و غیاب هوشمند و توجیه غیبت',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'ثبت جلسه‌ای با تاریخچه تغییرناپذیر اصلاحات و اطلاع‌رسانی خودکار به اولیا',
                    style: TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _tabChip('ثبت حضور و غیاب جلسه', 0, Icons.checklist_rtl_rounded),
                  _tabChip(
                    'درخواست‌های توجیه ($pendingJustifications)',
                    1,
                    Icons.assignment_late_rounded,
                  ),
                  _tabChip('آمار و گزارش کلاس‌ها', 2, Icons.analytics_outlined),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (_staffTabIndex == 0)
          _buildSessionRollCallTab(context, att, auth, activeRole, isDark)
        else if (_staffTabIndex == 1)
          _buildJustificationReviewTab(context, att, auth, isDark)
        else
          _buildAttendanceSummaryTab(att, isDark),
      ],
    );
  }

  Widget _tabChip(String label, int index, IconData icon) {
    final selected = _staffTabIndex == index;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _staffTabIndex = index),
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

  Widget _buildSessionRollCallTab(
    BuildContext context,
    AttendanceProvider att,
    AuthProvider auth,
    UserRoleType activeRole,
    bool isDark,
  ) {
    final session = att.currentSession;
    final records = att.recordsForSelectedSession;
    final actorName = '${auth.currentUser?.fullName ?? 'کاربر'} (${activeRole.title})';

    final presentCount = records.where((r) => r.status == AttendanceStatus.present).length;
    final lateCount = records.where((r) => r.status == AttendanceStatus.late).length;
    final absentCount = records
        .where((r) =>
            r.status == AttendanceStatus.unexcusedAbsent ||
            r.status == AttendanceStatus.excusedAbsent)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Session Selector & Bulk Action Card
        Container(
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
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 14,
                children: [
                  SizedBox(
                    width: 360,
                    child: DropdownButtonFormField<String>(
                      value: att.selectedSessionId,
                      decoration: const InputDecoration(
                        labelText: 'انتخاب کلاس و جلسه درسی',
                        prefixIcon: Icon(Icons.class_outlined),
                        isDense: true,
                      ),
                      items: att.sessions.map((s) {
                        return DropdownMenuItem(
                          value: s.id,
                          child: Text(
                            '${s.className} • ${s.subjectName} (${s.isSubmitted ? 'ثبت‌شده' : 'در انتظار ثبت'})',
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) att.selectSession(val);
                      },
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!session.isSubmitted)
                        OutlinedButton.icon(
                          onPressed: () {
                            att.markAllPresent(actorName);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('همه دانش‌آموزان جلسه به حالت «حاضر» تنظیم شدند')),
                            );
                          },
                          icon: const Icon(Icons.done_all_rounded, size: 18),
                          label: const Text('ثبت گروهی (همه حاضر)'),
                        ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              session.isSubmitted ? AppColors.success : AppColors.primary,
                        ),
                        onPressed: session.isSubmitted
                            ? null
                            : () {
                                att.submitCurrentSession();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('حضور و غیاب جلسه با موفقیت ثبت نهایی شد و اعلان غیبت برای اولیا ارسال گردید.'),
                                  ),
                                );
                              },
                        icon: Icon(
                          session.isSubmitted ? Icons.verified_rounded : Icons.save_rounded,
                          size: 18,
                        ),
                        label: Text(
                          session.isSubmitted ? 'ثبت نهایی شده' : 'تأیید و ثبت نهایی جلسه',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _metaBadge(Icons.person_outline, 'دبیر: ${session.teacherName}'),
                  _metaBadge(Icons.access_time_rounded, session.sessionTime),
                  _metaBadge(Icons.calendar_today_rounded, session.date),
                  _metaBadge(Icons.check_circle_outline, 'حاضر: $presentCount | تأخیر: $lateCount | غایب: $absentCount'),
                ],
              ),
              if (session.isSubmitted) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.warning.withOpacity(0.35)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.lock_clock_rounded, size: 18, color: AppColors.warning),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'این جلسه ثبت نهایی شده است. هرگونه تغییر وضعیت با ثبت دلیل الزامی در تاریخچه اصلاحات (Audit Log) ذخیره می‌شود.',
                          style: TextStyle(fontSize: 11.5, color: AppColors.warning, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Student Roll-Call Rows
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: records.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, idx) {
            final record = records[idx];
            return _buildRollCallStudentRow(context, att, record, session.isSubmitted, actorName, isDark);
          },
        ),
      ],
    );
  }

  Widget _metaBadge(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.lightTextMuted),
        const SizedBox(width: 5),
        Text(text, style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary)),
      ],
    );
  }

  Widget _buildRollCallStudentRow(
    BuildContext context,
    AttendanceProvider att,
    AttendanceRecord record,
    bool isSubmitted,
    String actorName,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: record.status == AttendanceStatus.present
              ? (isDark ? AppColors.darkBorder : AppColors.lightBorder)
              : record.status.color.withOpacity(0.4),
          width: record.status == AttendanceStatus.present ? 1 : 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: record.status.color.withOpacity(0.14),
                    child: Icon(record.status.icon, color: record.status.color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            record.studentName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${record.studentCode})',
                            style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        record.note ?? 'ثبت‌شده در ساعت ${record.recordedAt}',
                        style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary),
                      ),
                    ],
                  ),
                ],
              ),

              // Status Selector Chips
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: AttendanceStatus.values.map((st) {
                  final isSelected = record.status == st;
                  return InkWell(
                    onTap: () {
                      if (isSelected) return;
                      if (isSubmitted) {
                        _showReasonEditDialog(context, att, record, st, actorName);
                      } else {
                        att.updateAttendanceStatus(
                          recordId: record.id,
                          newStatus: st,
                          actorName: actorName,
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? st.color : st.color.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? st.color : st.color.withOpacity(0.25),
                        ),
                      ),
                      child: Text(
                        st.label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : st.color,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          if (record.parentNotified || record.editLogs.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              children: [
                if (record.parentNotified)
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.mark_email_read_outlined, size: 15, color: AppColors.info),
                      SizedBox(width: 5),
                      Text(
                        'اعلان پیامکی / درون‌برنامه‌ای برای ولی ارسال شده است',
                        style: TextStyle(fontSize: 11, color: AppColors.info, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                if (record.editLogs.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => _showEditLogsDialog(context, record),
                    icon: const Icon(Icons.history_rounded, size: 16),
                    label: Text(
                      'مشاهده تاریخچه اصلاحات (${record.editLogs.length})',
                      style: const TextStyle(fontSize: 11.5),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _showReasonEditDialog(
    BuildContext context,
    AttendanceProvider att,
    AttendanceRecord record,
    AttendanceStatus newStatus,
    String actorName,
  ) {
    final reasonCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('اصلاح رکورد ثبت‌شده (درج دلیل الزامی)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'تغییر وضعیت «${record.studentName}» از «${record.status.label}» به «${newStatus.label}»:',
                style: const TextStyle(fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reasonCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'دلیل اصلاح رکورد',
                  hintText: 'مثال: اشتباه در ثبت اولیه / ارائه گواهی موجه توسط دانش‌آموز',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (reasonCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('وارد کردن دلیل اصلاح الزامی است')),
                  );
                  return;
                }
                att.updateAttendanceStatus(
                  recordId: record.id,
                  newStatus: newStatus,
                  actorName: actorName,
                  reason: reasonCtrl.text.trim(),
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('اصلاح با ثبت کامل در تاریخچه انجام شد')),
                );
              },
              child: const Text('ثبت اصلاحیه'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditLogsDialog(BuildContext context, AttendanceRecord record) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تاریخچه اصلاحات: ${record.studentName}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 480,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: record.editLogs.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, idx) {
                final log = record.editLogs[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'از «${log.previousStatus.label}» به «${log.newStatus.label}»',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(height: 3),
                      Text('دلیل: ${log.reason}', style: const TextStyle(fontSize: 12)),
                      const SizedBox(height: 3),
                      Text(
                        'توسط: ${log.editedBy} • ${log.editedAt}',
                        style: const TextStyle(fontSize: 11, color: AppColors.lightTextMuted),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('بستن')),
          ],
        ),
      ),
    );
  }

  Widget _buildJustificationReviewTab(
    BuildContext context,
    AttendanceProvider att,
    AuthProvider auth,
    bool isDark,
  ) {
    final list = att.allJustifications;
    final reviewer = '${auth.currentUser?.fullName ?? 'مسئول'} (${auth.currentUser?.activeRole.title ?? ''})';

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, idx) {
        final req = list[idx];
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
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${req.studentName} (${req.className}) — ${req.absenceDate}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: req.status.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      req.status.label,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: req.status.color),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'ثبت‌کننده: ${req.parentName} • جلسه: ${req.sessionTitle} • زمان ثبت: ${req.submittedAt}',
                style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
              ),
              const SizedBox(height: 10),
              Text(req.reasonText, style: const TextStyle(fontSize: 13)),
              if (req.attachmentName != null) ...[
                const SizedBox(height: 10),
                Chip(
                  avatar: const Icon(Icons.attach_file_rounded, size: 16, color: AppColors.info),
                  label: Text('پیوست: ${req.attachmentName}', style: const TextStyle(fontSize: 11.5)),
                ),
              ],
              if (req.status == JustificationStatus.pending) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
                      onPressed: () {
                        att.reviewJustificationRequest(
                          requestId: req.id,
                          approve: true,
                          reviewerName: reviewer,
                          reviewNote: 'مدرک بررسی و غیبت به موجه تغییر یافت.',
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('درخواست تأیید شد و وضعیت دانش‌آموز خودکار به «غیبت موجه» تغییر یافت')),
                        );
                      },
                      icon: const Icon(Icons.check_rounded, size: 16),
                      label: const Text('تأیید و موجه کردن', style: TextStyle(fontSize: 12)),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.danger,
                        side: const BorderSide(color: AppColors.danger),
                      ),
                      onPressed: () {
                        att.reviewJustificationRequest(
                          requestId: req.id,
                          approve: false,
                          reviewerName: reviewer,
                          reviewNote: 'مدرک ارسالی فاقد مهر معتبر است.',
                        );
                      },
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('رد درخواست', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ] else if (req.reviewNote != null) ...[
                const SizedBox(height: 8),
                Text(
                  'نتیجه بررسی (${req.reviewedBy ?? ''}): ${req.reviewNote}',
                  style: TextStyle(fontSize: 12, color: req.status.color, fontWeight: FontWeight.w600),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildAttendanceSummaryTab(AttendanceProvider att, bool isDark) {
    return Container(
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
            'وضعیت ثبت حضور و غیاب کلاس‌های امروز',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...att.sessions.map((s) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${s.className} — ${s.subjectName}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('${s.teacherName} • ${s.sessionTime}', style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                    ],
                  ),
                  Chip(
                    label: Text(
                      s.isSubmitted ? 'ثبت نهایی شده' : 'در انتظار ثبت',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: s.isSubmitted ? AppColors.success : AppColors.warning,
                      ),
                    ),
                    backgroundColor: (s.isSubmitted ? AppColors.success : AppColors.warning).withOpacity(0.12),
                    side: BorderSide.none,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ==================== STUDENT / PARENT VIEW ====================
  Widget _buildStudentParentAttendanceView(
    BuildContext context,
    AuthProvider auth,
    UserRoleType role,
  ) {
    final att = context.watch<AttendanceProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isParent = role == UserRoleType.parent;
    const studentId = 'stu_01'; // Amirali Rezaei
    final records = att.getRecordsForStudent(studentId);
    final justifications = att.getJustificationsForStudent(studentId);

    final excused = records.where((r) => r.status == AttendanceStatus.excusedAbsent).length;
    final unexcused = records.where((r) => r.status == AttendanceStatus.unexcusedAbsent).length;
    final late = records.where((r) => r.status == AttendanceStatus.late).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
              Text(
                isParent
                    ? 'تقویم حضور و غیاب فرزند: ${auth.currentUser?.activeChild ?? 'امیرعلی رضایی'}'
                    : 'تقویم و سابقه حضور و غیاب من',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _statPill('غیبت موجه', '$excused مورد', AppColors.info),
                  _statPill('غیبت غیرموجه', '$unexcused مورد', AppColors.danger),
                  _statPill('تأخیر در ورود', '$late مورد', AppColors.warning),
                  _statPill('نمره انضباط تخمینی', '۲۰.۰۰', AppColors.success),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Attendance History List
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
                'ریز سابقه جلسات و وضعیت تردد',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              ...records.map((r) {
                final canJustify = isParent &&
                    (r.status == AttendanceStatus.unexcusedAbsent ||
                        r.status == AttendanceStatus.late);

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: r.status.color.withOpacity(0.35)),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(r.status.icon, color: r.status.color, size: 22),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${r.date} • ${r.subjectName}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Text('${r.sessionTime} • ثبت: ${r.recordedBy}', style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary)),
                              if (r.note != null)
                                Text(r.note!, style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted)),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Chip(
                            label: Text(r.status.label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: r.status.color)),
                            backgroundColor: r.status.color.withOpacity(0.12),
                            side: BorderSide.none,
                          ),
                          if (canJustify) ...[
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () => _showSubmitJustificationDialog(context, att, auth, r),
                              icon: const Icon(Icons.upload_file_rounded, size: 15),
                              label: const Text('ارسال توجیه غیبت', style: TextStyle(fontSize: 11.5)),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Submitted Justifications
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
                'وضعیت درخواست‌های توجیه غیبت ثبت‌شده',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (justifications.isEmpty)
                const Text('درخواستی ثبت نشده است.', style: TextStyle(color: AppColors.lightTextMuted))
              else
                ...justifications.map((j) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${j.absenceDate} (${j.sessionTitle})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(j.status.label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: j.status.color)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(j.reasonText, style: const TextStyle(fontSize: 12)),
                        if (j.reviewNote != null)
                          Text('پاسخ مدرسه: ${j.reviewNote}', style: TextStyle(fontSize: 11.5, color: j.status.color)),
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

  Widget _statPill(String title, String val, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$title: ', style: TextStyle(fontSize: 12, color: color)),
          Text(val, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  void _showSubmitJustificationDialog(
    BuildContext context,
    AttendanceProvider att,
    AuthProvider auth,
    AttendanceRecord record,
  ) {
    final reasonCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('ثبت درخواست توجیه غیبت / تأخیر', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('مربوط به: ${record.date} - ${record.subjectName}', style: const TextStyle(fontSize: 12.5)),
              const SizedBox(height: 12),
              TextField(
                controller: reasonCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'توضیح دلیل موجه',
                  hintText: 'مثال: مراجعه به پزشک / مشکل خانوادگی (گواهی پزشکی پیوست می‌شود)',
                ),
              ),
              const SizedBox(height: 10),
              const Chip(
                avatar: Icon(Icons.attach_file_rounded, size: 16),
                label: Text('پیوست نمونه: medical_certificate.pdf', style: TextStyle(fontSize: 11.5)),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (reasonCtrl.text.trim().isEmpty) return;
                att.submitJustificationRequest(
                  attendanceRecordId: record.id,
                  studentId: record.studentId,
                  studentName: record.studentName,
                  className: record.className,
                  absenceDate: record.date,
                  sessionTitle: record.subjectName,
                  parentName: auth.currentUser?.fullName ?? 'ولی دانش‌آموز',
                  reasonText: reasonCtrl.text.trim(),
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('درخواست توجیه غیبت با موفقیت برای بررسی معاونت ارسال شد')),
                );
              },
              child: const Text('ارسال درخواست'),
            ),
          ],
        ),
      ),
    );
  }
}
