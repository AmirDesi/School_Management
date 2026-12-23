import 'package:flutter/material.dart';
import '../../data/models/education_model.dart';

class EducationProvider extends ChangeNotifier {
  double _continuousWeightPercent = 30.0; // پیش‌فرض: ۳۰٪ مستمر + ۷۰٪ آزمون
  String _selectedGradeClassFilter = 'کلاس ۲۰۱';
  String _selectedSubjectFilter = 'فیزیک ۲';

  double get continuousWeightPercent => _continuousWeightPercent;
  double get examWeightPercent => 100.0 - _continuousWeightPercent;
  String get selectedGradeClassFilter => _selectedGradeClassFilter;
  String get selectedSubjectFilter => _selectedSubjectFilter;

  final List<GradeEntryModel> _grades = [
    // Class 201 - Physics 2 (Draft by Teacher Taghavi waiting for review/publish!)
    const GradeEntryModel(
      id: 'grd_01',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲',
      teacherName: 'استاد علیرضا تقوی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 3,
      continuousScore: 19.5,
      examScore: 19.25,
      status: GradePublishStatus.draft,
      updatedAt: 'شنبه ۷ آبان - ۰۹:۱۰',
    ),
    const GradeEntryModel(
      id: 'grd_02',
      studentId: 'stu_02',
      studentName: 'محمدامین کاوه',
      studentCode: '۴۰۵۱۱۰۲',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲',
      teacherName: 'استاد علیرضا تقوی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 3,
      continuousScore: 18.5,
      examScore: 17.75,
      status: GradePublishStatus.draft,
      updatedAt: 'شنبه ۷ آبان - ۰۹:۱۰',
    ),
    const GradeEntryModel(
      id: 'grd_03',
      studentId: 'stu_03',
      studentName: 'پارسا محمدی',
      studentCode: '۴۰۵۱۱۰۳',
      className: 'کلاس ۲۰۱',
      subjectName: 'فیزیک ۲',
      teacherName: 'استاد علیرضا تقوی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 3,
      continuousScore: 17.0,
      examScore: 16.5,
      status: GradePublishStatus.draft,
      updatedAt: 'شنبه ۷ آبان - ۰۹:۱۰',
    ),

    // Published Grades for Amirali Rezaei (Report Card)
    const GradeEntryModel(
      id: 'grd_04',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'زیست‌شناسی ۲',
      teacherName: 'دکتر حسنی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 4,
      continuousScore: 20.0,
      examScore: 19.5,
      status: GradePublishStatus.published,
      updatedAt: 'چهارشنبه ۴ آبان ۱۴۰۵',
    ),
    const GradeEntryModel(
      id: 'grd_05',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'شیمی ۲',
      teacherName: 'استاد کریمی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 3,
      continuousScore: 19.0,
      examScore: 18.75,
      status: GradePublishStatus.published,
      updatedAt: 'سه‌شنبه ۳ آبان ۱۴۰۵',
    ),
    const GradeEntryModel(
      id: 'grd_06',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      studentCode: '۴۰۵۱۱۰۱',
      className: 'کلاس ۲۰۱',
      subjectName: 'ریاضی ۲',
      teacherName: 'استاد شریفی',
      termTitle: 'میان‌ترم آبان ۱۴۰۵',
      subjectCoefficient: 4,
      continuousScore: 19.5,
      examScore: 18.5,
      status: GradePublishStatus.published,
      updatedAt: 'دوشنبه ۲ آبان ۱۴۰۵',
      editLogs: [
        GradeEditLog(
          editedAt: 'سه‌شنبه ۳ آبان - ۱۱:۲۰',
          editedBy: 'استاد شریفی',
          previousScore: 18.0,
          newScore: 18.5,
          reason: 'بازبینی برگه سؤال ۴ و اصلاح جمع نمره',
        ),
      ],
    ),
  ];

