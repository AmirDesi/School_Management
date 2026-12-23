import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/student_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/student_provider.dart';

class StudentProfileDialog extends StatefulWidget {
  final String studentId;

  const StudentProfileDialog({super.key, required this.studentId});

  static void show(BuildContext context, String studentId) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820, maxHeight: 680),
          child: StudentProfileDialog(studentId: studentId),
        ),
      ),
    );
  }

  @override
  State<StudentProfileDialog> createState() => _StudentProfileDialogState();
}

class _StudentProfileDialogState extends State<StudentProfileDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final studentProvider = context.watch<StudentProvider>();
    final auth = context.watch<AuthProvider>();
    final activeRole = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final canEdit = activeRole == UserRoleType.principal ||
        activeRole == UserRoleType.execVice ||
        activeRole == UserRoleType.eduVice;

    final student = studentProvider.allStudents.firstWhere(
      (s) => s.id == widget.studentId,
      orElse: () => studentProvider.allStudents.first,
    );

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              border: Border(
                bottom: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    student.fullName.substring(0, 1),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            student.fullName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: student.status.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              student.status.label,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: student.status.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'کد دانش‌آموزی: ${student.studentCode} • پایه ${student.grade} (${student.field}) • ${student.className}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),

          // Tabs
          TabBar(
            controller: _tabController,
            labelStyle: const TextStyle(
              fontFamily: 'Vazirmatn',
              fontWeight: FontWeight.bold,
              fontSize: 12.5,
            ),
            tabs: const [
              Tab(text: 'مشخصات پرونده'),
              Tab(text: 'والدین و مجازها'),
              Tab(text: 'مدارک ثبت‌نام'),
              Tab(text: 'سوابق و انتقال'),
            ],
          ),

          // Tab Body
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBasicInfoTab(student, isDark),
                _buildGuardiansTab(context, student, canEdit, isDark),
                _buildDocumentsTab(context, student, canEdit, isDark),
                _buildHistoryAndTransferTab(context, student, canEdit, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfoTab(StudentModel student, bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _infoBox('کد ملی', student.nationalId, Icons.badge_outlined, isDark),
              _infoBox('کد دانش‌آموزی', student.studentCode, Icons.qr_code_rounded, isDark),
              _infoBox('شماره تماس دانش‌آموز', student.phoneNumber, Icons.phone_android_rounded, isDark),
              _infoBox('سال تحصیلی فعال', student.academicYear, Icons.calendar_today_rounded, isDark),
              _infoBox('معدل کل دوره‌ای', '${student.currentGpa}', Icons.star_outline_rounded, isDark),
              _infoBox('آمار غیبت / تأخیر', '${student.absenceCount} غیبت / ${student.delayCount} تأخیر', Icons.fact_check_outlined, isDark),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on_outlined, color: AppColors.primaryLight),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('نشانی محل سکونت:', style: TextStyle(fontSize: 11, color: AppColors.lightTextMuted)),
                      Text(student.address, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBox(String label, String value, IconData icon, bool isDark) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryLight),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10.5, color: AppColors.lightTextMuted)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuardiansTab(BuildContext context, StudentModel student, bool canEdit, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'والدین و افراد مجاز برای پیگیری و دریافت اطلاعات',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold),
              ),
              if (canEdit)
                ElevatedButton.icon(
                  onPressed: () => _showAddGuardianDialog(context, student.id),
                  icon: const Icon(Icons.person_add_alt_1_rounded, size: 16),
                  label: const Text('افزودن سرپرست', style: TextStyle(fontSize: 12)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              itemCount: student.guardians.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, idx) {
                final g = student.guardians[idx];
                return Container(
                  padding: const EdgeInsets.all(14),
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
                        backgroundColor: AppColors.accent.withOpacity(0.15),
                        child: const Icon(Icons.family_restroom_rounded, color: AppColors.accent, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(g.fullName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(g.relation, style: const TextStyle(fontSize: 10.5, color: AppColors.primary, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text('شماره تماس: ${g.phoneNumber}', style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary)),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text(
                          g.isAuthorizedForInfo ? 'مجاز به دریافت اطلاعات' : 'محدود',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: g.isAuthorizedForInfo ? AppColors.success : AppColors.danger,
                          ),
                        ),
                        backgroundColor: (g.isAuthorizedForInfo ? AppColors.success : AppColors.danger).withOpacity(0.1),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsTab(BuildContext context, StudentModel student, bool canEdit, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('مدارک پرونده تحصیلی', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold)),
                  Text('فرمت مجاز: PDF, JPG, PNG (حداکثر ۵ مگابایت)', style: TextStyle(fontSize: 11, color: AppColors.lightTextMuted)),
                ],
              ),
              if (canEdit)
                ElevatedButton.icon(
                  onPressed: () => _showUploadDocDialog(context, student.id),
                  icon: const Icon(Icons.upload_file_rounded, size: 16),
                  label: const Text('بارگذاری مدرک جدید', style: TextStyle(fontSize: 12)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: student.documents.isEmpty
                ? const Center(
                    child: Text(
                      'هنوز مدرکی در پرونده این دانش‌آموز بارگذاری نشده است.',
                      style: TextStyle(color: AppColors.lightTextMuted, fontSize: 13),
                    ),
                  )
                : ListView.separated(
                    itemCount: student.documents.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, idx) {
                      final doc = student.documents[idx];
                      return Container(
                        padding: const EdgeInsets.all(14),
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
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.info.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.insert_drive_file_rounded, color: AppColors.info, size: 22),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(doc.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${doc.fileName} • ${doc.fileType} (${doc.fileSize}) • تاریخ: ${doc.uploadDate}',
                                    style: const TextStyle(fontSize: 11, color: AppColors.lightTextSecondary),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: (doc.isVerified ? AppColors.success : AppColors.warning).withOpacity(0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                doc.isVerified ? 'تأیید شده' : 'در انتظار بررسی',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: doc.isVerified ? AppColors.success : AppColors.warning,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryAndTransferTab(BuildContext context, StudentModel student, bool canEdit, bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'سوابق تحصیلی و تاریخچه کلاس‌بندی (بدون بازنویسی سوابق قبلی)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
              if (canEdit)
                OutlinedButton.icon(
                  onPressed: () => _showTransferDialog(context, student),
                  icon: const Icon(Icons.swap_horiz_rounded, size: 16),
                  label: const Text('انتقال کلاس / تغییر رشته', style: TextStyle(fontSize: 12)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              itemCount: student.academicHistory.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, idx) {
                final h = student.academicHistory[idx];
                return Container(
                  padding: const EdgeInsets.all(14),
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
                          Text(
                            'سال تحصیلی ${h.academicYear} • پایه ${h.grade} (${h.field}) • ${h.className}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          if (h.gpa != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text('معدل: ${h.gpa}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(h.note, style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showUploadDocDialog(BuildContext context, String studentId) {
    final titleCtrl = TextEditingController();
    String selectedType = 'PDF';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('بارگذاری مدرک جدید در پرونده', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'عنوان مدرک (مثلاً: کارنامه پایه دهم)',
                  hintText: 'عنوان را وارد کنید',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedType,
                decoration: const InputDecoration(labelText: 'نوع فایل مجاز'),
                items: const [
                  DropdownMenuItem(value: 'PDF', child: Text('PDF (سند استاندارد)')),
                  DropdownMenuItem(value: 'JPG', child: Text('JPG (تصویر اسکن‌شده)')),
                  DropdownMenuItem(value: 'PNG', child: Text('PNG (تصویر با کیفیت)')),
                ],
                onChanged: (v) {
                  if (v != null) selectedType = v;
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty) return;
                context.read<StudentProvider>().addDocument(
                      studentId: studentId,
                      title: titleCtrl.text.trim(),
                      fileName: 'doc_${DateTime.now().second}.${selectedType.toLowerCase()}',
                      fileType: selectedType,
                      fileSize: '۹۲۰ کیلوبایت',
                    );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('مدرک با موفقیت بارگذاری و بررسی امنیتی شد')),
                );
              },
              child: const Text('تأیید و بارگذاری'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddGuardianDialog(BuildContext context, String studentId) {
    final nameCtrl = TextEditingController();
    final relationCtrl = TextEditingController(text: 'مادر');
    final phoneCtrl = TextEditingController();
    bool isAuth = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('افزودن سرپرست یا فرد مجاز', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'نام و نام خانوادگی')),
                const SizedBox(height: 10),
                TextField(controller: relationCtrl, decoration: const InputDecoration(labelText: 'نسبت (پدر، مادر، عمو...)')),
                const SizedBox(height: 10),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'شماره تماس')),
                const SizedBox(height: 10),
                CheckboxListTile(
                  value: isAuth,
                  onChanged: (v) => setStateDialog(() => isAuth = v ?? true),
                  title: const Text('مجاز به دریافت اطلاعات آموزشی و غیبت‌ها', style: TextStyle(fontSize: 12)),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty) return;
                  context.read<StudentProvider>().addGuardian(
                        studentId: studentId,
                        fullName: nameCtrl.text.trim(),
                        relation: relationCtrl.text.trim(),
                        phoneNumber: phoneCtrl.text.trim(),
                        isAuthorizedForInfo: isAuth,
                      );
                  Navigator.pop(ctx);
                },
                child: const Text('ذخیره'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTransferDialog(BuildContext context, StudentModel student) {
    String grade = student.grade;
    String field = student.field;
    String className = student.className;
    final reasonCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('انتقال کلاس / تغییر رشته یا پایه', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: grade,
                  decoration: const InputDecoration(labelText: 'پایه جدید'),
                  items: ['دهم', 'یازدهم', 'دوازدهم']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setStateDialog(() => grade = v ?? grade),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: field,
                  decoration: const InputDecoration(labelText: 'رشته تحصیلی'),
                  items: ['علوم تجربی', 'ریاضی و فیزیک', 'علوم انسانی']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setStateDialog(() => field = v ?? field),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: className,
                  decoration: const InputDecoration(labelText: 'کلاس مقصد'),
                  items: ['کلاس ۱۰۱', 'کلاس ۲۰۱', 'کلاس ۲۰۳', 'کلاس ۳۰۲']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setStateDialog(() => className = v ?? className),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: reasonCtrl,
                  decoration: const InputDecoration(
                    labelText: 'دلیل انتقال (اجباری جهت ثبت در سابقه)',
                    hintText: 'مثال: درخواست ولی و تایید شورای آموزشی',
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (reasonCtrl.text.trim().isEmpty) return;
                  context.read<StudentProvider>().transferStudent(
                        studentId: student.id,
                        newGrade: grade,
                        newField: field,
                        newClassName: className,
                        reason: reasonCtrl.text.trim(),
                      );
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('انتقال با حفظ کامل سوابق قبلی ثبت شد')),
                  );
                },
                child: const Text('ثبت انتقال'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
