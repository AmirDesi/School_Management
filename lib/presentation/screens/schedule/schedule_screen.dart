import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/schedule_reports_settings_model.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/phase6_provider.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final p6 = context.watch<Phase6Provider>();
    final auth = context.watch<AuthProvider>();
    final role = auth.currentUser?.activeRole ?? UserRoleType.principal;
    final canEdit = role == UserRoleType.principal ||
        role == UserRoleType.eduVice ||
        role == UserRoleType.execVice;
    final canBook = canEdit || role == UserRoleType.teacher;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Header + Tabs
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
                    'برنامه هفتگی، تقویم مدرسه و رزرو امکانات',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'جدول زنگ‌های کلاس با تغییر موقت، تقویم رویدادها و رزرو آزمایشگاه با جلوگیری از تداخل',
                    style: TextStyle(fontSize: 12.5, color: AppColors.lightTextSecondary),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _tabChip('برنامه هفتگی', 0, Icons.schedule_rounded),
                  _tabChip('تقویم رویدادها', 1, Icons.event_note_rounded),
                  _tabChip('رزرو آزمایشگاه و سالن', 2, Icons.science_rounded),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (_selectedTab == 0)
          _buildTimetableTab(context, p6, auth, canEdit, isDark)
        else if (_selectedTab == 1)
          _buildEventsTab(context, p6, canEdit, isDark)
        else
          _buildFacilitiesTab(context, p6, auth, canBook, isDark),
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

  Widget _buildTimetableTab(
    BuildContext context,
    Phase6Provider p6,
    AuthProvider auth,
    bool canEdit,
    bool isDark,
  ) {
    final slots = p6.filteredSlots;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Class & Day Selector
        Container(
          padding: const EdgeInsets.all(16),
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
                children: [
                  SizedBox(
                    width: 190,
                    child: DropdownButtonFormField<String>(
                      value: p6.selectedTimetableClass,
                      decoration: const InputDecoration(labelText: 'انتخاب کلاس', isDense: true),
                      items: p6.availableClasses
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => p6.setTimetableFilter(className: v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: p6.weekDays.map((day) {
                  final selected = p6.selectedDay == day;
                  return ChoiceChip(
                    label: Text(day, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: selected ? Colors.white : null)),
                    selected: selected,
                    selectedColor: AppColors.primary,
                    onSelected: (_) => p6.setTimetableFilter(day: day),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        if (slots.isEmpty)
          Container(
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text('برای این روز در کلاس انتخاب‌شده زنگی ثبت نشده است.', style: TextStyle(color: AppColors.lightTextMuted)),
            ),
          )
        else
          ...slots.map((slot) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: slot.isTemporaryChange
                      ? AppColors.warning
                      : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  width: slot.isTemporaryChange ? 1.5 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              slot.timeSlot,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(slot.subjectName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                                  if (slot.isTemporaryChange) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.warning.withOpacity(0.14),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text('تغییر موقت',
                                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.warning)),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text('${slot.teacherName} • محل: ${slot.room}',
                                  style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary)),
                            ],
                          ),
                        ],
                      ),
                      if (canEdit)
                        OutlinedButton.icon(
                          onPressed: () => _showTempChangeDialog(context, p6, auth, slot),
                          icon: const Icon(Icons.edit_calendar_rounded, size: 16),
                          label: const Text('تغییر موقت برنامه', style: TextStyle(fontSize: 12)),
                        ),
                    ],
                  ),
                  if (slot.changeNote != null) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline_rounded, size: 16, color: AppColors.warning),
                          const SizedBox(width: 8),
                          Expanded(child: Text(slot.changeNote!, style: const TextStyle(fontSize: 11.5, color: AppColors.warning, fontWeight: FontWeight.w600))),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildEventsTab(
      BuildContext context, Phase6Provider p6, bool canEdit, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (canEdit)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: () => _showAddEventDialog(context, p6),
                icon: const Icon(Icons.add_alert_rounded, size: 17),
                label: const Text('افزودن رویداد به تقویم'),
              ),
            ),
          ),
        ...p6.events.map((ev) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ev.category.color.withOpacity(0.35)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ev.category.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.event_rounded, color: ev.category.color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(ev.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: ev.category.color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(ev.category.label,
                                style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: ev.category.color)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${ev.date} • ساعت ${ev.time} • مخاطبان: ${ev.targetAudience}',
                        style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildFacilitiesTab(
    BuildContext context,
    Phase6Provider p6,
    AuthProvider auth,
    bool canBook,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (canBook)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              children: [
                const Text('رزرو آزمایشگاه‌ها و سالن‌ها (با کنترل تداخل زمانی)',
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () => _showBookFacilityDialog(context, p6, auth),
                  icon: const Icon(Icons.bookmark_add_rounded, size: 17),
                  label: const Text('رزرو جدید'),
                ),
              ],
            ),
          ),
        ...p6.bookings.map((bk) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.science_rounded, color: AppColors.info, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${bk.facilityName} — ${bk.purpose}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                      const SizedBox(height: 4),
                      Text(
                        '${bk.date} • ساعت ${bk.timeSlot} • رزروکننده: ${bk.bookedBy}',
                        style: const TextStyle(fontSize: 12, color: AppColors.lightTextSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  void _showTempChangeDialog(BuildContext context, Phase6Provider p6,
      AuthProvider auth, TimetableSlotModel slot) {
    final subjCtrl = TextEditingController(text: slot.subjectName);
    final teacherCtrl = TextEditingController(text: slot.teacherName);
    final roomCtrl = TextEditingController(text: slot.room);
    final noteCtrl = TextEditingController();
    String? errMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('تغییر موقت زنگ ${slot.timeSlot} (${slot.dayOfWeek})',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: subjCtrl, decoration: const InputDecoration(labelText: 'درس')),
                  const SizedBox(height: 8),
                  TextField(controller: teacherCtrl, decoration: const InputDecoration(labelText: 'دبیر')),
                  const SizedBox(height: 8),
                  TextField(controller: roomCtrl, decoration: const InputDecoration(labelText: 'محل برگزاری')),
                  const SizedBox(height: 8),
                  TextField(controller: noteCtrl, decoration: const InputDecoration(labelText: 'علت تغییر موقت (ارسال به کلاس و والدین)')),
                  if (errMsg != null) ...[
                    const SizedBox(height: 10),
                    Text(errMsg!, style: const TextStyle(color: AppColors.danger, fontSize: 12)),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  final err = p6.applyTemporarySlotChange(
                    slotId: slot.id,
                    newSubject: subjCtrl.text.trim(),
                    newTeacher: teacherCtrl.text.trim(),
                    newRoom: roomCtrl.text.trim(),
                    note: noteCtrl.text.trim().isEmpty ? 'تغییر موقت کلاسی' : noteCtrl.text.trim(),
                    actorName: auth.currentUser?.fullName ?? 'معاون آموزشی',
                  );
                  if (err != null) {
                    setStateDialog(() => errMsg = err);
                    return;
                  }
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تغییر موقت ثبت و اعلان برای دانش‌آموزان و اولیا ارسال شد')),
                  );
                },
                child: const Text('ثبت تغییر'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddEventDialog(BuildContext context, Phase6Provider p6) {
    final titleCtrl = TextEditingController();
    final dateCtrl = TextEditingController(text: 'چهارشنبه ۱۸ آبان ۱۴۰۵');
    final timeCtrl = TextEditingController(text: '۱۰:۰۰');
    SchoolEventCategory cat = SchoolEventCategory.meeting;

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('افزودن رویداد به تقویم مدرسه', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'عنوان رویداد')),
              const SizedBox(height: 8),
              DropdownButtonFormField<SchoolEventCategory>(
                value: cat,
                decoration: const InputDecoration(labelText: 'نوع رویداد'),
                items: SchoolEventCategory.values
                    .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                    .toList(),
                onChanged: (v) => cat = v ?? cat,
              ),
              const SizedBox(height: 8),
              TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: 'تاریخ')),
              const SizedBox(height: 8),
              TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: 'ساعت')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty) return;
                p6.addSchoolEvent(
                  title: titleCtrl.text.trim(),
                  date: dateCtrl.text.trim(),
                  time: timeCtrl.text.trim(),
                  category: cat,
                  targetAudience: 'همه مدرسه',
                );
                Navigator.pop(ctx);
              },
              child: const Text('ثبت رویداد'),
            ),
          ],
        ),
      ),
    );
  }

  void _showBookFacilityDialog(
      BuildContext context, Phase6Provider p6, AuthProvider auth) {
    String facility = 'آزمایشگاه فیزیک';
    final dateCtrl = TextEditingController(text: 'شنبه ۷ آبان ۱۴۰۵');
    final timeCtrl = TextEditingController(text: '۱۲:۰۰ - ۱۳:۳۰');
    final purposeCtrl = TextEditingController();
    String? errMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('رزرو آزمایشگاه یا سالن', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    value: facility,
                    decoration: const InputDecoration(labelText: 'مکان مورد نظر'),
                    items: ['آزمایشگاه فیزیک', 'آزمایشگاه زیست', 'سالن کنفرانس مدرسه', 'سایت رایانه']
                        .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                        .toList(),
                    onChanged: (v) => setStateDialog(() => facility = v ?? facility),
                  ),
                  const SizedBox(height: 8),
                  TextField(controller: dateCtrl, decoration: const InputDecoration(labelText: 'تاریخ')),
                  const SizedBox(height: 8),
                  TextField(controller: timeCtrl, decoration: const InputDecoration(labelText: 'بازه زمانی')),
                  const SizedBox(height: 8),
                  TextField(controller: purposeCtrl, decoration: const InputDecoration(labelText: 'موضوع استفاده')),
                  if (errMsg != null) ...[
                    const SizedBox(height: 10),
                    Text(errMsg!, style: const TextStyle(color: AppColors.danger, fontSize: 12)),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('انصراف')),
              ElevatedButton(
                onPressed: () {
                  final err = p6.bookFacility(
                    facilityName: facility,
                    date: dateCtrl.text.trim(),
                    timeSlot: timeCtrl.text.trim(),
                    bookedBy: auth.currentUser?.fullName ?? 'دبیر',
                    purpose: purposeCtrl.text.trim().isEmpty ? 'جلسه آموزشی' : purposeCtrl.text.trim(),
                  );
                  if (err != null) {
                    setStateDialog(() => errMsg = err);
                    return;
                  }
                  Navigator.pop(ctx);
                },
                child: const Text('ثبت رزرو'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