  final List<GradeReviewRequest> _reviewRequests = [
    const GradeReviewRequest(
      id: 'rev_01',
      gradeId: 'grd_06',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      subjectName: 'ریاضی ۲',
      currentScore: 18.8,
      reason: 'در سؤال شماره ۳ بخش اثبات مثلثاتی، راه‌حل جایگزین نوشته بودم که کامل بررسی شده است.',
      submittedAt: 'سه‌شنبه ۳ آبان - ۰۸:۱۰',
      status: ReviewRequestStatus.accepted,
      reviewedBy: 'استاد شریفی',
      responseNote: 'برگه مجدداً بررسی و ۰.۵ نمره به آزمون اضافه شد.',
    ),
  ];

  final List<AssignmentModel> _assignments = [
    const AssignmentModel(
      id: 'asg_01',
      title: 'تمرین‌های فصل ۲ قانون کولن و میدان الکتریکی',
      description: 'حل مسائل ۱ تا ۱۰ پایان فصل دوم کتاب درسی به همراه رسم بردارهای نیرو در فایل PDF.',
      subjectName: 'فیزیک ۲',
      className: 'کلاس ۲۰۱',
      teacherName: 'استاد علیرضا تقوی',
      publishDate: '۴ آبان ۱۴۰۵',
      deadline: 'فردا یکشنبه - ساعت ۲۳:۵۹',
      attachmentName: 'tamrin_coulomb_ch2.pdf',
    ),
    const AssignmentModel(
      id: 'asg_02',
      title: 'گزارش کار مشاهده لام‌های بافت شناسی قلب',
      description: 'رسم طرحواره سلول‌های ماهیچه‌ای قلب و ذکر ویژگی‌های بافت پیوندی.',
      subjectName: 'زیست‌شناسی ۲',
      className: 'کلاس ۲۰۱',
      teacherName: 'دکتر حسنی',
      publishDate: '۳ آبان ۱۴۰۵',
      deadline: 'سه‌شنبه ۹ آبان ۱۴۰۵',
      attachmentName: 'lab_guide_histology.pdf',
    ),
    const AssignmentModel(
      id: 'asg_03',
      title: 'حل تمرین‌های موازنه واکنش‌های اکسایش-کاهش',
      description: 'تکمیل کاربرگ شماره ۴ شیمی و ارسال تصویر خوانا.',
      subjectName: 'شیمی ۲',
      className: 'کلاس ۲۰۱',
      teacherName: 'استاد کریمی',
      publishDate: '۱ آبان ۱۴۰۵',
      deadline: '۵ آبان ۱۴۰۵ (پایان‌یافته)',
    ),
  ];

  final List<AssignmentSubmissionModel> _submissions = [
    const AssignmentSubmissionModel(
      id: 'sub_01',
      assignmentId: 'asg_01',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      status: SubmissionStatus.notSubmitted,
    ),
    const AssignmentSubmissionModel(
      id: 'sub_02',
      assignmentId: 'asg_01',
      studentId: 'stu_02',
      studentName: 'محمدامین کاوه',
      status: SubmissionStatus.submitted,
      submittedAt: 'امروز ساعت ۰۸:۳۰',
      fileName: 'kaveh_physics_hw2.pdf',
      studentNote: 'تمامی مسائل ۱۰ گانه با رسم نمودار ارسال شد.',
    ),
    const AssignmentSubmissionModel(
      id: 'sub_03',
      assignmentId: 'asg_01',
      studentId: 'stu_03',
      studentName: 'پارسا محمدی',
      status: SubmissionStatus.needsRevision,
      submittedAt: 'دیروز ساعت ۲۰:۱۰',
      fileName: 'mohammadi_hw2.jpg',
      studentNote: 'تصویر برگه اول',
      score: 14.0,
      teacherFeedback: 'سؤال‌های ۷ و ۸ ناقص حل شده و تصویر صفحه دوم آپلود نشده است. لطفاً اصلاح کنید.',
    ),
    const AssignmentSubmissionModel(
      id: 'sub_04',
      assignmentId: 'asg_02',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      status: SubmissionStatus.notSubmitted,
    ),
    const AssignmentSubmissionModel(
      id: 'sub_05',
      assignmentId: 'asg_03',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      status: SubmissionStatus.reviewed,
      submittedAt: '۴ آبان - ۱۸:۱۵',
      fileName: 'rezaei_chemistry_ws4.pdf',
      studentNote: 'تکمیل کامل کاربرگ',
      score: 19.5,
      teacherFeedback: 'بسیار منظم و دقیق، آفرین.',
    ),
  ];

