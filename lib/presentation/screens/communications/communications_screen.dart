import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/discipline_comm_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/discipline_comm_provider.dart';

class CommunicationsScreen extends StatefulWidget {
  const CommunicationsScreen({super.key});

  @override
  State<CommunicationsScreen> createState() => _CommunicationsScreenState();
}

class _CommunicationsScreenState extends State<CommunicationsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DisciplineCommProvider>();
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final unreadNotices = provider.announcements.where((a) => !a.isReadByCurrentUser).length;
    final openTickets = provider.messages.where((m) => m.status == TicketStatus.open).length;
    final openRequests = provider.adminRequests
        .where((r) => r.status == AdminRequestStatus.submitted || r.status == AdminRequestStatus.inReview)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header + Tabs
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
            spacing: 14,
            runSpacing: 14,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مرکز ارتباطات، اطلاعیه‌ها و درخواست‌های اداری',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'اطلاعیه‌های هدفمند، تیکت رسمی با کد پیگیری و کارتابل خدمات اداری مدرسه',
                    style: TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _tabChip('اطلاعیه‌ها ($unreadNotices جدید)', 0, Icons.campaign_rounded),
                  _tabChip('درخواست‌های اداری ($openRequests)', 1, Icons.assignment_rounded),
                  _tabChip('پیام‌های رسمی ($openTickets باز)', 2, Icons.mark_email_read_rounded),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (_selectedTab == 0)
          _buildAnnouncementsTab(context, provider, auth, role, isDark)
        else if (_selectedTab == 1)
          _buildAdminRequestsTab(context, provider, auth, role, isDark)
        else
          _buildMessagesTab(context, provider, auth, role, isDark),
      ],
    );
  }

  Widget _tabChip(String label, int idx, IconData icon) {
    final selected = _selectedTab == idx;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => setState(() => _selectedTab = idx),
      avatar: Icon(icon, size: 16, color: selected ? Colors.white : AppColors.primary),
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

  // ==================== 1. ANNOUNCEMENTS TAB ====================
  Widget _buildAnnouncementsTab(
    BuildContext context,
    DisciplineCommProvider provider,
    AuthProvider auth,
    UserRoleType role,
    bool isDark,
  ) {
    final canPublish = role == UserRoleType.principal ||
        role == UserRoleType.eduVice ||
        role == UserRoleType.execVice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (canPublish)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: () => _showPublishAnnouncementDialog(context, provider, auth),
                icon: const Icon(Icons.campaign_rounded, size: 18),
                label: const Text('انتشار اطلاعیه جدید'),
              ),
            ),
          ),
        ...provider.announcements.map((ann) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: ann.isReadByCurrentUser
                    ? (isDark ? AppColors.darkBorder : AppColors.lightBorder)
                    : ann.priority.color.withOpacity(0.5),
                width: ann.isReadByCurrentUser ? 1 : 1.5,
              ),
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
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: ann.priority.color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            ann.priority.label,
                            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: ann.priority.color),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(ann.title, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Text(
                      'گروه هدف: ${ann.targetGroup}',
                      style: const TextStyle(fontSize: 11.5, color: AppColors.primaryLight, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(ann.body, style: const TextStyle(fontSize: 13, height: 1.5)),
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  children: [
                    Text(
                      'منتشرکننده: ${ann.publisherName} • ${ann.publishedAt} • مشاهده: ${ann.readCount} از ${ann.totalRecipients}',
                      style: const TextStyle(fontSize: 11, color: AppColors.lightTextMuted),
                    ),
                    ann.isReadByCurrentUser
                        ? const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.done_all_rounded, size: 16, color: AppColors.success),
                              SizedBox(width: 4),
                              Text('خوانده‌شده', style: TextStyle(fontSize: 11.5, color: AppColors.success, fontWeight: FontWeight.bold)),
                            ],
                          )
                        : OutlinedButton(
                            onPressed: () => provider.markAnnouncementRead(ann.id),
                            child: const Text('تأیید مطالعه اطلاعیه', style: TextStyle(fontSize: 11.5)),
                          ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  // ==================== 2. ADMIN REQUESTS TAB ====================
  Widget _buildAdminRequestsTab(
    BuildContext context,
    DisciplineCommProvider provider,
    AuthProvider auth,
    UserRoleType role,
    bool isDark,
  ) {
    final isHandler = role == UserRoleType.principal ||
        role == UserRoleType.execVice ||
        role == UserRoleType.eduVice ||
        role == UserRoleType.counselor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              const Text(
                'درخواست‌های خدمات اداری، گواهی اشتغال به تحصیل و ملاقات',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () => _showNewAdminRequestDialog(context, provider, auth),
                icon: const Icon(Icons.note_add_rounded, size: 17),
                label: const Text('ثبت درخواست جدید'),
              ),
            ],
          ),
        ),
        ...provider.adminRequests.map((req) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: req.status.color.withOpacity(0.35)),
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
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(req.trackingNumber,
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        ),
                        const SizedBox(width: 10),
                        Text(req.type.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: req.status.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(req.status.label,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: req.status.color)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'متقاضی: ${req.requesterName} (${req.requesterRole}) • دانش‌آموز: ${req.studentName} • مسئول: ${req.assignedHandler}',
                  style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
                ),
                const SizedBox(height: 8),
                Text(req.details, style: const TextStyle(fontSize: 12.5)),
                if (req.responseNote != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: req.status.color.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('پاسخ و نتیجه: ${req.responseNote}',
                        style: TextStyle(fontSize: 12, color: req.status.color, fontWeight: FontWeight.w600)),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (isHandler &&
                        (req.status == AdminRequestStatus.submitted ||
                            req.status == AdminRequestStatus.inReview))
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
                        onPressed: () => _showResolveAdminRequestDialog(context, provider, auth, req),
                        icon: const Icon(Icons.check_circle_outline, size: 16),
                        label: const Text('پاسخ و تعیین تکلیف', style: TextStyle(fontSize: 12)),
                      ),
                    TextButton.icon(
                      onPressed: () => _showRequestHistoryDialog(context, req),
                      icon: const Icon(Icons.timeline_rounded, size: 16),
                      label: Text('تاریخچه پیگیری (${req.historySteps.length})', style: const TextStyle(fontSize: 11.5)),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  // ==================== 3. OFFICIAL MESSAGES / TICKETS TAB ====================
  Widget _buildMessagesTab(
    BuildContext context,
    DisciplineCommProvider provider,
    AuthProvider auth,
    UserRoleType role,
    bool isDark,
  ) {
    final isStaff = role != UserRoleType.student && role != UserRoleType.parent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Official Response Hours Policy Banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.accent.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.schedule_rounded, color: AppColors.accent, size: 20),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'قواعد پیام‌رسانی رسمی: پیام‌ها با شماره پیگیری ثبت می‌شوند. ساعات پاسخ‌گویی دبیران و دفتر ۷:۳۰ تا ۱۵:۰۰ است.',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () => _showSendMessageDialog(context, provider, auth),
                icon: const Icon(Icons.send_rounded, size: 16),
                label: const Text('ارسال پیام رسمی', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...provider.messages.map((msg) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text('${msg.trackingCode} • ${msg.category}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        ),
                        const SizedBox(width: 8),
                        Text(msg.subject, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: msg.status.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(msg.status.label,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: msg.status.color)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'فرستنده: ${msg.senderName} → گیرنده: ${msg.recipientRole} • ${msg.sentAt}',
                  style: const TextStyle(fontSize: 11.5, color: AppColors.lightTextMuted),
                ),
                const SizedBox(height: 8),
                Text(msg.body, style: const TextStyle(fontSize: 12.5)),
                if (msg.replyText != null) ...[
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
                        Text('پاسخ (${msg.repliedBy ?? ''}):',
                            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.success)),
                        const SizedBox(height: 3),
                        Text(msg.replyText!, style: const TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ] else if (isStaff) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => _showReplyMessageDialog(context, provider, auth, msg),
                    icon: const Icon(Icons.reply_rounded, size: 16),
                    label: const Text('ثبت پاسخ رسمی', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  // ==================== DIALOGS ====================
  void _showPublishAnnouncementDialog(
      BuildContext context, DisciplineCommProvider provider, AuthProvider auth) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    String target = 'همه دانش‌آموزان و اولیا';
    NoticePriority priority = NoticePriority.medium;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('انتشار اطلاعیه رسمی مدرسه', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'عنوان اطلاعیه')),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: target,
                    decoration: const InputDecoration(labelText: 'گروه هدف'),
                    items: ['همه دانش‌آموزان و اولیا', 'دبیران و کادر آموزشی', 'پایه یازدهم', 'کلاس ۲۰۱']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 12))))
                        .toList(),
                    onChanged: (v) => setStateDialog(() => target = v ?? target),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<NoticePriority>(
                    value: priority,
                    decoration: const InputDecoration(labelText: 'اولویت اعلان'),
                    items: NoticePriority.values
                        .map((p) => DropdownMenuItem(value: p, child: Text(p.label, style: const TextStyle(fontSize: 12))))
                        .toList(),
                    onChanged: (v) => setStateDialog(() => priority = v ?? priority),
                  ),
                  const SizedBox(height: 10),
                  TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'متن اطلاعیه')),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty || bodyCtrl.text.trim().isEmpty) return;
                  provider.publishAnnouncement(
                    title: titleCtrl.text.trim(),
                    body: bodyCtrl.text.trim(),
                    targetGroup: target,
                    priority: priority,
                    publisherName: auth.currentUser?.fullName ?? 'مدیریت مدرسه',
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('انتشار'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showNewAdminRequestDialog(
      BuildContext context, DisciplineCommProvider provider, AuthProvider auth) {
    AdminRequestType type = AdminRequestType.enrollmentCert;
    final detailsCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('ثبت درخواست اداری جدید', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<AdminRequestType>(
                  value: type,
                  decoration: const InputDecoration(labelText: 'نوع درخواست'),
                  items: AdminRequestType.values
                      .map((t) => DropdownMenuItem(value: t, child: Text(t.label, style: const TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (v) => setStateDialog(() => type = v ?? type),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: detailsCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'شرح و جزئیات درخواست'),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  if (detailsCtrl.text.trim().isEmpty) return;
                  provider.submitAdminRequest(
                    type: type,
                    requesterName: auth.currentUser?.fullName ?? 'کاربر',
                    requesterRole: auth.currentUser?.activeRole.title ?? '',
                    studentName: 'امیرعلی رضایی (کلاس ۲۰۱)',
                    details: detailsCtrl.text.trim(),
                  );
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('درخواست با شماره پیگیری ثبت و به مسئول مربوط ارجاع شد')),
                  );
                },
                child: const Text('ارسال درخواست'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResolveAdminRequestDialog(BuildContext context,
      DisciplineCommProvider provider, AuthProvider auth, AdminRequestModel req) {
    AdminRequestStatus status = AdminRequestStatus.completed;
    final noteCtrl = TextEditingController(text: 'گواهی آماده تحویل در دفتر یا دریافت دیجیتال است.');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('رسیدگی به درخواست ${req.trackingNumber}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<AdminRequestStatus>(
                  value: status,
                  decoration: const InputDecoration(labelText: 'وضعیت نهایی'),
                  items: const [
                    DropdownMenuItem(value: AdminRequestStatus.inReview, child: Text('در حال بررسی')),
                    DropdownMenuItem(value: AdminRequestStatus.completed, child: Text('تأیید و انجام‌شده')),
                    DropdownMenuItem(value: AdminRequestStatus.rejected, child: Text('ردشده')),
                  ],
                  onChanged: (v) => setStateDialog(() => status = v ?? status),
                ),
                const SizedBox(height: 10),
                TextField(controller: noteCtrl, maxLines: 2, decoration: const InputDecoration(labelText: 'پاسخ رسمی')),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  provider.resolveAdminRequest(
                    requestId: req.id,
                    newStatus: status,
                    responseNote: noteCtrl.text.trim(),
                    handlerName: auth.currentUser?.fullName ?? 'معاون اجرایی',
                  );
                  Navigator.pop(ctx);
                },
                child: const Text('ثبت پاسخ'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRequestHistoryDialog(BuildContext context, AdminRequestModel req) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تاریخچه پیگیری ${req.trackingNumber}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: req.historySteps
                .map((s) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle_outline, size: 16, color: AppColors.success),
                          const SizedBox(width: 8),
                          Expanded(child: Text(s, style: const TextStyle(fontSize: 12.5))),
                        ],
                      ),
                    ))
                .toList(),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('بستن')),
          ],
        ),
      ),
    );
  }

  void _showSendMessageDialog(
      BuildContext context, DisciplineCommProvider provider, AuthProvider auth) {
    final subjectCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    String category = 'آموزشی';
    String recipient = 'دفتر مدرسه / معاون اجرایی';

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('ارسال پیام رسمی ساختاریافته', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(labelText: 'دسته‌بندی'),
                  items: ['آموزشی', 'اداری', 'انضباطی', 'مشاوره‌ای']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => category = v ?? category,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: recipient,
                  decoration: const InputDecoration(labelText: 'گیرنده'),
                  items: ['دفتر مدرسه / معاون اجرایی', 'استاد علیرضا تقوی (دبیر فیزیک)', 'دکتر اکبری (مشاور)']
                      .map((r) => DropdownMenuItem(value: r, child: Text(r, style: const TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (v) => recipient = v ?? recipient,
                ),
                const SizedBox(height: 10),
                TextField(controller: subjectCtrl, decoration: const InputDecoration(labelText: 'موضوع پیام')),
                const SizedBox(height: 10),
                TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'متن پیام')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (subjectCtrl.text.trim().isEmpty || bodyCtrl.text.trim().isEmpty) return;
                provider.sendOfficialMessage(
                  category: category,
                  subject: subjectCtrl.text.trim(),
                  recipientRole: recipient,
                  body: bodyCtrl.text.trim(),
                  senderName: auth.currentUser?.fullName ?? 'کاربر',
                );
                Navigator.pop(ctx);
              },
              child: const Text('ارسال با کد پیگیری'),
            ),
          ],
        ),
      ),
    );
  }

  void _showReplyMessageDialog(BuildContext context,
      DisciplineCommProvider provider, AuthProvider auth, OfficialMessageModel msg) {
    final replyCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('پاسخ به پیام ${msg.trackingCode}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: replyCtrl,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'متن پاسخ رسمی'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (replyCtrl.text.trim().isEmpty) return;
                provider.replyOfficialMessage(
                  messageId: msg.id,
                  replyText: replyCtrl.text.trim(),
                  replierName: auth.currentUser?.fullName ?? 'کادر مدرسه',
                );
                Navigator.pop(ctx);
              },
              child: const Text('ثبت پاسخ'),
            ),
          ],
        ),
      ),
    );
  }
}
