import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/education_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/education_provider.dart';

class GradesTabView extends StatelessWidget {
  const GradesTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isStudentOrParent =
        role == UserRoleType.student || role == UserRoleType.parent;

    if (isStudentOrParent) {
      return _StudentReportCardView(role: role);
    }
    return _StaffGradebookView(auth: auth, role: role);
  }
}

class _StaffGradebookView extends StatelessWidget {
  final AuthProvider auth;
  final UserRoleType role;

  const _StaffGradebookView({required this.auth, required this.role});

  @override
  Widget build(BuildContext context) {
    final edu = context.watch<EducationProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final grades = edu.filteredGrades;
    final hasDrafts = grades.any((g) => g.status == GradePublishStatus.draft);
    final pendingReviews = edu.allReviewRequests
        .where((r) => r.status == ReviewRequestStatus.pending)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Filter + Formula Config Card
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
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: 170,
                        child: DropdownButtonFormField<String>(
                          value: edu.selectedGradeClassFilter,
                          decoration: const InputDecoration(
                            labelText: 'کلاس',
                            isDense: true,
                          ),
                          items: edu.availableClasses
                              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) => edu.setGradeFilters(className: v),
                        ),
                      ),
                      SizedBox(
                        width: 190,
                        child: DropdownButtonFormField<String>(
                          value: edu.selectedSubjectFilter,
                          decoration: const InputDecoration(
                            labelText: 'درس',
                            isDense: true,
                          ),
                          items: edu.availableSubjects
                              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                              .toList(),
                          onChanged: (v) => edu.setGradeFilters(subjectName: v),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (hasDrafts)
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.success,
                          ),
                          onPressed: () {
                            edu.publishFilteredDrafts();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'نمرات پیش‌نویس تأیید و برای دانش‌آموزان و اولیا منتشر شدند.',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.publish_rounded, size: 18),
                          label: const Text('تأیید و انتشار رسمی نمرات'),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Formula Slider
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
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
                        const Text(
                          'فرمول محاسبه نمره کل درس (قابل‌تنظیم):',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'مستمر ${edu.continuousWeightPercent.toInt()}٪ + آزمون ${edu.examWeightPercent.toInt()}٪',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: edu.continuousWeightPercent,
                      min: 10,
                      max: 60,
                      divisions: 10,
                      label: '${edu.continuousWeightPercent.toInt()}٪ مستمر',
                      onChanged: edu.setContinuousWeightPercent,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Grades List
        if (grades.isEmpty)
          Container(
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text(
                'برای این کلاس و درس نمره‌ای ثبت نشده است.',
                style: TextStyle(color: AppColors.lightTextMuted),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: grades.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, idx) {
              final g = grades[idx];
              final finalScore = g.computeFinalScore(edu.continuousWeightPercent);
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          backgroundColor: g.status.color.withOpacity(0.12),
                          child: Text(
                            '$finalScore',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: g.status.color,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  g.studentName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: g.status.color.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    g.status.label,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.bold,
                                      color: g.status.color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'مستمر: ${g.continuousScore} • آزمون: ${g.examScore} • نمره نهایی: $finalScore (ضریب ${g.subjectCoefficient})',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.lightTextSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (g.editLogs.isNotEmpty)
                          TextButton.icon(
                            onPressed: () => _showGradeLogsDialog(context, g),
                            icon: const Icon(Icons.history_rounded, size: 16),
                            label: Text('تاریخچه (${g.editLogs.length})',
                                style: const TextStyle(fontSize: 11.5)),
                          ),
                        const SizedBox(width: 6),
                        OutlinedButton.icon(
                          onPressed: () => _showEditGradeDialog(context, edu, g),
                          icon: const Icon(Icons.edit_rounded, size: 16),
                          label: Text(
                            g.status == GradePublishStatus.published
                                ? 'اصلاح با دلیل'
                                : 'ویرایش پیش‌نویس',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

        const SizedBox(height: 24),

        // Review Requests Section
        Container(
          padding: const EdgeInsets.all(20),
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
                  const Text(
                    'کارتابل درخواست‌های بررسی مجدد نمره (اعتراضات)',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  if (pendingReviews > 0)
                    Chip(
                      label: Text('$pendingReviews در انتظار بررسی',
                          style: const TextStyle(fontSize: 11, color: AppColors.warning, fontWeight: FontWeight.bold)),
                      backgroundColor: AppColors.warning.withOpacity(0.12),
                      side: BorderSide.none,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              ...edu.allReviewRequests.map((req) {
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
                          Text(
                            '${req.studentName} • ${req.subjectName} (نمره فعلی: ${req.currentScore})',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          Text(
                            req.status.label,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: req.status.color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(req.reason, style: const TextStyle(fontSize: 12)),
                      if (req.status == ReviewRequestStatus.pending) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
                              onPressed: () => _showResolveReviewDialog(context, edu, req),
                              child: const Text('بررسی و ثبت نتیجه', style: TextStyle(fontSize: 11.5)),
                            ),
                          ],
                        ),
                      ] else if (req.responseNote != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          'پاسخ ${req.reviewedBy ?? ''}: ${req.responseNote}',
                          style: TextStyle(fontSize: 11.5, color: req.status.color),
                        ),
                      ],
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

  void _showEditGradeDialog(
      BuildContext context, EducationProvider edu, GradeEntryModel g) {
    final contCtrl = TextEditingController(text: '${g.continuousScore}');
    final examCtrl = TextEditingController(text: '${g.examScore}');
    final reasonCtrl = TextEditingController();
    String? errorMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text(
              'ویرایش نمره: ${g.studentName} (${g.subjectName})',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: contCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'نمره مستمر (۰ تا ۲۰)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: examCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'نمره آزمون (۰ تا ۲۰)'),
                ),
                if (g.status == GradePublishStatus.published) ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: reasonCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'دلیل اصلاح نمره منتشرشده (الزامی)',
                      hintText: 'مثال: بازبینی برگه و اصلاح جمع نمره',
                    ),
                  ),
                ],
                if (errorMsg != null) ...[
                  const SizedBox(height: 10),
                  Text(errorMsg!, style: const TextStyle(color: AppColors.danger, fontSize: 12)),
                ],
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  final c = double.tryParse(contCtrl.text.trim()) ?? -1;
                  final e = double.tryParse(examCtrl.text.trim()) ?? -1;
                  final actor = '${auth.currentUser?.fullName ?? 'دبیر'} (${role.title})';
                  final err = edu.updateGradeScores(
                    gradeId: g.id,
                    continuousScore: c,
                    examScore: e,
                    actorName: actor,
                    reason: reasonCtrl.text.trim(),
                  );
                  if (err != null) {
                    setStateDialog(() => errorMsg = err);
                    return;
                  }
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('نمره با موفقیت به‌روزرسانی شد')),
                  );
                },
                child: const Text('ذخیره نمره'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResolveReviewDialog(
      BuildContext context, EducationProvider edu, GradeReviewRequest req) {
    final noteCtrl = TextEditingController();
    final newScoreCtrl = TextEditingController();
    bool accept = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('پاسخ به درخواست بررسی: ${req.studentName}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  value: accept,
                  onChanged: (v) => setStateDialog(() => accept = v),
                  title: const Text('تأیید اعتراض و اصلاح نمره آزمون', style: TextStyle(fontSize: 13)),
                ),
                if (accept)
                  TextField(
                    controller: newScoreCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'نمره آزمون اصلاح‌شده (۰ تا ۲۰)'),
                  ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(labelText: 'توضیح نتیجه بررسی'),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  final reviewer = auth.currentUser?.fullName ?? 'معاون آموزشی';
                  edu.resolveGradeReviewRequest(
                    requestId: req.id,
                    accept: accept,
                    reviewerName: reviewer,
                    responseNote: noteCtrl.text.trim().isEmpty
                        ? 'بررسی انجام شد'
                        : noteCtrl.text.trim(),
                    newExamScore: double.tryParse(newScoreCtrl.text.trim()),
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('ثبت نتیجه'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showGradeLogsDialog(BuildContext context, GradeEntryModel g) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تاریخچه اصلاحات نمره: ${g.studentName}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 450,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: g.editLogs.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, idx) {
                final l = g.editLogs[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('تغییر نمره کل از ${l.previousScore} به ${l.newScore}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(height: 3),
                      Text('دلیل: ${l.reason}', style: const TextStyle(fontSize: 12)),
                      Text('توسط ${l.editedBy} • ${l.editedAt}',
                          style: const TextStyle(fontSize: 11, color: AppColors.lightTextMuted)),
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
}

class _StudentReportCardView extends StatelessWidget {
  final UserRoleType role;

  const _StudentReportCardView({required this.role});

  @override
  Widget build(BuildContext context) {
    final edu = context.watch<EducationProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const studentId = 'stu_01';
    final published = edu.getPublishedGradesForStudent(studentId);
    final gpa = edu.computeWeightedGpaForStudent(studentId);
    final reviews = edu.getReviewRequestsForStudent(studentId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // GPA Header Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.primaryLight],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'کارنامه رسمی نمرات منتشرشده (میان‌ترم آبان ۱۴۰۵)',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    role == UserRoleType.parent
                        ? 'کارنامه فرزند: امیرعلی رضایی (کلاس ۲۰۱)'
                        : 'کارنامه تحصیلی: امیرعلی رضایی (کلاس ۲۰۱)',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'فرمول محاسبه: مستمر (${edu.continuousWeightPercent.toInt()}٪) + آزمون (${edu.examWeightPercent.toInt()}٪) با احتساب ضریب درس',
                    style: const TextStyle(color: AppColors.accentLight, fontSize: 11.5),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Text('معدل کل وزن‌دار', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    Text(
                      '$gpa',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Published Grades List
        ...published.map((g) {
          final finalScore = g.computeFinalScore(edu.continuousWeightPercent);
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          '$finalScore',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${g.subjectName} (ضریب ${g.subjectCoefficient})',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'دبیر: ${g.teacherName} • مستمر: ${g.continuousScore} • آزمون: ${g.examScore}',
                          style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
                OutlinedButton.icon(
                  onPressed: () => _showSubmitReviewDialog(context, edu, g),
                  icon: const Icon(Icons.rate_review_outlined, size: 16),
                  label: const Text('درخواست بررسی مجدد', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          );
        }),

        const SizedBox(height: 16),

        // Review Requests Status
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
              const Text(
                'وضعیت درخواست‌های بازبینی نمره',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (reviews.isEmpty)
                const Text('درخواستی ثبت نشده است.', style: TextStyle(color: AppColors.lightTextMuted))
              else
                ...reviews.map((r) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${r.subjectName} (نمره: ${r.currentScore})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(r.status.label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: r.status.color)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(r.reason, style: const TextStyle(fontSize: 12)),
                        if (r.responseNote != null)
                          Text('پاسخ دبیر: ${r.responseNote}', style: TextStyle(fontSize: 11.5, color: r.status.color)),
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

  void _showSubmitReviewDialog(
      BuildContext context, EducationProvider edu, GradeEntryModel grade) {
    final reasonCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('درخواست بررسی مجدد نمره ${grade.subjectName}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: reasonCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'توضیح دلیل درخواست بررسی مجدد',
              hintText: 'مثال: سؤال شماره ۳ راه‌حل صحیح داشته است.',
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (reasonCtrl.text.trim().isEmpty) return;
                edu.submitGradeReviewRequest(grade: grade, reason: reasonCtrl.text.trim());
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('درخواست بررسی مجدد نمره برای دبیر ارسال شد')),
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
