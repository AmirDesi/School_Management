import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/education_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/education_provider.dart';

class AssignmentsTabView extends StatelessWidget {
  const AssignmentsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final edu = context.watch<EducationProvider>();
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isStudentOrParent =
        role == UserRoleType.student || role == UserRoleType.parent;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Header + Create Buttons for Staff
        if (!isStudentOrParent)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'تکالیف کلاسی و پیگیری وضعیت تحویل دانش‌آموزان',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Wrap(
                  spacing: 10,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _showCreateAssignmentDialog(context, edu, auth),
                      icon: const Icon(Icons.add_task_rounded, size: 17),
                      label: const Text('ثبت تکلیف جدید'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _showAddResourceDialog(context, edu, auth),
                      icon: const Icon(Icons.library_add_rounded, size: 17),
                      label: const Text('افزودن منبع درسی'),
                    ),
                  ],
                ),
              ],
            ),
          ),

        // Assignments List
        ...edu.assignments.map((asg) {
          if (isStudentOrParent) {
            return _buildStudentAssignmentCard(context, edu, asg, role, isDark);
          }
          return _buildStaffAssignmentCard(context, edu, asg, isDark);
        }),

        const SizedBox(height: 24),

        // Course Resources Library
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
              const Row(
                children: [
                  Icon(Icons.menu_book_rounded, color: AppColors.primaryLight),
                  SizedBox(width: 8),
                  Text(
                    'کتابخانه منابع درسی و جزوات کلاسی',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...edu.resources.map((res) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.info.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.picture_as_pdf_rounded, color: AppColors.info, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(res.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text(
                              '${res.subjectName} (${res.className}) • ${res.uploader} • ${res.fileType} (${res.fileSize})',
                              style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('فایل «${res.title}» دانلود شد')),
                          );
                        },
                        icon: const Icon(Icons.download_rounded, size: 17),
                        label: const Text('دریافت'),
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

  Widget _buildStudentAssignmentCard(
    BuildContext context,
    EducationProvider edu,
    AssignmentModel asg,
    UserRoleType role,
    bool isDark,
  ) {
    final sub = edu.getSubmissionForStudent(asg.id, 'stu_01') ??
        AssignmentSubmissionModel(
          id: 'temp',
          assignmentId: asg.id,
          studentId: 'stu_01',
          studentName: 'امیرعلی رضایی',
        );

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: sub.status.color.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  asg.title,
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: sub.status.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  sub.status.label,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: sub.status.color),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${asg.subjectName} • ${asg.teacherName} • مهلت تحویل: ${asg.deadline}',
            style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
          ),
          const SizedBox(height: 8),
          Text(asg.description, style: const TextStyle(fontSize: 12.5)),
          if (sub.score != null || sub.teacherFeedback != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: sub.status.color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (sub.score != null)
                    Text('نمره تکلیف: ${sub.score} از ${asg.maxScore}',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: sub.status.color)),
                  if (sub.teacherFeedback != null)
                    Text('بازخورد دبیر: ${sub.teacherFeedback}', style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
          if (role == UserRoleType.student &&
              (sub.status == SubmissionStatus.notSubmitted ||
                  sub.status == SubmissionStatus.needsRevision)) ...[
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _showSubmitAnswerDialog(context, edu, asg),
              icon: const Icon(Icons.upload_file_rounded, size: 16),
              label: Text(sub.status == SubmissionStatus.needsRevision ? 'ارسال پاسخ اصلاح‌شده' : 'ارسال پاسخ تکلیف'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStaffAssignmentCard(
    BuildContext context,
    EducationProvider edu,
    AssignmentModel asg,
    bool isDark,
  ) {
    final subs = edu.getSubmissionsForAssignment(asg.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
              Expanded(
                child: Text(
                  '${asg.title} (${asg.subjectName} - ${asg.className})',
                  style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                ),
              ),
              Text('مهلت: ${asg.deadline}',
                  style: const TextStyle(fontSize: 11.5, color: AppColors.warning, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          Text(asg.description, style: const TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary)),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),
          const Text('وضعیت تحویل دانش‌آموزان:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...subs.map((sub) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sub.studentName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      Text(
                        sub.fileName != null ? 'فایل: ${sub.fileName} • ${sub.submittedAt ?? ''}' : 'هنوز فایلی ارسال نشده',
                        style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextSecondary),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: sub.status.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(sub.status.label,
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: sub.status.color)),
                      ),
                      if (sub.status != SubmissionStatus.notSubmitted) ...[
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: () => _showGradeSubmissionDialog(context, edu, sub),
                          child: const Text('بررسی و نمره', style: TextStyle(fontSize: 11.5)),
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
    );
  }

  void _showSubmitAnswerDialog(BuildContext context, EducationProvider edu, AssignmentModel asg) {
    final noteCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('ارسال پاسخ: ${asg.title}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'توضیح دانش‌آموز (اختیاری)'),
              ),
              const SizedBox(height: 10),
              const Chip(
                avatar: Icon(Icons.attach_file_rounded, size: 16),
                label: Text('فایل انتخابی: amirali_homework.pdf (۱.۲ مگابایت)', style: TextStyle(fontSize: 11.5)),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                edu.submitStudentAssignment(
                  assignmentId: asg.id,
                  studentId: 'stu_01',
                  studentName: 'امیرعلی رضایی',
                  fileName: 'amirali_homework.pdf',
                  note: noteCtrl.text.trim(),
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('پاسخ تکلیف با موفقیت ارسال شد')),
                );
              },
              child: const Text('ارسال نهایی'),
            ),
          ],
        ),
      ),
    );
  }

  void _showGradeSubmissionDialog(BuildContext context, EducationProvider edu, AssignmentSubmissionModel sub) {
    final scoreCtrl = TextEditingController(text: sub.score != null ? '${sub.score}' : '19');
    final feedbackCtrl = TextEditingController(text: sub.teacherFeedback ?? '');
    SubmissionStatus selectedStatus = SubmissionStatus.reviewed;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('تصحیح تکلیف: ${sub.studentName}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<SubmissionStatus>(
                  value: selectedStatus,
                  decoration: const InputDecoration(labelText: 'وضعیت بررسی'),
                  items: const [
                    DropdownMenuItem(value: SubmissionStatus.reviewed, child: Text('بررسی و تایید نهایی')),
                    DropdownMenuItem(value: SubmissionStatus.needsRevision, child: Text('نیازمند اصلاح و ارسال مجدد')),
                  ],
                  onChanged: (v) {
                    if (v != null) setStateDialog(() => selectedStatus = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: scoreCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'نمره تکلیف (۰ تا ۲۰)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: feedbackCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'بازخورد دبیر برای دانش‌آموز'),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  edu.gradeSubmission(
                    submissionId: sub.id,
                    newStatus: selectedStatus,
                    score: double.tryParse(scoreCtrl.text.trim()),
                    feedback: feedbackCtrl.text.trim(),
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('ثبت بازخورد'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCreateAssignmentDialog(BuildContext context, EducationProvider edu, AuthProvider auth) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final deadlineCtrl = TextEditingController(text: 'پنج‌شنبه ۱۲ آبان - ساعت ۲۰:۰۰');
    String subject = 'فیزیک ۲';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('تعریف تکلیف جدید', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'عنوان تکلیف')),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: subject,
                    decoration: const InputDecoration(labelText: 'درس'),
                    items: edu.availableSubjects
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => setStateDialog(() => subject = v ?? subject),
                  ),
                  const SizedBox(height: 10),
                  TextField(controller: descCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'توضیحات تکلیف')),
                  const SizedBox(height: 10),
                  TextField(controller: deadlineCtrl, decoration: const InputDecoration(labelText: 'مهلت تحویل')),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty) return;
                  edu.createAssignment(
                    title: titleCtrl.text.trim(),
                    description: descCtrl.text.trim().isEmpty ? 'طبق دستورالعمل کلاس انجام شود.' : descCtrl.text.trim(),
                    subjectName: subject,
                    className: 'کلاس ۲۰۱',
                    teacherName: auth.currentUser?.fullName ?? 'دبیر درس',
                    deadline: deadlineCtrl.text.trim(),
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('انتشار تکلیف'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddResourceDialog(BuildContext context, EducationProvider edu, AuthProvider auth) {
    final titleCtrl = TextEditingController();
    String subject = 'فیزیک ۲';
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('افزودن منبع درسی به کتابخانه کلاس', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'عنوان جزوه یا فایل آموزشی')),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: subject,
                decoration: const InputDecoration(labelText: 'درس'),
                items: edu.availableSubjects
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => subject = v ?? subject,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty) return;
                edu.addCourseResource(
                  title: titleCtrl.text.trim(),
                  subjectName: subject,
                  className: 'کلاس ۲۰۱',
                  uploader: auth.currentUser?.fullName ?? 'دبیر',
                );
                Navigator.pop(ctx);
              },
              child: const Text('ذخیره منبع'),
            ),
          ],
        ),
      ),
    );
  }
}

