import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/student_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/student_provider.dart';
import 'student_profile_sheet.dart';

class StudentsManagementScreen extends StatelessWidget {
  const StudentsManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentProvider = context.watch<StudentProvider>();
    final auth = context.watch<AuthProvider>();
    final activeRole = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final canManageStudents = activeRole == UserRoleType.principal ||
        activeRole == UserRoleType.execVice ||
        activeRole == UserRoleType.eduVice;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final all = studentProvider.allStudents;
    final filtered = studentProvider.filteredStudents;

    final activeCount = all.where((s) => s.status == EnrollmentStatus.active).length;
    final pendingDocsCount = all.where((s) => s.status == EnrollmentStatus.pendingDocs).length;
    final transferredCount = all.where((s) => s.status == EnrollmentStatus.transferred).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header Banner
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
            runSpacing: 16,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'مدیریت دانش‌آموزان و پرونده‌های تحصیلی',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    canManageStudents
                        ? 'ثبت‌نام، کلاس‌بندی، بررسی مدارک و مدیریت سوابق بدون حذف اطلاعات گذشته'
                        : 'مشاهده فهرست و پرونده آموزشی دانش‌آموزان کلاس‌های مرتبط',
                    style: const TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
              if (canManageStudents)
                ElevatedButton.icon(
                  onPressed: () => _showAddStudentDialog(context),
                  icon: const Icon(Icons.person_add_rounded, size: 18),
                  label: const Text('ثبت‌نام دانش‌آموز جدید'),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Quick Status Summary Row
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _summaryChip('کل پرونده‌ها', '${all.length} نفر', AppColors.primary, null, studentProvider),
            _summaryChip('مشغول به تحصیل', '$activeCount نفر', AppColors.success, EnrollmentStatus.active, studentProvider),
            _summaryChip('نقص مدارک', '$pendingDocsCount نفر', AppColors.warning, EnrollmentStatus.pendingDocs, studentProvider),
            _summaryChip('انتقالی', '$transferredCount نفر', AppColors.info, EnrollmentStatus.transferred, studentProvider),
          ],
        ),
        const SizedBox(height: 20),

        // Filter & Search Bar
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 280,
                child: TextField(
                  onChanged: studentProvider.setSearchQuery,
                  decoration: const InputDecoration(
                    hintText: 'جست‌وجو با نام، کد دانش‌آموزی یا کد ملی...',
                    prefixIcon: Icon(Icons.search_rounded, size: 20),
                    isDense: true,
                  ),
                ),
              ),
              SizedBox(
                width: 150,
                child: DropdownButtonFormField<String>(
                  value: studentProvider.selectedGrade,
                  decoration: const InputDecoration(labelText: 'پایه تحصیلی', isDense: true),
                  items: studentProvider.availableGrades
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) studentProvider.setGradeFilter(v);
                  },
                ),
              ),
              SizedBox(
                width: 160,
                child: DropdownButtonFormField<String>(
                  value: studentProvider.selectedClass,
                  decoration: const InputDecoration(labelText: 'کلاس', isDense: true),
                  items: studentProvider.availableClasses
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) studentProvider.setClassFilter(v);
                  },
                ),
              ),
              TextButton.icon(
                onPressed: studentProvider.resetFilters,
                icon: const Icon(Icons.filter_alt_off_rounded, size: 18),
                label: const Text('پاک کردن فیلترها'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Students List
        if (filtered.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(Icons.search_off_rounded, size: 48, color: AppColors.lightTextMuted),
                SizedBox(height: 12),
                Text('دانش‌آموزی با فیلترهای انتخاب‌شده یافت نشد.'),
              ],
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, idx) {
              final student = filtered[idx];
              return _buildStudentCard(context, student, isDark);
            },
          ),
      ],
    );
  }

  Widget _summaryChip(
    String title,
    String value,
    Color color,
    EnrollmentStatus? filterStatus,
    StudentProvider provider,
  ) {
    final isSelected = provider.selectedStatus == filterStatus;
    return InkWell(
      onTap: () => provider.setStatusFilter(filterStatus),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$title: ',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : color,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentCard(BuildContext context, StudentModel student, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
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
        spacing: 16,
        runSpacing: 12,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary.withOpacity(0.12),
                child: Text(
                  student.fullName.substring(0, 1),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        student.fullName,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: student.status.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          student.status.label,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: student.status.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'کد: ${student.studentCode} • پایه ${student.grade} (${student.field}) • ${student.className}',
                    style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _miniMetric('معدل', '${student.currentGpa}', AppColors.accent),
              const SizedBox(width: 12),
              _miniMetric('مدارک', '${student.documents.length} فایل', AppColors.info),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () => StudentProfileDialog.show(context, student.id),
                icon: const Icon(Icons.folder_shared_rounded, size: 16),
                label: const Text('مشاهده پرونده', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniMetric(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.lightTextMuted)),
          Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  void _showAddStudentDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final nationalIdCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final guardianNameCtrl = TextEditingController();
    final guardianPhoneCtrl = TextEditingController();
    String grade = 'یازدهم';
    String field = 'علوم تجربی';
    String className = 'کلاس ۲۰۱';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('ثبت‌نام دانش‌آموز جدید', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'نام و نام خانوادگی دانش‌آموز')),
                  const SizedBox(height: 10),
                  TextField(controller: nationalIdCtrl, decoration: const InputDecoration(labelText: 'کد ملی')),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: grade,
                          decoration: const InputDecoration(labelText: 'پایه'),
                          items: ['دهم', 'یازدهم', 'دوازدهم']
                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                              .toList(),
                          onChanged: (v) => setStateDialog(() => grade = v ?? grade),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: className,
                          decoration: const InputDecoration(labelText: 'کلاس'),
                          items: ['کلاس ۱۰۱', 'کلاس ۲۰۱', 'کلاس ۲۰۳', 'کلاس ۳۰۲']
                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                              .toList(),
                          onChanged: (v) => setStateDialog(() => className = v ?? className),
                        ),
                      ),
                    ],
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
                  TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'شماره همراه دانش‌آموز')),
                  const SizedBox(height: 10),
                  TextField(controller: guardianNameCtrl, decoration: const InputDecoration(labelText: 'نام سرپرست / ولی')),
                  const SizedBox(height: 10),
                  TextField(controller: guardianPhoneCtrl, decoration: const InputDecoration(labelText: 'شماره تماس ولی (جهت اعلان غیبت)')),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (nameCtrl.text.trim().isEmpty || nationalIdCtrl.text.trim().isEmpty) return;
                  context.read<StudentProvider>().addStudent(
                        fullName: nameCtrl.text.trim(),
                        nationalId: nationalIdCtrl.text.trim(),
                        grade: grade,
                        field: field,
                        className: className,
                        phoneNumber: phoneCtrl.text.trim().isEmpty ? '۰۹۱۲۰۰۰۰۰۰۰' : phoneCtrl.text.trim(),
                        guardianName: guardianNameCtrl.text.trim().isEmpty ? 'ولی دانش‌آموز' : guardianNameCtrl.text.trim(),
                        guardianPhone: guardianPhoneCtrl.text.trim().isEmpty ? '۰۹۱۲۰۰۰۰۰۰۱' : guardianPhoneCtrl.text.trim(),
                      );
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('پرونده دانش‌آموز جدید با موفقیت ایجاد شد')),
                  );
                },
                child: const Text('ثبت پرونده'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
