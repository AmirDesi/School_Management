import 'package:flutter/material.dart';
import '../../data/models/schedule_reports_settings_model.dart';

class SchoolOperationsProvider extends ChangeNotifier {
  // ==================== TIMETABLE & CALENDAR ====================
  String _selectedTimetableClass = 'کلاس ۲۰۱';
  String _selectedDay = 'شنبه';

  String get selectedTimetableClass => _selectedTimetableClass;
  String get selectedDay => _selectedDay;

  final List<String> weekDays = ['شنبه', 'یکشنبه', 'دوشنبه', 'سه‌شنبه', 'چهارشنبه'];
  final List<String> availableClasses = ['کلاس ۲۰۱', 'کلاس ۱۰۱', 'کلاس ۳۰۲'];

  final List<TimetableSlotModel> _slots = [
    const TimetableSlotModel(
      id: 'tt_01',
      dayOfWeek: 'شنبه',
      timeSlot: '۰۸:۰۰ - ۰۹:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲',
      teacherName: 'استاد علیرضا تقوی',
      room: 'اتاق ۲۰۱',
    ),
    const TimetableSlotModel(
      id: 'tt_02',
      dayOfWeek: 'شنبه',
      timeSlot: '۱۰:۰۰ - ۱۱:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'زیست‌شناسی ۲',
      teacherName: 'دکتر حسنی',
      room: 'اتاق ۲۰۱',
    ),
    const TimetableSlotModel(
      id: 'tt_03',
      dayOfWeek: 'شنبه',
      timeSlot: '۱۲:۰۰ - ۱۳:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'شیمی ۲',
      teacherName: 'استاد کریمی',
      room: 'آزمایشگاه مرکزی',
      isTemporaryChange: true,
      changeNote: 'جابه‌جایی موقت محل برگزاری به آزمایشگاه برای انجام تیتراسیون',
    ),
    const TimetableSlotModel(
      id: 'tt_04',
      dayOfWeek: 'یکشنبه',
      timeSlot: '۰۸:۰۰ - ۰۹:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'ریاضی ۲',
      teacherName: 'استاد شریفی',
      room: 'اتاق ۲۰۱',
    ),
    const TimetableSlotModel(
      id: 'tt_05',
      dayOfWeek: 'یکشنبه',
      timeSlot: '۱۰:۰۰ - ۱۱:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'ادبیات فارسی ۲',
      teacherName: 'استاد رضوانی',
      room: 'اتاق ۲۰۱',
    ),
    const TimetableSlotModel(
      id: 'tt_06',
      dayOfWeek: 'دوشنبه',
      timeSlot: '۰۸:۰۰ - ۰۹:۳۰',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲',
      teacherName: 'استاد علیرضا تقوی',
      room: 'اتاق ۲۰۱',
    ),
    const TimetableSlotModel(
      id: 'tt_07',
      dayOfWeek: 'شنبه',
      timeSlot: '۱۰:۰۰ - ۱۱:۳۰',
      className: 'کلاس ۳۰۲',
      subjectName: 'فیزیک ۳',
      teacherName: 'استاد علیرضا تقوی',
      room: 'اتاق ۳۰۲',
    ),
    const TimetableSlotModel(
      id: 'tt_08',
      dayOfWeek: 'شنبه',
      timeSlot: '۰۸:۰۰ - ۰۹:۳۰',
      className: 'کلاس ۱۰۱',
      subjectName: 'زیست‌شناسی ۱',
      teacherName: 'دکتر حسنی',
      room: 'اتاق ۱۰۱',
    ),
  ];

  final List<SchoolEventModel> _events = [
    const SchoolEventModel(
      id: 'ev_01',
      title: 'جلسه هم‌اندیشی اولیا و مربیان پایه یازدهم',
      date: 'سه‌شنبه ۱۰ آبان ۱۴۰۵',
      time: '۱۵:۳۰',
      category: SchoolEventCategory.meeting,
      targetAudience: 'اولیا و دبیران پایه یازدهم',
    ),
    const SchoolEventModel(
      id: 'ev_02',
      title: 'اردوی علمی پژوهش‌سرای خوارزمی',
      date: 'دوشنبه ۹ آبان ۱۴۰۵',
      time: '۰۸:۰۰ - ۱۳:۰۰',
      category: SchoolEventCategory.scientific,
      targetAudience: 'پایه دهم و یازدهم',
    ),
    const SchoolEventModel(
      id: 'ev_03',
      title: 'آزمون میان‌ترم هماهنگ شیمی ۲',
      date: 'سه‌شنبه ۱۰ آبان ۱۴۰۵',
      time: '۰۸:۳۰',
      category: SchoolEventCategory.exam,
      targetAudience: 'کلاس ۲۰۱ و ۲۰۲',
    ),
    const SchoolEventModel(
      id: 'ev_04',
      title: 'تعطیلی رسمی مناسبتی',
      date: 'پنج‌شنبه ۱۹ آبان ۱۴۰۵',
      time: 'تمام روز',
      category: SchoolEventCategory.holiday,
      targetAudience: 'کل مدرسه',
    ),
  ];