  final List<CourseResourceModel> _resources = [
    const CourseResourceModel(
      id: 'res_01',
      title: 'جزوه خلاصه نکات و تست‌های الکتریسیته ساکن',
      subjectName: 'فیزیک ۲',
      className: 'کلاس ۲۰۱',
      fileType: 'PDF',
      fileSize: '۲.۸ مگابایت',
      uploader: 'استاد علیرضا تقوی',
      uploadDate: '۲ آبان ۱۴۰۵',
    ),
    const CourseResourceModel(
      id: 'res_02',
      title: 'اطلس رنگی بافت‌شناسی جانوری (فصل ۱ و ۲)',
      subjectName: 'زیست‌شناسی ۲',
      className: 'کلاس ۲۰۱',
      fileType: 'PDF',
      fileSize: '۴.۵ مگابایت',
      uploader: 'دکتر حسنی',
      uploadDate: '۲۸ مهر ۱۴۰۵',
    ),
  ];

  final List<ExamScheduleModel> _exams = [
    const ExamScheduleModel(
      id: 'exm_01',
      subjectName: 'شیمی ۲ (فصل ۱ و ۲)',
      className: 'کلاس ۲۰۱',
      examType: 'آزمون میان‌ترم هماهنگ',
      date: 'سه‌شنبه ۱۰ آبان ۱۴۰۵',
      startTime: '۰۸:۳۰',
      durationMinutes: 60,
      location: 'سالن امتحانات شماره ۱',
      attendanceCompleted: false,
    ),
    const ExamScheduleModel(
      id: 'exm_02',
      subjectName: 'فیزیک ۲ (الکتریسیته ساکن)',
      className: 'کلاس ۲۰۱',
      examType: 'کویز کلاسی',
      date: 'شنبه ۱۴ آبان ۱۴۰۵',
      startTime: '۱۰:۰۰',
      durationMinutes: 45,
      location: 'کلاس ۲۰۱',
      attendanceCompleted: false,
    ),
    const ExamScheduleModel(
      id: 'exm_03',
      subjectName: 'ریاضی ۲ (مثلثات)',
      className: 'کلاس ۲۰۱',
      examType: 'آزمون میان‌ترم',
      date: 'دوشنبه ۲ آبان ۱۴۰۵',
      startTime: '۰۸:۳۰',
      durationMinutes: 75,
      location: 'سالن امتحانات شماره ۱',
      attendanceCompleted: true,
    ),
  ];

  // Getters
  List<String> get availableClasses => ['کلاس ۲۰۱', 'کلاس ۱۰۱', 'کلاس ۳۰۲'];
  List<String> get availableSubjects => ['فیزیک ۲', 'زیست‌شناسی ۲', 'شیمی ۲', 'ریاضی ۲'];

  List<GradeEntryModel> get filteredGrades {
    return _grades
        .where((g) =>
            g.className == _selectedGradeClassFilter &&
            g.subjectName == _selectedSubjectFilter)
        .toList();
  }

  /// Student and parent can ONLY see published grades!
  List<GradeEntryModel> getPublishedGradesForStudent(String studentId) {
    return _grades
        .where((g) =>
            g.studentId == studentId && g.status == GradePublishStatus.published)
        .toList();
  }

  double computeWeightedGpaForStudent(String studentId) {
    final published = getPublishedGradesForStudent(studentId);
    if (published.isEmpty) return 0.0;

    double totalPoints = 0;
    int totalCoeffs = 0;
    for (final g in published) {
      totalPoints += g.computeFinalScore(_continuousWeightPercent) * g.subjectCoefficient;
      totalCoeffs += g.subjectCoefficient;
    }
    return totalCoeffs == 0
        ? 0.0
        : double.parse((totalPoints / totalCoeffs).toStringAsFixed(2));
  }

  List<GradeReviewRequest> get allReviewRequests => List.unmodifiable(_reviewRequests);

  List<GradeReviewRequest> getReviewRequestsForStudent(String studentId) {
    return _reviewRequests.where((r) => r.studentId == studentId).toList();
  }

  List<AssignmentModel> get assignments => List.unmodifiable(_assignments);
  List<CourseResourceModel> get resources => List.unmodifiable(_resources);
  List<ExamScheduleModel> get exams => List.unmodifiable(_exams);

