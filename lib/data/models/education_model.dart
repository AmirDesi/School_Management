import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum GradePublishStatus {
  draft('draft', 'پیش‌نویس (غیرقابل‌مشاهده برای دانش‌آموز)', AppColors.warning),
  published('published', 'منتشرشده رسمی', AppColors.success);

  final String code;
  final String label;
  final Color color;

  const GradePublishStatus(this.code, this.label, this.color);
}

enum SubmissionStatus {
  notSubmitted('not_submitted', 'تحویل‌نشده', AppColors.danger),
  submitted('submitted', 'ارسال‌شده (در انتظار بررسی)', AppColors.info),
  needsRevision('needs_revision', 'نیازمند اصلاح', AppColors.warning),
  reviewed('reviewed', 'بررسی و نمره‌دهی‌شده', AppColors.success);

  final String code;
  final String label;
  final Color color;

  const SubmissionStatus(this.code, this.label, this.color);
}

enum ReviewRequestStatus {
  pending('pending', 'در حال بررسی', AppColors.warning),
  accepted('accepted', 'تأیید و اصلاح نمره', AppColors.success),
  rejected('rejected', 'تأیید نمره فعلی (رد اعتراض)', AppColors.danger);

  final String code;
  final String label;
  final Color color;

  const ReviewRequestStatus(this.code, this.label, this.color);
}

class GradeEditLog {
  final String editedAt;
  final String editedBy;
  final double previousScore;
  final double newScore;
  final String reason;

  const GradeEditLog({
    required this.editedAt,
    required this.editedBy,
    required this.previousScore,
    required this.newScore,
    required this.reason,
  });
}

class GradeEntryModel {
  final String id;
  final String studentId;
  final String studentName;
  final String studentCode;
  final String className;
  final String subjectName;
  final String teacherName;
  final String termTitle; // نوبت اول / مستمر آبان
  final int subjectCoefficient; // ضریب درس در کارنامه
  final double continuousScore; // نمره مستمر و فعالیت کلاسی (۰ تا ۲۰)
  final double examScore; // نمره آزمون پایانی/میان‌ترم (۰ تا ۲۰)
  final GradePublishStatus status;
  final String updatedAt;
  final List<GradeEditLog> editLogs;

  const GradeEntryModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.studentCode,
    required this.className,
    required this.subjectName,
    required this.teacherName,
    required this.termTitle,
    this.subjectCoefficient = 3,
    required this.continuousScore,
    required this.examScore,
    this.status = GradePublishStatus.draft,
    required this.updatedAt,
    this.editLogs = const [],
  });

  /// Compute weighted score with configurable continuous/exam ratio
  double computeFinalScore(double continuousWeightPercent) {
    final cRatio = continuousWeightPercent / 100.0;
    final eRatio = 1.0 - cRatio;
    final raw = (continuousScore * cRatio) + (examScore * eRatio);
    return double.parse(raw.toStringAsFixed(2));
  }

  GradeEntryModel copyWith({
    double? continuousScore,
    double? examScore,
    GradePublishStatus? status,
    String? updatedAt,
    List<GradeEditLog>? editLogs,
  }) {
    return GradeEntryModel(
      id: id,
      studentId: studentId,
      studentName: studentName,
      studentCode: studentCode,
      className: className,
      subjectName: subjectName,
      teacherName: teacherName,
      termTitle: termTitle,
      subjectCoefficient: subjectCoefficient,
      continuousScore: continuousScore ?? this.continuousScore,
      examScore: examScore ?? this.examScore,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      editLogs: editLogs ?? this.editLogs,
    );
  }
}

class GradeReviewRequest {
  final String id;
  final String gradeId;
  final String studentId;
  final String studentName;
  final String subjectName;
  final double currentScore;
  final String reason;
  final String submittedAt;
  final ReviewRequestStatus status;
  final String? reviewedBy;
  final String? responseNote;