  final List<FacilityBookingModel> _bookings = [
    const FacilityBookingModel(
      id: 'bk_01',
      facilityName: 'آزمایشگاه فیزیک',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      timeSlot: '۱۲:۰۰ - ۱۳:۳۰',
      bookedBy: 'استاد علیرضا تقوی',
      purpose: 'آزمایش اندازه‌گیری مقاومت الکتریکی (پایه یازدهم)',
    ),
    const FacilityBookingModel(
      id: 'bk_02',
      facilityName: 'سالن کنفرانس مدرسه',
      date: 'سه‌شنبه ۱۰ آبان ۱۴۰۵',
      timeSlot: '۱۵:۰۰ - ۱۷:۰۰',
      bookedBy: 'دفتر مدیریت',
      purpose: 'نشست مشترک شورای دبیران',
    ),
  ];

  // ==================== REPORTS & AUDIT LOGS ====================
  String _reportAcademicYear = '۱۴۰۴ - ۱۴۰۵';
  String _reportGrade = 'همه پایه‌ها';
  String _reportClass = 'همه کلاس‌ها';

  String get reportAcademicYear => _reportAcademicYear;
  String get reportGrade => _reportGrade;
  String get reportClass => _reportClass;

  final List<SystemAuditLogModel> _auditLogs = [
    const SystemAuditLogModel(
      id: 'aud_01',
      timestamp: 'شنبه ۷ آبان - ۰۹:۱۵',
      actorName: 'دکتر محمدرضا صادقی',
      actorRole: 'مدیر مدرسه',
      action: 'تأیید و انتشار کارنامه‌های میان‌ترم زیست‌شناسی ۲',
      entity: 'نمرات (کلاس ۲۰۱)',
    ),
    const SystemAuditLogModel(
      id: 'aud_02',
      timestamp: 'شنبه ۷ آبان - ۰۸:۴۵',
      actorName: 'حاج حسین کاظمی',
      actorRole: 'مسئول انضباطی',
      action: 'اصلاح رکورد حضور به غیبت موجه با دلیل گواهی پزشکی',
      entity: 'حضور و غیاب (امیرعلی رضایی)',
      isSensitive: true,
    ),
    const SystemAuditLogModel(
      id: 'aud_03',
      timestamp: 'چهارشنبه ۴ آبان - ۱۱:۱۰',
      actorName: 'آقای علی حسینی',
      actorRole: 'معاون اجرایی',
      action: 'به‌روزرسانی وضعیت مدارک پرونده ثبت‌نام',
      entity: 'پرونده دانش‌آموز (۴۰۵۱۱۰۱)',
    ),
  ];

  final List<ExportLogModel> _exportLogs = [
    const ExportLogModel(
      id: 'exp_01',
      reportTitle: 'گزارش جامع حضور و غیاب مهرماه ۱۴۰۵',
      format: 'PDF',
      exportedBy: 'دکتر محمدرضا صادقی (مدیر مدرسه)',
      exportedAt: 'پنج‌شنبه ۵ آبان - ۱۴:۲۰',
      filterSummary: 'سال ۱۴۰۴-۱۴۰۵ • همه پایه‌ها',
    ),
  ];

  // ==================== SETTINGS & RBAC ====================
  final List<AcademicYearModel> _academicYears = [
    const AcademicYearModel(
      id: 'ay_01',
      title: '۱۴۰۴ - ۱۴۰۵',
      startDate: '۱ مهر ۱۴۰۴',
      endDate: '۳۱ خرداد ۱۴۰۵',
      isActive: true,
    ),
    const AcademicYearModel(
      id: 'ay_02',
      title: '۱۴۰۳ - ۱۴۰۴',
      startDate: '۱ مهر ۱۴۰۳',
      endDate: '۳۱ خرداد ۱۴۰۴',
      isActive: false,
    ),
  ];

  final List<SchoolClassConfigModel> _classConfigs = [
    const SchoolClassConfigModel(
      id: 'cl_01',
      grade: 'دهم',
      field: 'علوم تجربی',
      className: 'کلاس ۱۰۱',
      capacity: 28,
      enrolledCount: 25,
      advisorName: 'دکتر حسنی',
    ),
    const SchoolClassConfigModel(
      id: 'cl_02',
      grade: 'یازدهم',
      field: 'علوم تجربی',
      className: 'کلاس ۲۰۱',
      capacity: 28,
      enrolledCount: 27,
      advisorName: 'استاد علیرضا تقوی',
    ),
    const SchoolClassConfigModel(
      id: 'cl_03',
      grade: 'دوازدهم',
      field: 'ریاضی و فیزیک',
      className: 'کلاس ۳۰۲',
      capacity: 25,
      enrolledCount: 22,
      advisorName: 'استاد شریفی',
    ),
  ];