  List<AssignmentSubmissionModel> getSubmissionsForAssignment(String assignmentId) {
    return _submissions.where((s) => s.assignmentId == assignmentId).toList();
  }

  AssignmentSubmissionModel? getSubmissionForStudent(
      String assignmentId, String studentId) {
    final idx = _submissions.indexWhere(
        (s) => s.assignmentId == assignmentId && s.studentId == studentId);
    if (idx == -1) return null;
    return _submissions[idx];
  }

  // Actions
  void setGradeFilters({String? className, String? subjectName}) {
    if (className != null) _selectedGradeClassFilter = className;
    if (subjectName != null) _selectedSubjectFilter = subjectName;
    notifyListeners();
  }

  void setContinuousWeightPercent(double value) {
    _continuousWeightPercent = value.clamp(10.0, 60.0);
    notifyListeners();
  }

  /// Update grade scores (validates 0..20 range; requires reason if already published)
  String? updateGradeScores({
    required String gradeId,
    required double continuousScore,
    required double examScore,
    required String actorName,
    String? reason,
  }) {
    if (continuousScore < 0 || continuousScore > 20 || examScore < 0 || examScore > 20) {
      return 'نمره باید در بازه مجاز ۰ تا ۲۰ باشد.';
    }

    final idx = _grades.indexWhere((g) => g.id == gradeId);
    if (idx == -1) return 'رکورد نمره یافت نشد.';

    final current = _grades[idx];
    final prevFinal = current.computeFinalScore(_continuousWeightPercent);
    final updatedLogs = List<GradeEditLog>.from(current.editLogs);

    if (current.status == GradePublishStatus.published) {
      if (reason == null || reason.trim().isEmpty) {
        return 'برای اصلاح نمره منتشرشده، درج دلیل الزامی است.';
      }
      final tempNew = current.copyWith(
        continuousScore: continuousScore,
        examScore: examScore,
      );
      updatedLogs.insert(
        0,
        GradeEditLog(
          editedAt: 'شنبه ۷ آبان ۱۴۰۵ - الان',
          editedBy: actorName,
          previousScore: prevFinal,
          newScore: tempNew.computeFinalScore(_continuousWeightPercent),
          reason: reason.trim(),
        ),
      );
    }

    _grades[idx] = current.copyWith(
      continuousScore: continuousScore,
      examScore: examScore,
      updatedAt: 'شنبه ۷ آبان ۱۴۰۵ - الان',
      editLogs: updatedLogs,
    );
    notifyListeners();
    return null;
  }

  void publishFilteredDrafts() {
    for (int i = 0; i < _grades.length; i++) {
      final g = _grades[i];
      if (g.className == _selectedGradeClassFilter &&
          g.subjectName == _selectedSubjectFilter &&
          g.status == GradePublishStatus.draft) {
        _grades[i] = g.copyWith(
          status: GradePublishStatus.published,
          updatedAt: 'منتشرشده در ۷ آبان ۱۴۰۵',
        );
      }
    }
    notifyListeners();
  }

  void submitGradeReviewRequest({
    required GradeEntryModel grade,
    required String reason,
  }) {
    final req = GradeReviewRequest(
      id: 'rev_${DateTime.now().millisecondsSinceEpoch}',
      gradeId: grade.id,
      studentId: grade.studentId,
      studentName: grade.studentName,
      subjectName: grade.subjectName,
      currentScore: grade.computeFinalScore(_continuousWeightPercent),
      reason: reason,
      submittedAt: 'امروز - الان',
    );
    _reviewRequests.insert(0, req);
    notifyListeners();
  }

  void resolveGradeReviewRequest({
    required String requestId,
    required bool accept,
    required String reviewerName,
    required String responseNote,
    double? newExamScore,
  }) {
    final idx = _reviewRequests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;

    final req = _reviewRequests[idx];
    _reviewRequests[idx] = req.copyWith(
      status: accept ? ReviewRequestStatus.accepted : ReviewRequestStatus.rejected,
      reviewedBy: reviewerName,
      responseNote: responseNote,
    );

    if (accept && newExamScore != null && newExamScore >= 0 && newExamScore <= 20) {
      final gIdx = _grades.indexWhere((g) => g.id == req.gradeId);
      if (gIdx != -1) {
        final g = _grades[gIdx];
        updateGradeScores(
          gradeId: g.id,
          continuousScore: g.continuousScore,
          examScore: newExamScore,
          actorName: reviewerName,
          reason: 'پذیرش درخواست بررسی مجدد نمره: $responseNote',
        );
      }
    }
    notifyListeners();
  }

