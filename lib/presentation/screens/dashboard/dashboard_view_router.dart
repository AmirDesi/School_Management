import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/user_model.dart';
import '../../providers/auth_provider.dart';
import 'principal_dashboard.dart';
import 'teacher_dashboard.dart';
import 'student_dashboard.dart';
import 'parent_dashboard.dart';
import 'vice_dashboards.dart';

class DashboardViewRouter extends StatelessWidget {
  const DashboardViewRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final activeRole = auth.currentUser?.activeRole ?? UserRoleType.principal;

    switch (activeRole) {
      case UserRoleType.principal:
        return const PrincipalDashboard();
      case UserRoleType.teacher:
        return const TeacherDashboard();
      case UserRoleType.student:
        return const StudentDashboard();
      case UserRoleType.parent:
        return const ParentDashboard();
      case UserRoleType.eduVice:
        return const EduViceDashboard();
      case UserRoleType.discipline:
        return const DisciplineDashboard();
      case UserRoleType.counselor:
        return const CounselorDashboard();
      case UserRoleType.execVice:
        return const ExecViceDashboard();
    }
  }
}