  final List<NotificationPolicyModel> _notificationPolicies = [
    const NotificationPolicyModel(
      id: 'np_01',
      eventName: 'ثبت غیبت یا تأخیر دانش‌آموز',
      recipients: 'والد / سرپرست و مسئول انضباطی',
      priority: 'زیاد',
      smsEnabled: true,
      inAppEnabled: true,
    ),
    const NotificationPolicyModel(
      id: 'np_02',
      eventName: 'تغییر موقت برنامه کلاس یا امتحان',
      recipients: 'دانش‌آموزان کلاس و والدین',
      priority: 'زیاد',
      smsEnabled: true,
      inAppEnabled: true,
    ),
    const NotificationPolicyModel(
      id: 'np_03',
      eventName: 'انتشار کارنامه یا نمره جدید',
      recipients: 'دانش‌آموز و والد مجاز',
      priority: 'متوسط',
      smsEnabled: false,
      inAppEnabled: true,
    ),
    const NotificationPolicyModel(
      id: 'np_04',
      eventName: 'پاسخ به درخواست اداری / گواهی',
      recipients: 'ثبت‌کننده درخواست',
      priority: 'متوسط',
      smsEnabled: true,
      inAppEnabled: true,
    ),
    const NotificationPolicyModel(
      id: 'np_05',
      eventName: 'یادآوری مهلت تکلیف',
      recipients: 'دانش‌آموزان کلاس',
      priority: 'کم',
      smsEnabled: false,
      inAppEnabled: true,
    ),
  ];

  bool _mfaForManagers = true;
  bool _restrictTechAccess = true;
  String _lastBackupTime = 'شنبه ۷ آبان ۱۴۰۵ - ۰۳:۰۰ بامداد (رمزنگاری‌شده)';

  // Getters
  List<TimetableSlotModel> get filteredSlots => _slots
      .where((s) =>
          s.className == _selectedTimetableClass && s.dayOfWeek == _selectedDay)
      .toList();

  List<SchoolEventModel> get events => List.unmodifiable(_events);
  List<FacilityBookingModel> get bookings => List.unmodifiable(_bookings);
  List<SystemAuditLogModel> get auditLogs => List.unmodifiable(_auditLogs);
  List<ExportLogModel> get exportLogs => List.unmodifiable(_exportLogs);
  List<AcademicYearModel> get academicYears => List.unmodifiable(_academicYears);
  List<SchoolClassConfigModel> get classConfigs => List.unmodifiable(_classConfigs);
  List<NotificationPolicyModel> get notificationPolicies =>
      List.unmodifiable(_notificationPolicies);

  bool get mfaForManagers => _mfaForManagers;
  bool get restrictTechAccess => _restrictTechAccess;
  String get lastBackupTime => _lastBackupTime;

  // ==================== TIMETABLE ACTIONS ====================
  void setTimetableFilter({String? className, String? day}) {
    if (className != null) _selectedTimetableClass = className;
    if (day != null) _selectedDay = day;
    notifyListeners();
  }

  /// Apply a temporary change with teacher/room conflict detection!
  String? applyTemporarySlotChange({
    required String slotId,
    required String newSubject,
    required String newTeacher,
    required String newRoom,
    required String note,
    required String actorName,
  }) {
    final idx = _slots.indexWhere((s) => s.id == slotId);
    if (idx == -1) return 'زنگ درسی یافت نشد.';

    final current = _slots[idx];
    // Conflict check: is another class already using this teacher or room at the same day & time?
    final hasConflict = _slots.any((s) =>
        s.id != slotId &&
        s.dayOfWeek == current.dayOfWeek &&
        s.timeSlot == current.timeSlot &&
        (s.teacherName == newTeacher || s.room == newRoom));

    if (hasConflict) {
      return 'تداخل زمانی شناسایی شد: دبیر «$newTeacher» یا مکان «$newRoom» در این ساعت در کلاس دیگری برنامه دارد.';
    }

    _slots[idx] = current.copyWith(
      subjectName: newSubject,
      teacherName: newTeacher,
      room: newRoom,
      isTemporaryChange: true,
      changeNote: note,
    );

    _auditLogs.insert(
      0,
      SystemAuditLogModel(
        id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        actorRole: 'کادر آموزشی',
        action: 'ثبت تغییر موقت برنامه ${current.className} (${current.dayOfWeek} ${current.timeSlot})',
        entity: 'برنامه هفتگی',
      ),
    );
    notifyListeners();
    return null;
  }