  void createAssignment({
    required String title,
    required String description,
    required String subjectName,
    required String className,
    required String teacherName,
    required String deadline,
  }) {
    final newAsg = AssignmentModel(
      id: 'asg_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      subjectName: subjectName,
      className: className,
      teacherName: teacherName,
      publishDate: '۷ آبان ۱۴۰۵',
      deadline: deadline,
      attachmentName: 'assignment_attachment.pdf',
    );
    _assignments.insert(0, newAsg);

    // Create default pending submissions for students in class 201
    _submissions.addAll([
      AssignmentSubmissionModel(
        id: 'sub_${DateTime.now().millisecondsSinceEpoch}_1',
        assignmentId: newAsg.id,
        studentId: 'stu_01',
        studentName: 'امیرعلی رضایی',
      ),
      AssignmentSubmissionModel(
        id: 'sub_${DateTime.now().millisecondsSinceEpoch}_2',
        assignmentId: newAsg.id,
        studentId: 'stu_02',
        studentName: 'محمدامین کاوه',
      ),
    ]);
    notifyListeners();
  }

  void submitStudentAssignment({
    required String assignmentId,
    required String studentId,
    required String studentName,
    required String fileName,
    required String note,
  }) {
    final idx = _submissions.indexWhere(
        (s) => s.assignmentId == assignmentId && s.studentId == studentId);
    if (idx != -1) {
      _submissions[idx] = _submissions[idx].copyWith(
        status: SubmissionStatus.submitted,
        submittedAt: '۷ آبان ۱۴۰۵ - الان',
        fileName: fileName,
        studentNote: note,
      );
    } else {
      _submissions.add(
        AssignmentSubmissionModel(
          id: 'sub_${DateTime.now().millisecondsSinceEpoch}',
          assignmentId: assignmentId,
          studentId: studentId,
          studentName: studentName,
          status: SubmissionStatus.submitted,
          submittedAt: '۷ آبان ۱۴۰۵ - الان',
          fileName: fileName,
          studentNote: note,
        ),
      );
    }
    notifyListeners();
  }

  void gradeSubmission({
    required String submissionId,
    required SubmissionStatus newStatus,
    required double? score,
    required String feedback,
  }) {
    final idx = _submissions.indexWhere((s) => s.id == submissionId);
    if (idx == -1) return;

    _submissions[idx] = _submissions[idx].copyWith(
      status: newStatus,
      score: score,
      teacherFeedback: feedback,
    );
    notifyListeners();
  }

  void addCourseResource({
    required String title,
    required String subjectName,
    required String className,
    required String uploader,
  }) {
    _resources.insert(
      0,
      CourseResourceModel(
        id: 'res_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        subjectName: subjectName,
        className: className,
        fileType: 'PDF',
        fileSize: '۱.۹ مگابایت',
        uploader: uploader,
        uploadDate: '۷ آبان ۱۴۰۵',
      ),
    );
    notifyListeners();
  }

  void addExamSchedule({
    required String subjectName,
    required String className,
    required String examType,
    required String date,
    required String startTime,
    required int durationMinutes,
    required String location,
  }) {
    _exams.insert(
      0,
      ExamScheduleModel(
        id: 'exm_${DateTime.now().millisecondsSinceEpoch}',
        subjectName: subjectName,
        className: className,
        examType: examType,
        date: date,
        startTime: startTime,
        durationMinutes: durationMinutes,
        location: location,
      ),
    );
    notifyListeners();
  }

  void markExamAttendance(String examId) {
    final idx = _exams.indexWhere((e) => e.id == examId);
    if (idx == -1) return;
    _exams[idx] = _exams[idx].copyWith(attendanceCompleted: true);
    notifyListeners();
  }
}
