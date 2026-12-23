import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/discipline_comm_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/discipline_comm_provider.dart';

class DisciplineScreen extends StatefulWidget {
  const DisciplineScreen({super.key});

  @override
  State<DisciplineScreen> createState() => _DisciplineScreenState();
}

class _DisciplineScreenState extends State<DisciplineScreen> {
  DisciplineCaseStatus? _statusFilter;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DisciplineCommProvider>();
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isStudentOrParent =
        role == UserRoleType.student || role == UserRoleType.parent;
    final canCreate = role == UserRoleType.principal ||
        role == UserRoleType.discipline ||
        role == UserRoleType.counselor ||
        role == UserRoleType.execVice;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final visibleCases = provider.getVisibleCasesForRole(role).where((c) {
      return _statusFilter == null || c.status == _statusFilter;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Banner + Fairness Principle Notice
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
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'امور انضباطی، پیگیری رفتاری و مشاوره حمایتی',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isStudentOrParent
                            ? 'مشاهده موارد مرتبط با پرونده و ثبت توضیح یا درخواست بازبینی'
                            : 'ثبت مستند، محرمانه و منصفانه رویدادها با تاریخچه تغییرناپذیر تغییرات',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  if (canCreate)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                      onPressed: () => _showCreateCaseDialog(context, provider, auth),
                      icon: const Icon(Icons.add_moderator_rounded, size: 18),
                      label: const Text('ثبت گزارش رویداد جدید'),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.info.withOpacity(0.25)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.verified_user_outlined, size: 17, color: AppColors.info),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'اصل محرمانگی و انصاف: تمامی گزارش‌ها بدون برچسب‌زنی، فقط برای افراد مجاز قابل‌مشاهده است و حذف بی‌ردپا امکان‌پذیر نیست.',
                        style: TextStyle(fontSize: 11.5, color: AppColors.info, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Status Filter Chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('همه پرونده‌ها', style: TextStyle(fontSize: 12)),
              selected: _statusFilter == null,
              onSelected: (_) => setState(() => _statusFilter = null),
            ),
            ...DisciplineCaseStatus.values.map((st) {
              return ChoiceChip(
                label: Text(st.label, style: const TextStyle(fontSize: 12)),
                selected: _statusFilter == st,
                onSelected: (_) => setState(() => _statusFilter = st),
              );
            }),
          ],
        ),
        const SizedBox(height: 16),

        // Cases List
        if (visibleCases.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text(
                'پرونده‌ای با این وضعیت در دسترس نقش شما یافت نشد.',
                style: TextStyle(color: AppColors.lightTextMuted),
              ),
            ),
          )
        else
          ...visibleCases.map((c) {
            return _buildCaseCard(context, provider, auth, c, role, isDark);
          }),
      ],
    );
  }

  Widget _buildCaseCard(
    BuildContext context,
    DisciplineCommProvider provider,
    AuthProvider auth,
    DisciplineCaseModel c,
    UserRoleType role,
    bool isDark,
  ) {
    final isStudentOrParent =
        role == UserRoleType.student || role == UserRoleType.parent;
    final actorName = '${auth.currentUser?.fullName ?? 'کاربر'} (${role.title})';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.status.color.withOpacity(0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'پرونده ${c.caseNumber}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${c.studentName} (${c.className}) — ${c.category}',
                    style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Chip(
                    label: Text(
                      c.confidentiality.label,
                      style: const TextStyle(fontSize: 10.5),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: c.status.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      c.status.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: c.status.color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'زمان و محل: ${c.date} ساعت ${c.time} • ${c.location} • مسئول پیگیری: ${c.assignedTo}',
            style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('شرح بی‌طرفانه واقعه:',
                    style: TextStyle(fontSize: 11, color: AppColors.lightTextMuted)),
                const SizedBox(height: 3),
                Text(c.objectiveDescription, style: const TextStyle(fontSize: 12.5)),
              ],
            ),
          ),
          if (c.studentExplanation != null || c.parentExplanation != null) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF9333EA).withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF9333EA).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (c.studentExplanation != null)
                    Text('توضیح دانش‌آموز: ${c.studentExplanation}',
                        style: const TextStyle(fontSize: 12)),
                  if (c.parentExplanation != null) ...[
                    const SizedBox(height: 4),
                    Text('توضیح والد/سرپرست: ${c.parentExplanation}',
                        style: const TextStyle(fontSize: 12)),
                  ],
                ],
              ),
            ),
          ],
          if (c.supportiveAction != null || c.finalOutcome != null) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (c.supportiveAction != null)
                    Text('اقدام حمایتی / اصلاحی: ${c.supportiveAction}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  if (c.finalOutcome != null) ...[
                    const SizedBox(height: 4),
                    Text('نتیجه نهایی: ${c.finalOutcome}',
                        style: const TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.bold)),
                  ],
                ],
              ),
            ),
          ],
          if (c.appealRequestText != null) ...[
            const SizedBox(height: 8),
            Text(
              'درخواست بازبینی ثبت‌شده: ${c.appealRequestText}',
              style: const TextStyle(fontSize: 12, color: AppColors.warning, fontWeight: FontWeight.bold),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              if (isStudentOrParent) ...[
                ElevatedButton.icon(
                  onPressed: () => _showExplanationDialog(
                      context, provider, c, role == UserRoleType.parent, actorName),
                  icon: const Icon(Icons.edit_note_rounded, size: 17),
                  label: Text(role == UserRoleType.parent ? 'ثبت توضیح والد' : 'ثبت توضیح دانش‌آموز'),
                ),
                if (c.status == DisciplineCaseStatus.closed)
                  OutlinedButton.icon(
                    onPressed: () => _showAppealDialog(context, provider, c, actorName),
                    icon: const Icon(Icons.rate_review_outlined, size: 16),
                    label: const Text('درخواست بازبینی / اعتراض'),
                  ),
              ] else ...[
                ElevatedButton.icon(
                  onPressed: () => _showStaffActionDialog(context, provider, c, actorName),
                  icon: const Icon(Icons.rule_rounded, size: 16),
                  label: const Text('ثبت اقدام و تغییر وضعیت'),
                ),
              ],
              TextButton.icon(
                onPressed: () => _showAuditHistoryDialog(context, c),
                icon: const Icon(Icons.history_rounded, size: 16),
                label: Text('تاریخچه تغییرات (${c.auditLogs.length})'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCreateCaseDialog(
      BuildContext context, DisciplineCommProvider provider, AuthProvider auth) {
    final stuNameCtrl = TextEditingController(text: 'پارسا محمدی');
    final locCtrl = TextEditingController(text: 'کلاس ۲۰۱');
    final catCtrl = TextEditingController(text: 'رعایت نظم و آیین‌نامه کلاس');
    final descCtrl = TextEditingController();
    ConfidentialityLevel level = ConfidentialityLevel.normal;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('ثبت گزارش رویداد رفتاری (بی‌طرفانه)',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: stuNameCtrl, decoration: const InputDecoration(labelText: 'نام دانش‌آموز')),
                  const SizedBox(height: 10),
                  TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'محل وقوع')),
                  const SizedBox(height: 10),
                  TextField(controller: catCtrl, decoration: const InputDecoration(labelText: 'دسته‌بندی موضوع')),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<ConfidentialityLevel>(
                    value: level,
                    decoration: const InputDecoration(labelText: 'سطح محرمانگی پرونده'),
                    items: ConfidentialityLevel.values
                        .map((l) => DropdownMenuItem(value: l, child: Text(l.label, style: const TextStyle(fontSize: 12))))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setStateDialog(() => level = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'شرح واقعی و بدون قضاوت شخصی',
                      hintText: 'تنها مشاهدات عینی و دقیق را ثبت نمایید...',
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (descCtrl.text.trim().isEmpty) return;
                  provider.createDisciplineCase(
                    studentId: 'stu_01',
                    studentName: stuNameCtrl.text.trim(),
                    className: 'کلاس ۲۰۱',
                    location: locCtrl.text.trim(),
                    category: catCtrl.text.trim(),
                    objectiveDescription: descCtrl.text.trim(),
                    confidentiality: level,
                    actorName: auth.currentUser?.fullName ?? 'مسئول',
                  );
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('گزارش رویداد با ثبت تاریخچه ایجاد شد')),
                  );
                },
                child: const Text('ثبت گزارش'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showExplanationDialog(
    BuildContext context,
    DisciplineCommProvider provider,
    DisciplineCaseModel c,
    bool isParent,
    String actorName,
  ) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text(isParent ? 'ثبت توضیح والد/سرپرست' : 'ثبت توضیح دانش‌آموز',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: ctrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'توضیح یا دیدگاه شما در خصوص واقعه',
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (ctrl.text.trim().isEmpty) return;
                provider.submitExplanation(
                  caseId: c.id,
                  isParent: isParent,
                  explanationText: ctrl.text.trim(),
                  actorName: actorName,
                );
                Navigator.pop(ctx);
              },
              child: const Text('ثبت توضیح'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAppealDialog(
    BuildContext context,
    DisciplineCommProvider provider,
    DisciplineCaseModel c,
    String actorName,
  ) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('درخواست بازبینی / اعتراض رسمی',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: ctrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'دلیل درخواست بازبینی'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (ctrl.text.trim().isEmpty) return;
                provider.submitCaseAppeal(
                  caseId: c.id,
                  appealText: ctrl.text.trim(),
                  actorName: actorName,
                );
                Navigator.pop(ctx);
              },
              child: const Text('ارسال درخواست'),
            ),
          ],
        ),
      ),
    );
  }

  void _showStaffActionDialog(
    BuildContext context,
    DisciplineCommProvider provider,
    DisciplineCaseModel c,
    String actorName,
  ) {
    DisciplineCaseStatus status = c.status;
    final actionCtrl = TextEditingController(text: c.supportiveAction ?? 'گفت‌وگوی حمایتی و راهنمایی');
    final outcomeCtrl = TextEditingController(text: c.finalOutcome ?? '');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('پیگیری پرونده ${c.caseNumber}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<DisciplineCaseStatus>(
                  value: status,
                  decoration: const InputDecoration(labelText: 'وضعیت جدید پرونده'),
                  items: DisciplineCaseStatus.values
                      .map((s) => DropdownMenuItem(value: s, child: Text(s.label, style: const TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setStateDialog(() => status = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: actionCtrl,
                  decoration: const InputDecoration(labelText: 'اقدام حمایتی یا اصلاحی'),
                ),
                if (status == DisciplineCaseStatus.closed) ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: outcomeCtrl,
                    decoration: const InputDecoration(labelText: 'نتیجه نهایی بسته شدن پرونده'),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  provider.updateCaseAction(
                    caseId: c.id,
                    newStatus: status,
                    supportiveAction: actionCtrl.text.trim(),
                    finalOutcome: outcomeCtrl.text.trim().isEmpty ? null : outcomeCtrl.text.trim(),
                    actorName: actorName,
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('ذخیره تغییر'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAuditHistoryDialog(BuildContext context, DisciplineCaseModel c) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تاریخچه تغییرناپذیر پرونده ${c.caseNumber}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 460,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: c.auditLogs.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (_, idx) {
                final l = c.auditLogs[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.action, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text('${l.actorName} • ${l.timestamp}',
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