  void addSchoolEvent({
    required String title,
    required String date,
    required String time,
    required SchoolEventCategory category,
    required String targetAudience,
  }) {
    _events.insert(
      0,
      SchoolEventModel(
        id: 'ev_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        date: date,
        time: time,
        category: category,
        targetAudience: targetAudience,
      ),
    );
    notifyListeners();
  }

  String? bookFacility({
    required String facilityName,
    required String date,
    required String timeSlot,
    required String bookedBy,
    required String purpose,
  }) {
    final conflict = _bookings.any((b) =>
        b.facilityName == facilityName &&
        b.date == date &&
        b.timeSlot == timeSlot);
    if (conflict) {
      return 'امکان رزرو وجود ندارد: «$facilityName» در تاریخ $date ساعت $timeSlot قبلاً رزرو شده است.';
    }

    _bookings.insert(
      0,
      FacilityBookingModel(
        id: 'bk_${DateTime.now().millisecondsSinceEpoch}',
        facilityName: facilityName,
        date: date,
        timeSlot: timeSlot,
        bookedBy: bookedBy,
        purpose: purpose,
      ),
    );
    notifyListeners();
    return null;
  }

  // ==================== REPORTS & EXPORT ACTIONS ====================
  void setReportFilters({String? year, String? grade, String? className}) {
    if (year != null) _reportAcademicYear = year;
    if (grade != null) _reportGrade = grade;
    if (className != null) _reportClass = className;
    notifyListeners();
  }

  void exportReport({
    required String reportTitle,
    required String format,
    required String exporterName,
    required String exporterRole,
  }) {
    final log = ExportLogModel(
      id: 'exp_${DateTime.now().millisecondsSinceEpoch}',
      reportTitle: reportTitle,
      format: format,
      exportedBy: '$exporterName ($exporterRole)',
      exportedAt: 'شنبه ۷ آبان ۱۴۰۵ - هم‌اکنون',
      filterSummary: '$_reportAcademicYear • $_reportGrade • $_reportClass',
    );
    _exportLogs.insert(0, log);

    _auditLogs.insert(
      0,
      SystemAuditLogModel(
        id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: exporterName,
        actorRole: exporterRole,
        action: 'دریافت خروجی $format از «$reportTitle»',
        entity: 'گزارش‌های مدیریتی',
        isSensitive: true,
      ),
    );
    notifyListeners();
  }

  // ==================== SETTINGS ACTIONS ====================
  void setActiveAcademicYear(String yearId, String actorName) {
    for (int i = 0; i < _academicYears.length; i++) {
      _academicYears[i] =
          _academicYears[i].copyWith(isActive: _academicYears[i].id == yearId);
    }
    _auditLogs.insert(
      0,
      SystemAuditLogModel(
        id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        actorRole: 'مدیر مدرسه',
        action: 'تغییر سال تحصیلی فعال سامانه',
        entity: 'تنظیمات کلان',
      ),
    );
    notifyListeners();
  }

  void addClassConfig({
    required String grade,
    required String field,
    required String className,
    required int capacity,
    required String advisorName,
  }) {
    _classConfigs.add(
      SchoolClassConfigModel(
        id: 'cl_${DateTime.now().millisecondsSinceEpoch}',
        grade: grade,
        field: field,
        className: className,
        capacity: capacity,
        enrolledCount: 0,
        advisorName: advisorName,
      ),
    );
    notifyListeners();
  }

  void toggleNotificationPolicy(String id, {bool? sms, bool? inApp}) {
    final idx = _notificationPolicies.indexWhere((p) => p.id == id);
    if (idx == -1) return;
    _notificationPolicies[idx] = _notificationPolicies[idx].copyWith(
      smsEnabled: sms,
      inAppEnabled: inApp,
    );
    notifyListeners();
  }

  void toggleSecuritySettings({bool? mfa, bool? restrictTech}) {
    if (mfa != null) _mfaForManagers = mfa;
    if (restrictTech != null) _restrictTechAccess = restrictTech;
    notifyListeners();
  }

  void triggerEncryptedBackup(String actorName) {
    _lastBackupTime = 'شنبه ۷ آبان ۱۴۰۵ - هم‌اکنون (نسخه پشتیبان رمزنگاری‌شده با موفقیت آزمایش شد)';
    _auditLogs.insert(
      0,
      SystemAuditLogModel(
        id: 'aud_${DateTime.now().millisecondsSinceEpoch}',
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        actorRole: 'مدیر مدرسه',
        action: 'تهیه نسخه پشتیبان رمزنگاری‌شده و آزمون بازیابی',
        entity: 'امنیت و نگهداری داده',
        isSensitive: true,
      ),
    );
    notifyListeners();
  }
}
