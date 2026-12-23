import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

// ==================== DISCIPLINE MODELS ====================

enum DisciplineCaseStatus {
  newCase('new', 'جدید', AppColors.info),
  investigating('investigating', 'در حال بررسی', AppColors.warning),
  needsExplanation('needs_explanation', 'نیازمند توضیح دانش‌آموز/والد', Color(0xFF9333EA)),
  closed('closed', 'مختومه', AppColors.success);

  final String code;
  final String label;
  final Color color;

  const DisciplineCaseStatus(this.code, this.label, this.color);
}

enum ConfidentialityLevel {
  normal('normal', 'عادی (کادر مرتبط)'),
  restricted('restricted', 'محدود (مدیر و مسئول انضباطی)'),
  counselingOnly('counseling_only', 'بسیار محرمانه (مشاور و مدیر)');

  final String code;
  final String label;

  const ConfidentialityLevel(this.code, this.label);
}

class DisciplineAuditLog {
  final String timestamp;
  final String actorName;
  final String action;

  const DisciplineAuditLog({
    required this.timestamp,
    required this.actorName,
    required this.action,
  });
}

class DisciplineCaseModel {
  final String id;
  final String caseNumber;
  final String studentId;
  final String studentName;
  final String className;
  final String date;
  final String time;
  final String location;
  final String category; // تأخیر مکرر، نظم کلاس، ایمنی کارگاه، تعامل محترمانه
  final String objectiveDescription; // شرح بی‌طرفانه واقعه
  final ConfidentialityLevel confidentiality;
  final String assignedTo;
  final String actionDeadline;
  final DisciplineCaseStatus status;
  final bool sharedWithStudentAndParent;
  final String? studentExplanation;
  final String? parentExplanation;
  final String? supportiveAction; // گفت‌وگو، ارجاع به مشاور، تذکر، جلسه با والدین
  final String? finalOutcome;
  final String? appealRequestText;
  final List<DisciplineAuditLog> auditLogs;

  const DisciplineCaseModel({
    required this.id,
    required this.caseNumber,
    required this.studentId,
    required this.studentName,
    required this.className,
    required this.date,
    required this.time,
    required this.location,
    required this.category,
    required this.objectiveDescription,
    required this.confidentiality,
    required this.assignedTo,
    required this.actionDeadline,
    required this.status,
    this.sharedWithStudentAndParent = true,
    this.studentExplanation,
    this.parentExplanation,
    this.supportiveAction,
    this.finalOutcome,
    this.appealRequestText,
    this.auditLogs = const [],
  });

  DisciplineCaseModel copyWith({
    DisciplineCaseStatus? status,
    bool? sharedWithStudentAndParent,
    String? studentExplanation,
    String? parentExplanation,
    String? supportiveAction,
    String? finalOutcome,
    String? appealRequestText,
    List<DisciplineAuditLog>? auditLogs,
  }) {
    return DisciplineCaseModel(
      id: id,
      caseNumber: caseNumber,
      studentId: studentId,
      studentName: studentName,
      className: className,
      date: date,
      time: time,
      location: location,
      category: category,
      objectiveDescription: objectiveDescription,
      confidentiality: confidentiality,
      assignedTo: assignedTo,
      actionDeadline: actionDeadline,
      status: status ?? this.status,
      sharedWithStudentAndParent:
          sharedWithStudentAndParent ?? this.sharedWithStudentAndParent,
      studentExplanation: studentExplanation ?? this.studentExplanation,
      parentExplanation: parentExplanation ?? this.parentExplanation,
      supportiveAction: supportiveAction ?? this.supportiveAction,
      finalOutcome: finalOutcome ?? this.finalOutcome,
      appealRequestText: appealRequestText ?? this.appealRequestText,
      auditLogs: auditLogs ?? this.auditLogs,
    );
  }
}

// ==================== ANNOUNCEMENTS & MESSAGES MODELS ====================

enum NoticePriority {
  high('high', 'فوری / زیاد', AppColors.danger),
  medium('medium', 'متوسط', AppColors.warning),
  low('low', 'عادی', AppColors.info);

  final String code;
  final String label;
  final Color color;

  const NoticePriority(this.code, this.label, this.color);
}

class AnnouncementModel {
  final String id;
  final String title;
  final String body;
  final String targetGroup; // همه مدرسه، اولیا، دبیران، پایه یازدهم، کلاس ۲۰۱
  final String publisherName;
  final String publishedAt;
  final NoticePriority priority;
  final bool isReadByCurrentUser;
  final int readCount;
  final int totalRecipients;