class ExamsTabView extends StatelessWidget {
  const ExamsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final edu = context.watch<EducationProvider>();
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final canManageExams = role == UserRoleType.principal ||
        role == UserRoleType.eduVice ||
        role == UserRoleType.teacher;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (canManageExams)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('برنامه زمان‌بندی امتحانات و آزمون‌ها',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () => _showAddExamDialog(context, edu),
                  icon: const Icon(Icons.event_available_rounded, size: 17),
                  label: const Text('تعریف امتحان جدید'),
                ),
              ],
            ),
          ),
        ...edu.exams.map((exm) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 14,
              runSpacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.quiz_rounded, color: AppColors.primary, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(exm.subjectName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.accent.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(exm.examType,
                                  style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.accent)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${exm.className} • تاریخ: ${exm.date} • ساعت ${exm.startTime} (مدت ${exm.durationMinutes} دقیقه) • محل: ${exm.location}',
                          style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
                if (canManageExams)
                  exm.attendanceCompleted
                      ? const Chip(
                          avatar: Icon(Icons.check_circle, color: AppColors.success, size: 16),
                          label: Text('حضور و غیاب جلسه ثبت شد', style: TextStyle(fontSize: 11, color: AppColors.success)),
                        )
                      : OutlinedButton(
                          onPressed: () {
                            edu.markExamAttendance(exm.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('حضور و غیاب جلسه امتحان ثبت شد')),
                            );
                          },
                          child: const Text('ثبت حضور جلسه امتحان', style: TextStyle(fontSize: 12)),
                        ),
              ],
            ),
          );
        }),
      ],
    );
  }

  void _showAddExamDialog(BuildContext context, EducationProvider edu) {
    final dateCtrl = TextEditingController(text: 'چهارشنبه ۱۷ آبان ۱۴۰۵');
    final timeCtrl = TextEditingController(text: '۰۸:۳۰');
    final locCtrl = TextEditingController(text: 'سالن امتحانات شماره ۱');
    String subject = 'فیزیک ۲';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تعریف امتحان جدید', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: subject,
                decoration: const InputDecoration(labelText: 'درس'),
                items: edu.availableSubjects
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => subject = v ?? subject,
              ),
              const SizedBox(height: 10),
              TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: 'تاریخ برگزاری')),
              const SizedBox(height: 10),
              TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: 'ساعت شروع')),
              const SizedBox(height: 10),
              TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'محل برگزاری')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                edu.addExamSchedule(
                  subjectName: subject,
                  className: 'کلاس ۲۰۱',
                  examType: 'آزمون کلاسی',
                  date: dateCtrl.text.trim(),
                  startTime: timeCtrl.text.trim(),
                  durationMinutes: 60,
                  location: locCtrl.text.trim(),
                );
                Navigator.pop(ctx);
              },
              child: const Text('ثبت در تقویم امتحانات'),
            ),
          ],
        ),
      ),
    );
  }
}
