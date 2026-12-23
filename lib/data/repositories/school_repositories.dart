import '../services/api_client.dart';

/// Complete backend-ready repository layer for all school management modules.

class StudentRepository {
  final ApiClient _api;
  StudentRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchStudents({
    String? query,
    String? grade,
    String? className,
  }) async {
    final params = <String, String>{};
    if (query != null && query.isNotEmpty) params['q'] = query;
    if (grade != null && grade != 'همه') params['grade'] = grade;
    if (className != null && className != 'همه') params['class_name'] = className;

    final qs = Uri(queryParameters: params).query;
    final res = await _api.get('/students${qs.isNotEmpty ? '?$qs' : ''}');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> createStudent(Map<String, dynamic> payload) =>
      _api.post('/students', body: payload);

  Future<Map<String, dynamic>> transferStudent(String studentId, Map<String, dynamic> payload) =>
      _api.post('/students/$studentId/transfer', body: payload);
}

class AttendanceRepository {
  final ApiClient _api;
  AttendanceRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchSessionRecords(String sessionId) async {
    final res = await _api.get('/attendance/sessions/$sessionId/records');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> submitSession(String sessionId, List<Map<String, dynamic>> records) =>
      _api.post('/attendance/sessions/$sessionId/submit', body: {'records': records});

  Future<Map<String, dynamic>> updateRecordWithReason(String recordId, String status, String reason) =>
      _api.patch('/attendance/records/$recordId', body: {'status': status, 'reason': reason});

  Future<Map<String, dynamic>> submitJustification(Map<String, dynamic> payload) =>
      _api.post('/attendance/justifications', body: payload);
}

class EducationRepository {
  final ApiClient _api;
  EducationRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchGrades({required String className, required String subject}) async {
    final res = await _api.get('/education/grades?class_name=$className&subject=$subject');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> publishGrades(String className, String subject) =>
      _api.post('/education/grades/publish', body: {'class_name': className, 'subject': subject});

  Future<Map<String, dynamic>> submitAssignmentAnswer(String assignmentId, Map<String, dynamic> payload) =>
      _api.post('/education/assignments/$assignmentId/submit', body: payload);
}

class DisciplineRepository {
  final ApiClient _api;
  DisciplineRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchVisibleCases() async {
    final res = await _api.get('/discipline/cases');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> createCase(Map<String, dynamic> payload) =>
      _api.post('/discipline/cases', body: payload);

  Future<Map<String, dynamic>> submitExplanation(String caseId, String explanation) =>
      _api.post('/discipline/cases/$caseId/explanation', body: {'explanation': explanation});
}

class CommunicationsRepository {
  final ApiClient _api;
  CommunicationsRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchAnnouncements() async {
    final res = await _api.get('/communications/announcements');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> submitAdminRequest(Map<String, dynamic> payload) =>
      _api.post('/communications/requests', body: payload);

  Future<Map<String, dynamic>> sendOfficialMessage(Map<String, dynamic> payload) =>
      _api.post('/communications/messages', body: payload);
}

class ScheduleRepository {
  final ApiClient _api;
  ScheduleRepository(this._api);

  Future<List<Map<String, dynamic>>> fetchTimetable(String className) async {
    final res = await _api.get('/schedule/timetable?class_name=$className');
    return List<Map<String, dynamic>>.from(res['items'] ?? []);
  }

  Future<Map<String, dynamic>> bookFacility(Map<String, dynamic> payload) =>
      _api.post('/schedule/facilities/book', body: payload);
}

class ReportsRepository {
  final ApiClient _api;
  ReportsRepository(this._api);

  Future<Map<String, dynamic>> fetchSummaryReport({required String year, String? grade}) =>
      _api.get('/reports/summary?year=$year${grade != null ? '&grade=$grade' : ''}');

  Future<Map<String, dynamic>> exportReport(String reportTitle, String format) =>
      _api.post('/reports/export', body: {'title': reportTitle, 'format': format});
}

class SettingsRepository {
  final ApiClient _api;
  SettingsRepository(this._api);

  Future<Map<String, dynamic>> fetchSchoolConfig() => _api.get('/settings/school');

  Future<Map<String, dynamic>> triggerBackup() => _api.post('/settings/backup');
}
