import 'package:flutter/material.dart';
import '../../data/models/student_model.dart';

class StudentProvider extends ChangeNotifier {
  final List<StudentModel> _students = [
    const StudentModel(
      id: 'stu_01',
      studentCode: '۴۰۵۱۱۰۱',
      fullName: 'امیرعلی رضایی',
      nationalId: '۰۰۵۶۷۸۹۰۱۲',
      grade: 'یازدهم',
      field: 'علوم تجربی',
      className: 'کلاس ۲۰۱',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.active,
      phoneNumber: '۰۹۱۲۵۵۵۶۶۷۷',
      address: 'تهران، خیابان شریعتی، کوچه شهید بهشتی، پلاک ۱۲',
      currentGpa: 19.45,
      absenceCount: 1,
      delayCount: 1,
      guardians: [
        GuardianContact(
          id: 'g_01',
          fullName: 'آقای رضا رضایی',
          relation: 'پدر',
          phoneNumber: '۰۹۱۲۶۶۶۷۷۸۸',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
        GuardianContact(
          id: 'g_02',
          fullName: 'خانم زهرا کریمی',
          relation: 'مادر',
          phoneNumber: '۰۹۱۲۷۷۷۸۸۹۹',
          isAuthorizedForInfo: true,
          isPrimaryContact: false,
        ),
      ],
      documents: [
        StudentDocument(
          id: 'doc_01',
          title: 'تصویر شناسنامه و کارت ملی',
          fileName: 'shenasnameh_rezaei.pdf',
          fileType: 'PDF',
          fileSize: '۱.۴ مگابایت',
          uploadDate: '۲۸ شهریور ۱۴۰۵',
          isVerified: true,
        ),
        StudentDocument(
          id: 'doc_02',
          title: 'کارنامه قبولی پایه دهم',
          fileName: 'karnameh_10_rezaei.pdf',
          fileType: 'PDF',
          fileSize: '۸۵۰ کیلوبایت',
          uploadDate: '۲۹ شهریور ۱۴۰۵',
          isVerified: true,
        ),
        StudentDocument(
          id: 'doc_03',
          title: 'پرونده سلامت و واکسیناسیون',
          fileName: 'health_form.jpg',
          fileType: 'JPG',
          fileSize: '۶۲۰ کیلوبایت',
          uploadDate: '۳ مهر ۱۴۰۵',
          isVerified: true,
        ),
      ],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'یازدهم',
          field: 'علوم تجربی',
          className: 'کلاس ۲۰۱',
          gpa: 19.45,
          note: 'ثبت‌نام قطعی و ادامه تحصیل (نیمسال اول)',
        ),
        AcademicHistoryItem(
          academicYear: '۱۴۰۳ - ۱۴۰۴',
          grade: 'دهم',
          field: 'علوم تجربی',
          className: 'کلاس ۱۰۱',
          gpa: 19.22,
          note: 'قبولی با رتبه ممتاز',
        ),
      ],
    ),
    const StudentModel(
      id: 'stu_02',
      studentCode: '۴۰۵۱۱۰۲',
      fullName: 'محمدامین کاوه',
      nationalId: '۰۰۶۱۲۳۴۵۶۷',
      grade: 'یازدهم',
      field: 'علوم تجربی',
      className: 'کلاس ۲۰۱',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.active,
      phoneNumber: '۰۹۳۵۱۱۱۲۲۳۳',
      address: 'تهران، سعادت‌آباد، بلوار دریا، پلاک ۴۵',
      currentGpa: 18.75,
      absenceCount: 2,
      delayCount: 0,
      guardians: [
        GuardianContact(
          id: 'g_03',
          fullName: 'آقای محسن کاوه',
          relation: 'پدر',
          phoneNumber: '۰۹۱۲۳۳۳۴۴۱۱',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: [
        StudentDocument(
          id: 'doc_04',
          title: 'تصویر شناسنامه',
          fileName: 'kaveh_id.pdf',
          fileType: 'PDF',
          fileSize: '۱.۱ مگابایت',
          uploadDate: '۲۵ شهریور ۱۴۰۵',
          isVerified: true,
        ),
      ],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'یازدهم',
          field: 'علوم تجربی',
          className: 'کلاس ۲۰۱',
          gpa: 18.75,
          note: 'ثبت‌نام قطعی',
        ),
      ],
    ),
    const StudentModel(
      id: 'stu_03',
      studentCode: '۴۰۵۱۱۰۳',
      fullName: 'پارسا محمدی',
      nationalId: '۰۰۷۲۳۴۵۶۷۸',
      grade: 'یازدهم',
      field: 'علوم تجربی',
      className: 'کلاس ۲۰۱',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.pendingDocs,
      phoneNumber: '۰۹۱۹۴۴۴۵۵۶۶',
      address: 'تهران، ونک، خیابان ملاصدرا، پلاک ۸',
      currentGpa: 17.90,
      absenceCount: 3,
      delayCount: 2,
      guardians: [
        GuardianContact(
          id: 'g_04',
          fullName: 'خانم مریم شریفی',
          relation: 'مادر (سرپرست قانونی)',
          phoneNumber: '۰۹۱۲۸۸۸۹۹۱۱',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: [
        StudentDocument(
          id: 'doc_05',
          title: 'گواهی اشتغال به تحصیل موقت',
          fileName: 'temp_cert.pdf',
          fileType: 'PDF',
          fileSize: '۴۱۰ کیلوبایت',
          uploadDate: '۱ مهر ۱۴۰۵',
          isVerified: false,
        ),
      ],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'یازدهم',
          field: 'علوم تجربی',
          className: 'کلاس ۲۰۱',
          gpa: 17.90,
          note: 'ثبت‌نام مشروط به تحویل اصل پرونده سلامت',
        ),
      ],
    ),
    const StudentModel(
      id: 'stu_04',
      studentCode: '۴۰۵۱۲۰۱',
      fullName: 'علی‌اکبر اکبری',
      nationalId: '۰۰۸۳۴۵۶۷۸۹',
      grade: 'دوازدهم',
      field: 'ریاضی و فیزیک',
      className: 'کلاس ۳۰۲',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.active,
      phoneNumber: '۰۹۱۰۷۷۷۶۶۵۵',
      address: 'تهران، یوسف‌آباد، خیابان اسدآبادی، پلاک ۱۰۲',
      currentGpa: 19.68,
      absenceCount: 0,
      delayCount: 1,
      guardians: [
        GuardianContact(
          id: 'g_05',
          fullName: 'دکتر حسن اکبری',
          relation: 'پدر',
          phoneNumber: '۰۹۱۲۱۱۲۲۳۳۴',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: [
        StudentDocument(
          id: 'doc_06',
          title: 'شناسنامه و کارت ملی',
          fileName: 'akbari_docs.pdf',
          fileType: 'PDF',
          fileSize: '۱.۶ مگابایت',
          uploadDate: '۲۰ شهریور ۱۴۰۵',
          isVerified: true,
        ),
      ],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'دوازدهم',
          field: 'ریاضی و فیزیک',
          className: 'کلاس ۳۰۲',
          gpa: 19.68,
          note: 'رتبه اول پایه دوازدهم ریاضی',
        ),
      ],
    ),
    const StudentModel(
      id: 'stu_05',
      studentCode: '۴۰۵۱۰۱۴',
      fullName: 'سپهر فرهادی',
      nationalId: '۰۰۹۴۵۶۷۸۹۰',
      grade: 'دهم',
      field: 'علوم تجربی',
      className: 'کلاس ۱۰۱',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.active,
      phoneNumber: '۰۹۳۸۹۹۹۸۸۷۷',
      address: 'تهران، جردن، خیابان ناهید شرقی، پلاک ۱۷',
      currentGpa: 18.40,
      absenceCount: 1,
      delayCount: 0,
      guardians: [
        GuardianContact(
          id: 'g_06',
          fullName: 'آقای فرهاد فرهادی',
          relation: 'پدر',
          phoneNumber: '۰۹۱۲۹۹۹۱۲۱۲',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: [],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'دهم',
          field: 'علوم تجربی',
          className: 'کلاس ۱۰۱',
          gpa: 18.40,
          note: 'ورودی جدید پایه دهم',
        ),
      ],
    ),
    const StudentModel(
      id: 'stu_06',
      studentCode: '۴۰۵۱۱۰۹',
      fullName: 'کیانوش نادری',
      nationalId: '۰۰۹۹۸۸۷۷۶۶',
      grade: 'یازدهم',
      field: 'علوم انسانی',
      className: 'کلاس ۲۰۳',
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.transferred,
      phoneNumber: '۰۹۱۲۳۴۵۱۲۳۴',
      address: 'تهران، پونک، بلوار عدل، پلاک ۵',
      currentGpa: 17.50,
      absenceCount: 4,
      delayCount: 2,
      guardians: [
        GuardianContact(
          id: 'g_07',
          fullName: 'آقای بهرام نادری',
          relation: 'پدر',
          phoneNumber: '۰۹۱۲۲۲۳۳۴۴۵',
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: [],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: 'یازدهم',
          field: 'علوم انسانی',
          className: 'کلاس ۲۰۳',
          gpa: 17.50,
          note: 'صدور نامه انتقالی به دبیرستان علامه طباطبایی',
        ),
      ],
    ),
  ];

  // Filter States
  String _searchQuery = '';
  String _selectedGrade = 'همه';
  String _selectedClass = 'همه';
  EnrollmentStatus? _selectedStatus;

  String get searchQuery => _searchQuery;
  String get selectedGrade => _selectedGrade;
  String get selectedClass => _selectedClass;
  EnrollmentStatus? get selectedStatus => _selectedStatus;

  List<StudentModel> get allStudents => List.unmodifiable(_students);

  List<StudentModel> get filteredStudents {
    return _students.where((s) {
      final matchesSearch = _searchQuery.isEmpty ||
          s.fullName.contains(_searchQuery) ||
          s.studentCode.contains(_searchQuery) ||
          s.nationalId.contains(_searchQuery);

      final matchesGrade = _selectedGrade == 'همه' || s.grade == _selectedGrade;
      final matchesClass = _selectedClass == 'همه' || s.className == _selectedClass;
      final matchesStatus = _selectedStatus == null || s.status == _selectedStatus;

      return matchesSearch && matchesGrade && matchesClass && matchesStatus;
    }).toList();
  }

  List<String> get availableGrades => ['همه', 'دهم', 'یازدهم', 'دوازدهم'];
  List<String> get availableClasses => ['همه', 'کلاس ۱۰۱', 'کلاس ۲۰۱', 'کلاس ۲۰۳', 'کلاس ۳۰۲'];

  void setSearchQuery(String query) {
    _searchQuery = query.trim();
    notifyListeners();
  }

  void setGradeFilter(String grade) {
    _selectedGrade = grade;
    notifyListeners();
  }

  void setClassFilter(String className) {
    _selectedClass = className;
    notifyListeners();
  }

  void setStatusFilter(EnrollmentStatus? status) {
    _selectedStatus = status;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedGrade = 'همه';
    _selectedClass = 'همه';
    _selectedStatus = null;
    notifyListeners();
  }

  void addStudent({
    required String fullName,
    required String nationalId,
    required String grade,
    required String field,
    required String className,
    required String phoneNumber,
    required String guardianName,
    required String guardianPhone,
  }) {
    final newCode = '۴۰۵۱${110 + _students.length}';
    final newStudent = StudentModel(
      id: 'stu_0${_students.length + 1}',
      studentCode: newCode,
      fullName: fullName,
      nationalId: nationalId,
      grade: grade,
      field: field,
      className: className,
      academicYear: '۱۴۰۴ - ۱۴۰۵',
      status: EnrollmentStatus.active,
      phoneNumber: phoneNumber,
      address: 'تهران (ثبت‌شده در پرونده جدید)',
      guardians: [
        GuardianContact(
          id: 'g_new_${_students.length + 1}',
          fullName: guardianName,
          relation: 'پدر / سرپرست',
          phoneNumber: guardianPhone,
          isAuthorizedForInfo: true,
          isPrimaryContact: true,
        ),
      ],
      documents: const [],
      academicHistory: [
        AcademicHistoryItem(
          academicYear: '۱۴۰۴ - ۱۴۰۵',
          grade: grade,
          field: field,
          className: className,
          note: 'ثبت‌نام جدید در سامانه',
        ),
      ],
    );

    _students.insert(0, newStudent);
    notifyListeners();
  }

  void transferStudent({
    required String studentId,
    required String newGrade,
    required String newField,
    required String newClassName,
    required String reason,
  }) {
    final idx = _students.indexWhere((s) => s.id == studentId);
    if (idx == -1) return;

    final current = _students[idx];
    final updatedHistory = [
      AcademicHistoryItem(
        academicYear: current.academicYear,
        grade: newGrade,
        field: newField,
        className: newClassName,
        gpa: current.currentGpa,
        note: 'انتقال از ${current.className} (${current.field}) به $newClassName • علت: $reason',
      ),
      ...current.academicHistory,
    ];

    _students[idx] = current.copyWith(
      grade: newGrade,
      field: newField,
      className: newClassName,
      academicHistory: updatedHistory,
    );
    notifyListeners();
  }

  void addDocument({
    required String studentId,
    required String title,
    required String fileName,
    required String fileType,
    required String fileSize,
  }) {
    final idx = _students.indexWhere((s) => s.id == studentId);
    if (idx == -1) return;

    final current = _students[idx];
    final newDoc = StudentDocument(
      id: 'doc_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      fileName: fileName,
      fileType: fileType,
      fileSize: fileSize,
      uploadDate: '۷ آبان ۱۴۰۵',
      isVerified: true,
    );

    _students[idx] = current.copyWith(
      documents: [newDoc, ...current.documents],
      status: current.status == EnrollmentStatus.pendingDocs
          ? EnrollmentStatus.active
          : current.status,
    );
    notifyListeners();
  }

  void addGuardian({
    required String studentId,
    required String fullName,
    required String relation,
    required String phoneNumber,
    required bool isAuthorizedForInfo,
  }) {
    final idx = _students.indexWhere((s) => s.id == studentId);
    if (idx == -1) return;

    final current = _students[idx];
    final newGuardian = GuardianContact(
      id: 'g_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      relation: relation,
      phoneNumber: phoneNumber,
      isAuthorizedForInfo: isAuthorizedForInfo,
      isPrimaryContact: false,
    );

    _students[idx] = current.copyWith(
      guardians: [...current.guardians, newGuardian],
    );
    notifyListeners();
  }
}
