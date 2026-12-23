import 'package:flutter/material.dart';
import '../../data/models/attendance_model.dart';

class ClassSessionInfo {
  final String id;
  final String className;
  final String subjectName;
  final String teacherName;
  final String sessionTime;
  final String date;
  final bool isSubmitted;

  const ClassSessionInfo({
    required this.id,
    required this.className,
    required this.subjectName,
    required this.teacherName,
    required this.sessionTime,
    required this.date,
    this.isSubmitted = false,
  });

  ClassSessionInfo copyWith({bool? isSubmitted}) {
    return ClassSessionInfo(
      id: id,
      className: className,
      subjectName: subjectName,
      teacherName: teacherName,
      sessionTime: sessionTime,
      date: date,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }
}

class AttendanceProvider extends ChangeNotifier {
  final List<ClassSessionInfo> _sessions = [
    const ClassSessionInfo(
      id: 'ses_01',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲ (یازدهم تجربی)',
      teacherName: 'استاد علیرضا تقوی',
      sessionTime: 'زنگ اول (۰۸:۰۰ - ۰۹:۳۰)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      isSubmitted: true,
    ),
    const ClassSessionInfo(
      id: 'ses_02',
      className: 'کلاس ۳۰۲',
      subjectName: 'فیزیک ۳ (دوازدهم ریاضی)',
      teacherName: 'استاد علیرضا تقوی',
      sessionTime: 'زنگ دوم (۱۰:۰۰ - ۱۱:۳۰)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      isSubmitted: false,
    ),
    const ClassSessionInfo(
      id: 'ses_03',
      className: 'کلاس ۱۰۱',
      subjectName: 'زیست‌شناسی ۱ (دهم تجربی)',
      teacherName: 'دکتر حسنی',
      sessionTime: 'زنگ دوم (۱۰:۰۰ - ۱۱:۳۰)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      isSubmitted: false,
    ),
  ];

  final List<AttendanceRecord> _records = [
    // Class 201 today (Submitted)
    const AttendanceRecord(
      id: 'att_01',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲ (یازدهم تجربی)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTime: 'زنگ اول (۰۸:۰۰ - ۰۹:۳۰)',
      status: AttendanceStatus.present,
      recordedBy: 'استاد علیرضا تقوی',
      recordedAt: '۰۸:۰۵',
    ),
    const AttendanceRecord(
      id: 'att_02',
      studentId: 'stu_02',
      studentName: 'محمدامین کاوه',
      studentCode: '۴۰۵۱۱۰۲',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲ (یازدهم تجربی)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTime: 'زنگ اول (۰۸:۰۰ - ۰۹:۳۰)',
      status: AttendanceStatus.late,
      recordedBy: 'استاد علیرضا تقوی',
      recordedAt: '۰۸:۱۸',
      note: 'ورود با ۱۸ دقیقه تأخیر (ترافیک مسیر)',
      parentNotified: true,
    ),
    const AttendanceRecord(
      id: 'att_03',
      studentId: 'stu_03',
      studentName: 'پارسا محمدی',
      studentCode: '۴۰۵۱۱۰۳',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲ (یازدهم تجربی)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTime: 'زنگ اول (۰۸:۰۰ - ۰۹:۳۰)',
      status: AttendanceStatus.unexcusedAbsent,
      recordedBy: 'استاد علیرضا تقوی',
      recordedAt: '۰۸:۰۵',
      note: 'عدم حضور در زنگ اول',
      parentNotified: true,
    ),

    // Class 302 today (Draft / Not yet submitted)
    const AttendanceRecord(
      id: 'att_04',
      studentId: 'stu_04',
      studentName: 'علی‌اکبر اکبری',
      studentCode: '۴۰۵۱۲۰۱',
      className: 'کلاس ۳۰۲',
      subjectName: 'فیزیک ۳ (دوازدهم ریاضی)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTime: 'زنگ دوم (۱۰:۰۰ - ۱۱:۳۰)',
      status: AttendanceStatus.present,
      recordedBy: 'استاد علیرضا تقوی',
      recordedAt: 'در حال ثبت',
    ),

    // Class 101 today
    const AttendanceRecord(
      id: 'att_05',
      studentId: 'stu_05',
      studentName: 'سپهر فرهادی',
      studentCode: '۴۰۵۱۰۱۴',
      className: 'کلاس ۱۰۱',
      subjectName: 'زیست‌شناسی ۱ (دهم تجربی)',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTime: 'زنگ دوم (۱۰:۰۰ - ۱۱:۳۰)',
      status: AttendanceStatus.present,
      recordedBy: 'دکتر حسنی',
      recordedAt: 'در حال ثبت',
    ),

    // Previous days records for Amirali Rezaei (Student / Parent calendar view)
    const AttendanceRecord(
      id: 'att_06',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'شیمی ۲',
      date: 'سه‌شنبه ۳ آبان ۱۴۰۵',
      sessionTime: 'کل روز',
      status: AttendanceStatus.excusedAbsent,
      recordedBy: 'استاد کریمی',
      recordedAt: '۰۸:۱۰',
      note: 'بیماری سرماخوردگی - موجه با گواهی پزشک',
      parentNotified: true,
      editLogs: [
        AttendanceEditLog(
          editedAt: 'چهارشنبه ۴ آبان - ۰۹:۱۵',
          editedBy: 'حاج حسین کاظمی (مسئول انضباطی)',
          previousStatus: AttendanceStatus.unexcusedAbsent,
          newStatus: AttendanceStatus.excusedAbsent,
          reason: 'تأیید گواهی پزشکی ارسال‌شده توسط ولی دانش‌آموز',
        ),
      ],
    ),
    const AttendanceRecord(
      id: 'att_07',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'ریاضی ۲',
      date: 'دوشنبه ۲ آبان ۱۴۰۵',
      sessionTime: 'زنگ اول (۰۸:۰۰ - ۰۹:۳۰)',
      status: AttendanceStatus.late,
      recordedBy: 'استاد شریفی',
      recordedAt: '۰۸:۱۲',
      note: 'ورود ساعت ۰۸:۱۲',
      parentNotified: true,
    ),
    const AttendanceRecord(
      id: 'att_08',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'زیست‌شناسی ۲',
      date: 'یکشنبه ۱ آبان ۱۴۰۵',
      sessionTime: 'زنگ سوم (۱۲:۰۰ - ۱۳:۳۰)',
      status: AttendanceStatus.unexcusedAbsent,
      recordedBy: 'دکتر حسنی',
      recordedAt: '۱۲:۰۸',
      note: 'غیبت در زنگ سوم (خروج یا عدم حضور)',
      parentNotified: true,
    ),
  ];

