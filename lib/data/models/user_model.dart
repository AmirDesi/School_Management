enum UserRoleType {
  principal('principal', 'مدیر مدرسه', 'مدیریت کلان، ناظر آموزشی و اجرایی'),
  eduVice('edu_vice', 'معاون آموزشی', 'برنامه‌ریزی، نمرات، غیبت‌ها و آزمون‌ها'),
  execVice('exec_vice', 'معاون اجرایی', 'ثبت‌نام، پرونده‌ها، امور اداری و گواهی‌ها'),
  discipline('discipline', 'مسئول انضباطی', 'رویدادها، تذکرات، جلسات و آیین‌نامه'),
  teacher('teacher', 'دبیر', 'کلاس‌ها، حضور و غیاب، نمرات و تکالیف'),
  counselor('counselor', 'مشاور / پرورشی', 'جلسات هدایت تحصیلی و مشاوره‌ای'),
  student('student', 'دانش‌آموز', 'برنامه هفتگی، تکالیف، کارنامه و وضعیت من'),
  parent('parent', 'والد / سرپرست', 'مشاهده وضعیت فرزند، غیبت‌ها و درخواست‌ها');

  final String code;
  final String title;
  final String description;

  const UserRoleType(this.code, this.title, this.description);

  static UserRoleType fromCode(String code) {
    return UserRoleType.values.firstWhere(
      (e) => e.code == code,
      orElse: () => UserRoleType.student,
    );
  }
}

class UserModel {
  final String id;
  final String fullName;
  final String nationalId;
  final String phoneNumber;
  final UserRoleType activeRole;
  final List<UserRoleType> availableRoles;
  final String avatarUrl;
  final String? gradeClass;
  final List<String>? childrenNames;
  final String? activeChild;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.nationalId,
    required this.phoneNumber,
    required this.activeRole,
    required this.availableRoles,
    this.avatarUrl = '',
    this.gradeClass,
    this.childrenNames,
    this.activeChild,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rolesRaw = (json['available_roles'] as List<dynamic>?) ?? ['student'];
    final parsedRoles = rolesRaw.map((r) => UserRoleType.fromCode(r.toString())).toList();
    final active = UserRoleType.fromCode(
      json['active_role']?.toString() ?? parsedRoles.first.code,
    );
    final children = (json['children_names'] as List<dynamic>?)
        ?.map((e) => e.toString())
        .toList();

    return UserModel(
      id: json['id']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? '',
      nationalId: json['national_id']?.toString() ?? '',
      phoneNumber: json['phone_number']?.toString() ?? '',
      activeRole: active,
      availableRoles: parsedRoles,
      avatarUrl: json['avatar_url']?.toString() ?? '',
      gradeClass: json['grade_class']?.toString(),
      childrenNames: children,
      activeChild: json['active_child']?.toString() ?? children?.firstOrNull,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'national_id': nationalId,
        'phone_number': phoneNumber,
        'active_role': activeRole.code,
        'available_roles': availableRoles.map((e) => e.code).toList(),
        'avatar_url': avatarUrl,
        'grade_class': gradeClass,
        'children_names': childrenNames,
        'active_child': activeChild,
      };

  UserModel copyWith({
    UserRoleType? activeRole,
    String? activeChild,
  }) {
    return UserModel(
      id: id,
      fullName: fullName,
      nationalId: nationalId,
      phoneNumber: phoneNumber,
      activeRole: activeRole ?? this.activeRole,
      availableRoles: availableRoles,
      avatarUrl: avatarUrl,
      gradeClass: gradeClass,
      childrenNames: childrenNames,
      activeChild: activeChild ?? this.activeChild,
    );
  }
}
