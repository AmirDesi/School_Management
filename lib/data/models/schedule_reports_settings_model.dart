import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class TimetableSlotModel {
  final String id;
  final String dayOfWeek; // شنبه تا چهارشنبه
  final String timeSlot; // ۰۸:۰۰ - ۰۹:۳۰
  final String className;
  final String subjectName;
  final String teacherName;
  final String room;
  final bool isTemporaryChange;
  final String? changeNote;

  const TimetableSlotModel({
    required this.id,
    required this.dayOfWeek,
    required this.timeSlot,
    required this.className,
    required this.subjectName,
    required this.teacherName,
    required this.room,
    this.isTemporaryChange = false,
    this.changeNote,
  });

  TimetableSlotModel copyWith({
    String? subjectName,
    String? teacherName,
    String? room,
    bool? isTemporaryChange,
    String? changeNote,
  }) {
    return TimetableSlotModel(
      id: id,
      dayOfWeek: dayOfWeek,
      timeSlot: timeSlot,
      className: className,
      subjectName: subjectName ?? this.subjectName,
      teacherName: teacherName ?? this.teacherName,
      room: room ?? this.room,
      isTemporaryChange: isTemporaryChange ?? this.isTemporaryChange,
      changeNote: changeNote ?? this.changeNote,
    );
  }
}

enum SchoolEventCategory {
  exam('exam', 'امتحان', AppColors.danger),
  meeting('meeting', 'جلسه اولیا / شورا', AppColors.primary),
  scientific('scientific', 'فعالیت علمی / اردو', AppColors.success),
  holiday('holiday', 'تعطیلی رسمی', AppColors.warning);

  final String code;
  final String label;
  final Color color;

  const SchoolEventCategory(this.code, this.label, this.color);
}

class SchoolEventModel {
  final String id;
  final String title;
  final String date;
  final String time;
  final SchoolEventCategory category;
  final String targetAudience;

  const SchoolEventModel({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.category,
    required this.targetAudience,
  });
}

class FacilityBookingModel {
  final String id;
  final String facilityName; // آزمایشگاه فیزیک، آزمایشگاه زیست، سالن کنفرانس، سایت رایانه
  final String date;
  final String timeSlot;
  final String bookedBy;
  final String purpose;

  const FacilityBookingModel({
    required this.id,
    required this.facilityName,
    required this.date,
    required this.timeSlot,
    required this.bookedBy,
    required this.purpose,
  });
}

class SystemAuditLogModel {
  final String id;
  final String timestamp;
  final String actorName;
  final String actorRole;
  final String action;
  final String entity;
  final bool isSensitive;

  const SystemAuditLogModel({
    required this.id,
    required this.timestamp,
    required this.actorName,
    required this.actorRole,
    required this.action,
    required this.entity,
    this.isSensitive = false,
  });
}

class ExportLogModel {
  final String id;
  final String reportTitle;
  final String format; // PDF / Excel
  final String exportedBy;
  final String exportedAt;
  final String filterSummary;

  const ExportLogModel({
    required this.id,
    required this.reportTitle,
    required this.format,
    required this.exportedBy,
    required this.exportedAt,
    required this.filterSummary,
  });
}

class AcademicYearModel {
  final String id;
  final String title;
  final String startDate;
  final String endDate;
  final bool isActive;

  const AcademicYearModel({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    this.isActive = false,
  });

  AcademicYearModel copyWith({bool? isActive}) {
    return AcademicYearModel(
      id: id,
      title: title,
      startDate: startDate,
      endDate: endDate,
      isActive: isActive ?? this.isActive,
    );
  }
}

class SchoolClassConfigModel {
  final String id;
  final String grade;
  final String field;
  final String className;
  final int capacity;
  final int enrolledCount;
  final String advisorName;

  const SchoolClassConfigModel({
    required this.id,
    required this.grade,
    required this.field,
    required this.className,
    required this.capacity,
    required this.enrolledCount,
    required this.advisorName,
  });
}

class NotificationPolicyModel {
  final String id;
  final String eventName;
  final String recipients;
  final String priority;
  final bool smsEnabled;
  final bool inAppEnabled;

  const NotificationPolicyModel({
    required this.id,
    required this.eventName,
    required this.recipients,
    required this.priority,
    this.smsEnabled = true,
    this.inAppEnabled = true,
  });

  NotificationPolicyModel copyWith({bool? smsEnabled, bool? inAppEnabled}) {
    return NotificationPolicyModel(
      id: id,
      eventName: eventName,
      recipients: recipients,
      priority: priority,
      smsEnabled: smsEnabled ?? this.smsEnabled,
      inAppEnabled: inAppEnabled ?? this.inAppEnabled,
    );
  }
}
