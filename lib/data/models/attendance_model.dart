import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum AttendanceStatus {
  present('present', 'حاضر', AppColors.success, Icons.check_circle_rounded),
  late('late', 'تأخیر در ورود', AppColors.warning, Icons.access_time_filled_rounded),
  excusedAbsent('excused_absent', 'غیبت موجه', AppColors.info, Icons.assignment_turned_in_rounded),
  unexcusedAbsent('unexcused_absent', 'غیبت غیرموجه', AppColors.danger, Icons.cancel_rounded),
  earlyLeave('early_leave', 'خروج زودهنگام', Color(0xFF9333EA), Icons.exit_to_app_rounded);

  final String code;
  final String label;
  final Color color;
  final IconData icon;

  const AttendanceStatus(this.code, this.label, this.color, this.icon);
}

enum JustificationStatus {
  pending('pending', 'در انتظار بررسی', AppColors.warning),
  approved('approved', 'تأیید و موجه شده', AppColors.success),
  rejected('rejected', 'رد شده', AppColors.danger);

  final String code;
  final String label;
  final Color color;

  const JustificationStatus(this.code, this.label, this.color);
}

class AttendanceEditLog {
  final String editedAt;
  final String editedBy;
  final AttendanceStatus previousStatus;
  final AttendanceStatus newStatus;
  final String reason;

  const AttendanceEditLog({
    required this.editedAt,
    required this.editedBy,
    required this.previousStatus,
    required this.newStatus,
    required this.reason,
  });
}

class AttendanceRecord {
  final String id;
  final String studentId;
  final String studentName;
  final String studentCode;
  final String className;
  final String subjectName;
  final String date; // تاریخ شمسی جلسه
  final String sessionTime; // زنگ اول ۰۸:۰۰ - ۰۹:۳۰
  final AttendanceStatus status;
  final String recordedBy;
  final String recordedAt;
  final String? note;
  final bool parentNotified;
  final List<AttendanceEditLog> editLogs;

  const AttendanceRecord({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.studentCode,
    required this.className,
    required this.subjectName,
    required this.date,
    required this.sessionTime,
    required this.status,
    required this.recordedBy,
    required this.recordedAt,
    this.note,
    this.parentNotified = false,
    this.editLogs = const [],
  });

  AttendanceRecord copyWith({
    AttendanceStatus? status,
    String? note,
    bool? parentNotified,
    List<AttendanceEditLog>? editLogs,
  }) {
    return AttendanceRecord(
      id: id,
      studentId: studentId,
      studentName: studentName,
      studentCode: studentCode,
      className: className,
      subjectName: subjectName,
      date: date,
      sessionTime: sessionTime,
      status: status ?? this.status,
      recordedBy: recordedBy,
      recordedAt: recordedAt,
      note: note ?? this.note,
      parentNotified: parentNotified ?? this.parentNotified,
      editLogs: editLogs ?? this.editLogs,
    );
  }
}

class AbsenceJustificationRequest {
  final String id;
  final String attendanceRecordId;
  final String studentId;
  final String studentName;
  final String className;
  final String absenceDate;
  final String sessionTitle;
  final String parentName;
  final String reasonText;
  final String? attachmentName;
  final String submittedAt;
  final JustificationStatus status;
  final String? reviewedBy;
  final String? reviewNote;

  const AbsenceJustificationRequest({
    required this.id,
    required this.attendanceRecordId,
    required this.studentId,
    required this.studentName,
    required this.className,
    required this.absenceDate,
    required this.sessionTitle,
    required this.parentName,
    required this.reasonText,
    this.attachmentName,
    required this.submittedAt,
    this.status = JustificationStatus.pending,
    this.reviewedBy,
    this.reviewNote,
  });

  AbsenceJustificationRequest copyWith({
    JustificationStatus? status,
    String? reviewedBy,
    String? reviewNote,
  }) {
    return AbsenceJustificationRequest(
      id: id,
      attendanceRecordId: attendanceRecordId,
      studentId: studentId,
      studentName: studentName,
      className: className,
      absenceDate: absenceDate,
      sessionTitle: sessionTitle,
      parentName: parentName,
      reasonText: reasonText,
      attachmentName: attachmentName,
      submittedAt: submittedAt,
      status: status ?? this.status,
      reviewedBy: reviewedBy ?? this.reviewedBy,
      reviewNote: reviewNote ?? this.reviewNote,
    );
  }
}