  final List<AbsenceJustificationRequest> _justifications = [
    const AbsenceJustificationRequest(
      id: 'just_01',
      attendanceRecordId: 'att_03',
      studentId: 'stu_03',
      studentName: 'پارسا محمدی',
      className: 'کلاس ۲۰۱',
      absenceDate: 'شنبه ۷ آبان ۱۴۰۵',
      sessionTitle: 'فیزیک ۲ - زنگ اول',
      parentName: 'خانم مریم شریفی',
      reasonText: 'مراجعه ضروری به درمانگاه دندانپزشکی از ساعت ۷:۳۰ صبح (مدرک پیوست شد).',
      attachmentName: 'govahi_pezeshki_mohammadi.jpg',
      submittedAt: 'امروز ساعت ۰۹:۴۰',
      status: JustificationStatus.pending,
    ),
    const AbsenceJustificationRequest(
      id: 'just_02',
      attendanceRecordId: 'att_06',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      className: 'کلاس ۲۰۱',
      absenceDate: 'سه‌شنبه ۳ آبان ۱۴۰۵',
      sessionTitle: 'کل روز تحصیلی',
      parentName: 'آقای رضا رضایی',
      reasonText: 'سرماخوردگی و تب شدید، استراحت ۲۴ ساعته با تجویز پزشک متخصص.',
      attachmentName: 'medical_note_rezaei.pdf',
      submittedAt: 'چهارشنبه ۴ آبان - ۰۸:۳۰',
      status: JustificationStatus.approved,
      reviewedBy: 'حاج حسین کاظمی (مسئول انضباطی)',
      reviewNote: 'گواهی پزشک معتبر بررسی و غیبت به موجه تغییر یافت.',
    ),
  ];

  String _selectedSessionId = 'ses_01';

  List<ClassSessionInfo> get sessions => List.unmodifiable(_sessions);
  String get selectedSessionId => _selectedSessionId;

  ClassSessionInfo get currentSession => _sessions.firstWhere(
        (s) => s.id == _selectedSessionId,
        orElse: () => _sessions.first,
      );

  List<AttendanceRecord> get recordsForSelectedSession {
    final session = currentSession;
    return _records
        .where((r) =>
            r.className == session.className &&
            r.subjectName == session.subjectName &&
            r.date == session.date)
        .toList();
  }

  List<AttendanceRecord> getRecordsForStudent(String studentId) {
    return _records.where((r) => r.studentId == studentId).toList();
  }

  List<AbsenceJustificationRequest> get allJustifications => List.unmodifiable(_justifications);

  List<AbsenceJustificationRequest> getJustificationsForStudent(String studentId) {
    return _justifications.where((j) => j.studentId == studentId).toList();
  }

  void selectSession(String sessionId) {
    _selectedSessionId = sessionId;
    notifyListeners();
  }