  const GradeReviewRequest({
    required this.id,
    required this.gradeId,
    required this.studentId,
    required this.studentName,
    required this.subjectName,
    required this.currentScore,
    required this.reason,
    required this.submittedAt,
    this.status = ReviewRequestStatus.pending,
    this.reviewedBy,
    this.responseNote,
  });

  GradeReviewRequest copyWith({
    ReviewRequestStatus? status,
    String? reviewedBy,
    String? responseNote,
  }) {
    return GradeReviewRequest(
      id: id,
      gradeId: gradeId,
      studentId: studentId,
      studentName: studentName,
      subjectName: subjectName,
      currentScore: currentScore,
      reason: reason,
      submittedAt: submittedAt,
      status: status ?? this.status,
      reviewedBy: reviewedBy ?? this.reviewedBy,
      responseNote: responseNote ?? this.responseNote,
    );
  }
}

class AssignmentModel {
  final String id;
  final String title;
  final String description;
  final String subjectName;
  final String className;
  final String teacherName;
  final String publishDate;
  final String deadline;
  final String? attachmentName;
  final double maxScore;

  const AssignmentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.subjectName,
    required this.className,
    required this.teacherName,
    required this.publishDate,
    required this.deadline,
    this.attachmentName,
    this.maxScore = 20,
  });
}

class AssignmentSubmissionModel {
  final String id;
  final String assignmentId;
  final String studentId;
  final String studentName;
  final SubmissionStatus status;
  final String? submittedAt;
  final String? fileName;
  final String? studentNote;
  final double? score;
  final String? teacherFeedback;

  const AssignmentSubmissionModel({
    required this.id,
    required this.assignmentId,
    required this.studentId,
    required this.studentName,
    this.status = SubmissionStatus.notSubmitted,
    this.submittedAt,
    this.fileName,
    this.studentNote,
    this.score,
    this.teacherFeedback,
  });

  AssignmentSubmissionModel copyWith({
    SubmissionStatus? status,
    String? submittedAt,
    String? fileName,
    String? studentNote,
    double? score,
    String? teacherFeedback,
  }) {
    return AssignmentSubmissionModel(
      id: id,
      assignmentId: assignmentId,
      studentId: studentId,
      studentName: studentName,
      status: status ?? this.status,
      submittedAt: submittedAt ?? this.submittedAt,
      fileName: fileName ?? this.fileName,
      studentNote: studentNote ?? this.studentNote,
      score: score ?? this.score,
      teacherFeedback: teacherFeedback ?? this.teacherFeedback,
    );
  }
}

class CourseResourceModel {
  final String id;
  final String title;
  final String subjectName;
  final String className;
  final String fileType;
  final String fileSize;
  final String uploader;
  final String uploadDate;

  const CourseResourceModel({
    required this.id,
    required this.title,
    required this.subjectName,
    required this.className,
    required this.fileType,
    required this.fileSize,
    required this.uploader,
    required this.uploadDate,
  });
}

class ExamScheduleModel {
  final String id;
  final String subjectName;
  final String className;
  final String examType; // میان‌ترم، نوبت اول، کویز هماهنگ
  final String date;
  final String startTime;
  final int durationMinutes;
  final String location;
  final bool attendanceCompleted;

  const ExamScheduleModel({
    required this.id,
    required this.subjectName,
    required this.className,
    required this.examType,
    required this.date,
    required this.startTime,
    required this.durationMinutes,
    required this.location,
    this.attendanceCompleted = false,
  });

  ExamScheduleModel copyWith({bool? attendanceCompleted}) {
    return ExamScheduleModel(
      id: id,
      subjectName: subjectName,
      className: className,
      examType: examType,
      date: date,
      startTime: startTime,
      durationMinutes: durationMinutes,
      location: location,
      attendanceCompleted: attendanceCompleted ?? this.attendanceCompleted,
    );
  }
}
