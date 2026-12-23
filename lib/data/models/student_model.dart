import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum EnrollmentStatus {
  active('active', 'فعال و مشغول به تحصیل', AppColors.success),
  pendingDocs('pending_docs', 'نقص مدارک ثبت‌نام', AppColors.warning),
  transferred('transferred', 'انتقالی به مدرسه دیگر', AppColors.info),
  graduated('graduated', 'فارغ‌التحصیل', Color(0xFF6366F1));

  final String code;
  final String label;
  final Color color;

  const EnrollmentStatus(this.code, this.label, this.color);
}

class GuardianContact {
  final String id;
  final String fullName;
  final String relation; // پدر، مادر، جد، سرپرست قانونی
  final String phoneNumber;
  final bool isAuthorizedForInfo; // آیا مجاز به دریافت اطلاعات آموزشی/انضباطی است؟
  final bool isPrimaryContact;

  const GuardianContact({
    required this.id,
    required this.fullName,
    required this.relation,
    required this.phoneNumber,
    this.isAuthorizedForInfo = true,
    this.isPrimaryContact = false,
  });
}

class StudentDocument {
  final String id;
  final String title;
  final String fileName;
  final String fileType; // PDF, JPG, PNG
  final String fileSize; // e.g. 1.2 MB
  final String uploadDate;
  final bool isVerified;

  const StudentDocument({
    required this.id,
    required this.title,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    required this.uploadDate,
    this.isVerified = true,
  });

  StudentDocument copyWith({bool? isVerified}) {
    return StudentDocument(
      id: id,
      title: title,
      fileName: fileName,
      fileType: fileType,
      fileSize: fileSize,
      uploadDate: uploadDate,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}

class AcademicHistoryItem {
  final String academicYear;
  final String grade;
  final String field;
  final String className;
  final double? gpa;
  final String note;

  const AcademicHistoryItem({
    required this.academicYear,
    required this.grade,
    required this.field,
    required this.className,
    this.gpa,
    required this.note,
  });
}

class StudentModel {
  final String id;
  final String studentCode;
  final String fullName;
  final String nationalId;
  final String grade; // دهم، یازدهم، دوازدهم
  final String field; // علوم تجربی، ریاضی و فیزیک، علوم انسانی
  final String className; // کلاس ۱۰۱، ۲۰۱، ۳۰۲
  final String academicYear;
  final EnrollmentStatus status;
  final String phoneNumber;
  final String address;
  final double currentGpa;
  final int absenceCount;
  final int delayCount;
  final List<GuardianContact> guardians;
  final List<StudentDocument> documents;
  final List<AcademicHistoryItem> academicHistory;

  const StudentModel({
    required this.id,
    required this.studentCode,
    required this.fullName,
    required this.nationalId,
    required this.grade,
    required this.field,
    required this.className,
    required this.academicYear,
    required this.status,
    required this.phoneNumber,
    required this.address,
    this.currentGpa = 19.0,
    this.absenceCount = 0,
    this.delayCount = 0,
    this.guardians = const [],
    this.documents = const [],
    this.academicHistory = const [],
  });

  StudentModel copyWith({
    String? grade,
    String? field,
    String? className,
    EnrollmentStatus? status,
    String? phoneNumber,
    String? address,
    List<GuardianContact>? guardians,
    List<StudentDocument>? documents,
    List<AcademicHistoryItem>? academicHistory,
  }) {
    return StudentModel(
      id: id,
      studentCode: studentCode,
      fullName: fullName,
      nationalId: nationalId,
      grade: grade ?? this.grade,
      field: field ?? this.field,
      className: className ?? this.className,
      academicYear: academicYear,
      status: status ?? this.status,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      currentGpa: currentGpa,
      absenceCount: absenceCount,
      delayCount: delayCount,
      guardians: guardians ?? this.guardians,
      documents: documents ?? this.documents,
      academicHistory: academicHistory ?? this.academicHistory,
    );
  }
}