  /// Mark all students in the active session as present
  void markAllPresent(String actorName) {
    final session = currentSession;
    for (int i = 0; i < _records.length; i++) {
      final r = _records[i];
      if (r.className == session.className &&
          r.subjectName == session.subjectName &&
          r.date == session.date) {
        if (r.status != AttendanceStatus.present) {
          _records[i] = r.copyWith(
            status: AttendanceStatus.present,
            note: 'ثبت گروهی حضور کلاسی',
          );
        }
      }
    }
    notifyListeners();
  }

  /// Update status before final submit (or with mandatory reason if already submitted!)
  void updateAttendanceStatus({
    required String recordId,
    required AttendanceStatus newStatus,
    required String actorName,
    String? reason,
  }) {
    final idx = _records.indexWhere((r) => r.id == recordId);
    if (idx == -1) return;

    final current = _records[idx];
    if (current.status == newStatus && (reason == null || reason.isEmpty)) return;

    final session = _sessions.firstWhere(
      (s) => s.className == current.className && s.subjectName == current.subjectName,
      orElse: () => currentSession,
    );

    final updatedLogs = List<AttendanceEditLog>.from(current.editLogs);
    if (session.isSubmitted || (reason != null && reason.isNotEmpty)) {
      updatedLogs.insert(
        0,
        AttendanceEditLog(
          editedAt: 'شنبه ۷ آبان ۱۴۰۵ - الان',
          editedBy: actorName,
          previousStatus: current.status,
          newStatus: newStatus,
          reason: (reason != null && reason.trim().isNotEmpty)
              ? reason.trim()
              : 'ویرایش وضعیت در کارتابل',
        ),
      );
    }

    final shouldNotifyParent = newStatus == AttendanceStatus.unexcusedAbsent ||
        newStatus == AttendanceStatus.late ||
        newStatus == AttendanceStatus.earlyLeave;

    _records[idx] = current.copyWith(
      status: newStatus,
      note: reason != null && reason.isNotEmpty ? reason : current.note,
      parentNotified: shouldNotifyParent ? true : current.parentNotified,
      editLogs: updatedLogs,
    );
    notifyListeners();
  }

  /// Finalize & submit the class session attendance
  void submitCurrentSession() {
    final idx = _sessions.indexWhere((s) => s.id == _selectedSessionId);
    if (idx == -1) return;
    _sessions[idx] = _sessions[idx].copyWith(isSubmitted: true);
    notifyListeners();
  }

  /// Parent submits an absence justification request
  void submitJustificationRequest({
    required String attendanceRecordId,
    required String studentId,
    required String studentName,
    required String className,
    required String absenceDate,
    required String sessionTitle,
    required String parentName,
    required String reasonText,
    String? attachmentName,
  }) {
    final req = AbsenceJustificationRequest(
      id: 'just_${DateTime.now().millisecondsSinceEpoch}',
      attendanceRecordId: attendanceRecordId,
      studentId: studentId,
      studentName: studentName,
      className: className,
      absenceDate: absenceDate,
      sessionTitle: sessionTitle,
      parentName: parentName,
      reasonText: reasonText,
      attachmentName: attachmentName ?? 'medical_certificate.pdf',
      submittedAt: 'امروز - الان',
      status: JustificationStatus.pending,
    );

    _justifications.insert(0, req);
    notifyListeners();
  }

  /// Staff approves or rejects an absence justification request
  void reviewJustificationRequest({
    required String requestId,
    required bool approve,
    required String reviewerName,
    required String reviewNote,
  }) {
    final idx = _justifications.indexWhere((j) => j.id == requestId);
    if (idx == -1) return;

    final req = _justifications[idx];
    _justifications[idx] = req.copyWith(
      status: approve ? JustificationStatus.approved : JustificationStatus.rejected,
      reviewedBy: reviewerName,
      reviewNote: reviewNote,
    );

    // If approved, automatically update the corresponding attendance record to excusedAbsent with audit log
    if (approve) {
      final recIdx = _records.indexWhere((r) => r.id == req.attendanceRecordId);
      if (recIdx != -1) {
        final rec = _records[recIdx];
        final updatedLogs = [
          AttendanceEditLog(
            editedAt: 'شنبه ۷ آبان ۱۴۰۵ - الان',
            editedBy: reviewerName,
            previousStatus: rec.status,
            newStatus: AttendanceStatus.excusedAbsent,
            reason: 'تأیید درخواست توجیه والد: $reviewNote',
          ),
          ...rec.editLogs,
        ];
        _records[recIdx] = rec.copyWith(
          status: AttendanceStatus.excusedAbsent,
          note: 'توجیه شده با تأیید $reviewerName',
          editLogs: updatedLogs,
        );
      }
    }

    notifyListeners();
  }
}