  const AnnouncementModel({
    required this.id,
    required this.title,
    required this.body,
    required this.targetGroup,
    required this.publisherName,
    required this.publishedAt,
    required this.priority,
    this.isReadByCurrentUser = false,
    this.readCount = 0,
    this.totalRecipients = 100,
  });

  AnnouncementModel copyWith({
    bool? isReadByCurrentUser,
    int? readCount,
  }) {
    return AnnouncementModel(
      id: id,
      title: title,
      body: body,
      targetGroup: targetGroup,
      publisherName: publisherName,
      publishedAt: publishedAt,
      priority: priority,
      isReadByCurrentUser: isReadByCurrentUser ?? this.isReadByCurrentUser,
      readCount: readCount ?? this.readCount,
      totalRecipients: totalRecipients,
    );
  }
}

enum TicketStatus {
  open('open', 'باز (در انتظار پاسخ)', AppColors.warning),
  answered('answered', 'پاسخ‌داده‌شده', AppColors.success),
  closed('closed', 'بسته‌شده', AppColors.lightTextMuted);

  final String code;
  final String label;
  final Color color;

  const TicketStatus(this.code, this.label, this.color);
}

class OfficialMessageModel {
  final String id;
  final String trackingCode;
  final String category; // آموزشی، اداری، انضباطی، مشاوره‌ای
  final String subject;
  final String senderName;
  final String recipientRole;
  final String body;
  final String sentAt;
  final TicketStatus status;
  final String? replyText;
  final String? repliedBy;

  const OfficialMessageModel({
    required this.id,
    required this.trackingCode,
    required this.category,
    required this.subject,
    required this.senderName,
    required this.recipientRole,
    required this.body,
    required this.sentAt,
    this.status = TicketStatus.open,
    this.replyText,
    this.repliedBy,
  });

  OfficialMessageModel copyWith({
    TicketStatus? status,
    String? replyText,
    String? repliedBy,
  }) {
    return OfficialMessageModel(
      id: id,
      trackingCode: trackingCode,
      category: category,
      subject: subject,
      senderName: senderName,
      recipientRole: recipientRole,
      body: body,
      sentAt: sentAt,
      status: status ?? this.status,
      replyText: replyText ?? this.replyText,
      repliedBy: repliedBy ?? this.repliedBy,
    );
  }
}

// ==================== ADMIN REQUESTS MODELS ====================

enum AdminRequestType {
  enrollmentCert('enrollment_cert', 'گواهی اشتغال به تحصیل / معرفی‌نامه'),
  leaveRequest('leave', 'درخواست مرخصی یا توجیه غیبت'),
  profileCorrection('profile_fix', 'اصلاح اطلاعات پرونده'),
  meetingRequest('meeting', 'درخواست ملاقات با کادر یا دبیر'),
  classTransfer('transfer', 'انتقال کلاس یا پیگیری آموزشی');

  final String code;
  final String label;

  const AdminRequestType(this.code, this.label);
}

enum AdminRequestStatus {
  submitted('submitted', 'ثبت‌شده', AppColors.info),
  inReview('in_review', 'در حال بررسی', AppColors.warning),
  completed('completed', 'تأیید و انجام‌شده', AppColors.success),
  rejected('rejected', 'ردشده', AppColors.danger);

  final String code;
  final String label;
  final Color color;

  const AdminRequestStatus(this.code, this.label, this.color);
}

class AdminRequestModel {
  final String id;
  final String trackingNumber;
  final AdminRequestType type;
  final String requesterName;
  final String requesterRole;
  final String studentName;
  final String details;
  final String submittedAt;
  final String assignedHandler;
  final AdminRequestStatus status;
  final String? responseNote;
  final List<String> historySteps;

  const AdminRequestModel({
    required this.id,
    required this.trackingNumber,
    required this.type,
    required this.requesterName,
    required this.requesterRole,
    required this.studentName,
    required this.details,
    required this.submittedAt,
    required this.assignedHandler,
    this.status = AdminRequestStatus.submitted,
    this.responseNote,
    this.historySteps = const [],
  });

  AdminRequestModel copyWith({
    AdminRequestStatus? status,
    String? responseNote,
    List<String>? historySteps,
  }) {
    return AdminRequestModel(
      id: id,
      trackingNumber: trackingNumber,
      type: type,
      requesterName: requesterName,
      requesterRole: requesterRole,
      studentName: studentName,
      details: details,
      submittedAt: submittedAt,
      assignedHandler: assignedHandler,
      status: status ?? this.status,
      responseNote: responseNote ?? this.responseNote,
      historySteps: historySteps ?? this.historySteps,
    );
  }
}
