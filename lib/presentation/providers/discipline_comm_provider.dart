import 'package:flutter/material.dart';
import '../../data/models/discipline_comm_model.dart';
import '../../data/models/user_model.dart';

class DisciplineCommProvider extends ChangeNotifier {
  final List<DisciplineCaseModel> _disciplineCases = [
    const DisciplineCaseModel(
      id: 'dc_01',
      caseNumber: '۱۴۰۵/۱۲',
      studentId: 'stu_03',
      studentName: 'پارسا محمدی',
      className: 'کلاس ۲۰۱',
      date: 'چهارشنبه ۴ آبان ۱۴۰۵',
      time: '۰۸:۲۰',
      location: 'حیاط مدرسه / کلاس ۲۰۱',
      category: 'تأخیرهای مکرر صبحگاهی',
      objectiveDescription:
          'دانش‌آموز در هفته اول آبان ۳ نوبت با تأخیر بیش از ۱۵ دقیقه در کلاس اول حاضر شده است.',
      confidentiality: ConfidentialityLevel.normal,
      assignedTo: 'حاج حسین کاظمی (مسئول انضباطی)',
      actionDeadline: 'سه‌شنبه ۱۰ آبان ۱۴۰۵',
      status: DisciplineCaseStatus.needsExplanation,
      sharedWithStudentAndParent: true,
      studentExplanation:
          'به دلیل جابه‌جایی خط اتوبوس مسیر منزل، زمان رسیدن به ایستگاه تغییر کرده است.',
      supportiveAction: 'برنامه‌ریزی زمان‌بندی صبحگاهی با دانش‌آموز و دعوت از ولی',
      auditLogs: [
        DisciplineAuditLog(
          timestamp: 'چهارشنبه ۴ آبان - ۰۹:۰۰',
          actorName: 'حاج حسین کاظمی',
          action: 'ثبت گزارش اولیه بی‌طرفانه و درخواست توضیح دانش‌آموز/والد',
        ),
        DisciplineAuditLog(
          timestamp: 'پنج‌شنبه ۵ آبان - ۱۱:۳۰',
          actorName: 'پارسا محمدی (دانش‌آموز)',
          action: 'ثبت توضیح دانش‌آموز در پرونده',
        ),
      ],
    ),
    const DisciplineCaseModel(
      id: 'dc_02',
      caseNumber: '۱۴۰۵/۱۴',
      studentId: 'stu_01',
      studentName: 'امیرعلی رضایی',
      className: 'کلاس ۲۰۱',
      date: 'دوشنبه ۲ آبان ۱۴۰۵',
      time: '۱۲:۱۵',
      location: 'آزمایشگاه شیمی',
      category: 'ایمنی تجهیزات آزمایشگاه',
      objectiveDescription:
          'عدم استفاده از عینک ایمنی در حین آزمایش تیتراسیون و نیاز به یادآوری نکات ایمنی.',
      confidentiality: ConfidentialityLevel.normal,
      assignedTo: 'حاج حسین کاظمی',
      actionDeadline: 'یکشنبه ۸ آبان ۱۴۰۵',
      status: DisciplineCaseStatus.closed,
      sharedWithStudentAndParent: true,
      studentExplanation: 'عینک ایمنی را در کلاس جا گذاشته بودم و بلافاصله تهیه کردم.',
      parentExplanation: 'با فرزندم درباره رعایت کامل ایمنی در آزمایشگاه صحبت شد.',
      supportiveAction: 'گفت‌وگوی آموزشی و یادآوری آیین‌نامه ایمنی آزمایشگاه',
      finalOutcome: 'پرونده با تعهد محترمانه و بدون کسر نمره انضباط بسته شد.',
      auditLogs: [
        DisciplineAuditLog(
          timestamp: 'دوشنبه ۲ آبان - ۱۲:۴۰',
          actorName: 'استاد کریمی (دبیر شیمی)',
          action: 'ثبت گزارش واقعه آزمایشگاه',
        ),
        DisciplineAuditLog(
          timestamp: 'سه‌شنبه ۳ آبان - ۱۰:۰۰',
          actorName: 'حاج حسین کاظمی',
          action: 'ثبت گفت‌وگوی آموزشی و بستن پرونده (مختومه)',
        ),
      ],
    ),
    const DisciplineCaseModel(
      id: 'dc_03',
      caseNumber: '۱۴۰۵/۱۵',
      studentId: 'stu_02',
      studentName: 'محمدامین کاوه',
      className: 'کلاس ۲۰۱',
      date: 'شنبه ۷ آبان ۱۴۰۵',
      time: '۱۰:۴۵',
      location: 'دفتر مشاوره',
      category: 'حمایت عاطفی و افت تمرکز',
      objectiveDescription:
          'درخواست گفت‌وگوی حمایتی مشاوره‌ای جهت مدیریت اضطراب امتحانات پیش‌رو.',
      confidentiality: ConfidentialityLevel.counselingOnly,
      assignedTo: 'سرکار خانم دکتر اکبری (مشاور)',
      actionDeadline: 'پنج‌شنبه ۱۲ آبان ۱۴۰۵',
      status: DisciplineCaseStatus.investigating,
      sharedWithStudentAndParent: false,
      supportiveAction: 'برگزاری جلسه مشاوره فردی و محرمانه با دانش‌آموز',
      auditLogs: [
        DisciplineAuditLog(
          timestamp: 'شنبه ۷ آبان - ۱۱:۰۰',
          actorName: 'دکتر اکبری (مشاور)',
          action: 'ایجاد پرونده محرمانه مشاوره‌ای',
        ),
      ],
    ),
  ];

  final List<AnnouncementModel> _announcements = [
    const AnnouncementModel(
      id: 'ann_01',
      title: 'جلسه مشترک شورای دبیران و برنامه‌ریزی امتحانات نوبت اول',
      body:
          'از تمامی دبیران محترم دعوت می‌شود روز سه‌شنبه ساعت ۱۵:۳۰ در سالن کنفرانس مدرسه جهت هماهنگی سرفصل‌های آزمون نوبت اول حضور به هم رسانند.',
      targetGroup: 'دبیران و کادر آموزشی',
      publisherName: 'دکتر محمدرضا صادقی (مدیر مدرسه)',
      publishedAt: 'شنبه ۷ آبان - ۰۹:۰۰',
      priority: NoticePriority.high,
      isReadByCurrentUser: false,
      readCount: 28,
      totalRecipients: 38,
    ),
    const AnnouncementModel(
      id: 'ann_02',
      title: 'اطلاعیه اردوی علمی پژوهش‌سرای خوارزمی (پایه دهم و یازدهم)',
      body:
          'اردوی علمی پژوهش‌سرا روز دوشنبه ۹ آبان از ساعت ۸:۰۰ تا ۱۳:۰۰ برگزار می‌گردد. رضایت‌نامه اولیا تا فردا تحویل دفتر گردد.',
      targetGroup: 'همه دانش‌آموزان و اولیا',
      publisherName: 'مهندس وحید مرادی (معاون آموزشی)',
      publishedAt: 'چهارشنبه ۴ آبان - ۱۱:۳۰',
      priority: NoticePriority.medium,
      isReadByCurrentUser: true,
      readCount: 382,
      totalRecipients: 450,
    ),
    const AnnouncementModel(
      id: 'ann_03',
      title: 'ساعات مجاز پاسخ‌گویی پیام‌های غیرفوری در سامانه',
      body:
          'به اطلاع اولیای گرامی می‌رساند پیام‌های رسمی و تیکت‌های آموزشی همه‌روزه در بازه ۷:۳۰ الی ۱۵:۰۰ توسط کادر و دبیران پاسخ داده می‌شوند.',
      targetGroup: 'همه مدرسه',
      publisherName: 'دفتر مدیریت مدرسه',
      publishedAt: '۱ آبان ۱۴۰۵',
      priority: NoticePriority.low,
      isReadByCurrentUser: true,
      readCount: 410,
      totalRecipients: 450,
    ),
  ];

  final List<OfficialMessageModel> _messages = [
    const OfficialMessageModel(
      id: 'msg_01',
      trackingCode: 'MSG-۴۰۵۰۱',
      category: 'آموزشی',
      subject: 'هماهنگی رفع اشکال درس فیزیک پیش از آزمون میان‌ترم',
      senderName: 'آقای رضا رضایی (ولی امیرعلی)',
      recipientRole: 'استاد علیرضا تقوی (دبیر فیزیک)',
      body:
          'با سلام، آیا امکان برگزاری یک جلسه کوتاه رفع اشکال برای مباحث قانون کولن در زنگ فوق‌برنامه وجود دارد؟',
      sentAt: 'پنج‌شنبه ۵ آبان - ۱۳:۱۰',
      status: TicketStatus.answered,
      replyText:
          'سلام و احترام؛ بله روز یکشنبه زنگ تفریح بزرگ و ساعت ۱۳:۳۰ جلسه رفع اشکال در کلاس ۲۰۱ برگزار می‌شود.',
      repliedBy: 'استاد علیرضا تقوی',
    ),
    const OfficialMessageModel(
      id: 'msg_02',
      trackingCode: 'MSG-۴۰۵۰۲',
      category: 'اداری',
      subject: 'پیگیری مدارک بیمه دانش‌آموزی',
      senderName: 'امیرعلی رضایی (دانش‌آموز)',
      recipientRole: 'معاون اجرایی / دفتر مدرسه',
      body: 'با سلام، لطفاً بفرمایید معرفی‌نامه بیمه تکمیلی از چه تاریخی آماده تحویل است؟',
      sentAt: 'شنبه ۷ آبان - ۰۹:۳۰',
      status: TicketStatus.open,
    ),
  ];

  final List<AdminRequestModel> _adminRequests = [
    const AdminRequestModel(
      id: 'req_01',
      trackingNumber: 'REQ-۱۴۰۵-۸۸',
      type: AdminRequestType.enrollmentCert,
      requesterName: 'امیرعلی رضایی',
      requesterRole: 'دانش‌آموز',
      studentName: 'امیرعلی رضایی (کلاس ۲۰۱)',
      details: 'درخواست صدور گواهی اشتغال به تحصیل جهت ارائه به سازمان نظام وظیفه / گذرنامه.',
      submittedAt: 'چهارشنبه ۴ آبان ۱۴۰۵',
      assignedHandler: 'آقای علی حسینی (معاون اجرایی)',
      status: AdminRequestStatus.inReview,
      historySteps: [
        'ثبت درخواست توسط دانش‌آموز (۴ آبان - ۱۰:۱۰)',
        'ارجاع خودکار به کارتابل معاونت اجرایی (۴ آبان - ۱۰:۱۰)',
      ],
    ),
    const AdminRequestModel(
      id: 'req_02',
      trackingNumber: 'REQ-۱۴۰۵-۹۱',
      type: AdminRequestType.meetingRequest,
      requesterName: 'آقای رضا رضایی',
      requesterRole: 'والد / سرپرست',
      studentName: 'امیرعلی رضایی (کلاس ۲۰۱)',
      details: 'درخواست ملاقات حضوری با خانم دکتر اکبری (مشاور) جهت بررسی برنامه‌ریزی کنکور.',
      submittedAt: 'پنج‌شنبه ۵ آبان ۱۴۰۵',
      assignedHandler: 'دکتر اکبری (مشاور)',
      status: AdminRequestStatus.completed,
      responseNote: 'نوبت جلسه برای دوشنبه ۹ آبان ساعت ۱۱:۰۰ در اتاق مشاوره ثبت شد.',
      historySteps: [
        'ثبت درخواست ملاقات توسط ولی (۵ آبان - ۰۸:۴۵)',
        'تأیید و تعیین ساعت جلسه توسط مشاور (۵ آبان - ۱۲:۱۵)',
      ],
    ),
  ];

  // Role-filtered Discipline Cases respecting strict confidentiality!
  List<DisciplineCaseModel> getVisibleCasesForRole(UserRoleType role) {
    return _disciplineCases.where((c) {
      if (role == UserRoleType.principal) return true;
      if (role == UserRoleType.counselor) {
        return c.confidentiality == ConfidentialityLevel.counselingOnly ||
            c.confidentiality == ConfidentialityLevel.normal;
      }
      if (role == UserRoleType.discipline || role == UserRoleType.execVice) {
        return c.confidentiality != ConfidentialityLevel.counselingOnly;
      }
      if (role == UserRoleType.student || role == UserRoleType.parent) {
        return c.studentId == 'stu_01' && c.sharedWithStudentAndParent;
      }
      return false;
    }).toList();
  }

  List<AnnouncementModel> get announcements => List.unmodifiable(_announcements);
  List<OfficialMessageModel> get messages => List.unmodifiable(_messages);
  List<AdminRequestModel> get adminRequests => List.unmodifiable(_adminRequests);

  // ==================== DISCIPLINE ACTIONS ====================
  void createDisciplineCase({
    required String studentId,
    required String studentName,
    required String className,
    required String location,
    required String category,
    required String objectiveDescription,
    required ConfidentialityLevel confidentiality,
    required String actorName,
  }) {
    final newCase = DisciplineCaseModel(
      id: 'dc_${DateTime.now().millisecondsSinceEpoch}',
      caseNumber: '۱۴۰۵/${16 + _disciplineCases.length}',
      studentId: studentId,
      studentName: studentName,
      className: className,
      date: 'شنبه ۷ آبان ۱۴۰۵',
      time: 'هم‌اکنون',
      location: location,
      category: category,
      objectiveDescription: objectiveDescription,
      confidentiality: confidentiality,
      assignedTo: confidentiality == ConfidentialityLevel.counselingOnly
          ? 'دکتر اکبری (مشاور)'
          : 'حاج حسین کاظمی (مسئول انضباطی)',
      actionDeadline: 'چهارشنبه ۱۱ آبان ۱۴۰۵',
      status: DisciplineCaseStatus.newCase,
      sharedWithStudentAndParent:
          confidentiality != ConfidentialityLevel.counselingOnly,
      auditLogs: [
        DisciplineAuditLog(
          timestamp: 'شنبه ۷ آبان - الان',
          actorName: actorName,
          action: 'ثبت گزارش بی‌طرفانه واقعه (${confidentiality.label})',
        ),
      ],
    );
    _disciplineCases.insert(0, newCase);
    notifyListeners();
  }

  void submitExplanation({
    required String caseId,
    required bool isParent,
    required String explanationText,
    required String actorName,
  }) {
    final idx = _disciplineCases.indexWhere((c) => c.id == caseId);
    if (idx == -1) return;

    final c = _disciplineCases[idx];
    final logs = [
      DisciplineAuditLog(
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        action: isParent ? 'ثبت توضیح والد/سرپرست' : 'ثبت توضیح دانش‌آموز',
      ),
      ...c.auditLogs,
    ];

    _disciplineCases[idx] = c.copyWith(
      studentExplanation: !isParent ? explanationText : c.studentExplanation,
      parentExplanation: isParent ? explanationText : c.parentExplanation,
      status: DisciplineCaseStatus.investigating,
      auditLogs: logs,
    );
    notifyListeners();
  }

  void updateCaseAction({
    required String caseId,
    required DisciplineCaseStatus newStatus,
    required String supportiveAction,
    String? finalOutcome,
    required String actorName,
  }) {
    final idx = _disciplineCases.indexWhere((c) => c.id == caseId);
    if (idx == -1) return;

    final c = _disciplineCases[idx];
    final logs = [
      DisciplineAuditLog(
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        action: 'تغییر وضعیت به «${newStatus.label}» • اقدام: $supportiveAction',
      ),
      ...c.auditLogs,
    ];

    _disciplineCases[idx] = c.copyWith(
      status: newStatus,
      supportiveAction: supportiveAction,
      finalOutcome: finalOutcome ?? c.finalOutcome,
      auditLogs: logs,
    );
    notifyListeners();
  }

  void submitCaseAppeal({
    required String caseId,
    required String appealText,
    required String actorName,
  }) {
    final idx = _disciplineCases.indexWhere((c) => c.id == caseId);
    if (idx == -1) return;

    final c = _disciplineCases[idx];
    final logs = [
      DisciplineAuditLog(
        timestamp: 'شنبه ۷ آبان - الان',
        actorName: actorName,
        action: 'ثبت درخواست بازبینی / اعتراض رسمی',
      ),
      ...c.auditLogs,
    ];

    _disciplineCases[idx] = c.copyWith(
      appealRequestText: appealText,
      status: DisciplineCaseStatus.investigating,
      auditLogs: logs,
    );
    notifyListeners();
  }

  // ==================== COMMUNICATION ACTIONS ====================
  void publishAnnouncement({
    required String title,
    required String body,
    required String targetGroup,
    required NoticePriority priority,
    required String publisherName,
  }) {
    _announcements.insert(
      0,
      AnnouncementModel(
        id: 'ann_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        body: body,
        targetGroup: targetGroup,
        publisherName: publisherName,
        publishedAt: 'شنبه ۷ آبان - الان',
        priority: priority,
        isReadByCurrentUser: true,
        readCount: 1,
        totalRecipients: 450,
      ),
    );
    notifyListeners();
  }

  void markAnnouncementRead(String id) {
    final idx = _announcements.indexWhere((a) => a.id == id);
    if (idx == -1 || _announcements[idx].isReadByCurrentUser) return;
    _announcements[idx] = _announcements[idx].copyWith(
      isReadByCurrentUser: true,
      readCount: _announcements[idx].readCount + 1,
    );
    notifyListeners();
  }

  void sendOfficialMessage({
    required String category,
    required String subject,
    required String recipientRole,
    required String body,
    required String senderName,
  }) {
    _messages.insert(
      0,
      OfficialMessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        trackingCode: 'MSG-۴۰۵${10 + _messages.length}',
        category: category,
        subject: subject,
        senderName: senderName,
        recipientRole: recipientRole,
        body: body,
        sentAt: 'شنبه ۷ آبان - الان',
      ),
    );
    notifyListeners();
  }

  void replyOfficialMessage({
    required String messageId,
    required String replyText,
    required String replierName,
  }) {
    final idx = _messages.indexWhere((m) => m.id == messageId);
    if (idx == -1) return;
    _messages[idx] = _messages[idx].copyWith(
      status: TicketStatus.answered,
      replyText: replyText,
      repliedBy: replierName,
    );
    notifyListeners();
  }

  void submitAdminRequest({
    required AdminRequestType type,
    required String requesterName,
    required String requesterRole,
    required String studentName,
    required String details,
  }) {
    _adminRequests.insert(
      0,
      AdminRequestModel(
        id: 'req_${DateTime.now().millisecondsSinceEpoch}',
        trackingNumber: 'REQ-۱۴۰۵-${95 + _adminRequests.length}',
        type: type,
        requesterName: requesterName,
        requesterRole: requesterRole,
        studentName: studentName,
        details: details,
        submittedAt: 'شنبه ۷ آبان - الان',
        assignedHandler: 'معاونت اجرایی / دفتر مدرسه',
        status: AdminRequestStatus.submitted,
        historySteps: [
          'ثبت درخواست توسط $requesterName (۷ آبان - الان)',
        ],
      ),
    );
    notifyListeners();
  }

  void resolveAdminRequest({
    required String requestId,
    required AdminRequestStatus newStatus,
    required String responseNote,
    required String handlerName,
  }) {
    final idx = _adminRequests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final current = _adminRequests[idx];
    _adminRequests[idx] = current.copyWith(
      status: newStatus,
      responseNote: responseNote,
      historySteps: [
        ...current.historySteps,
        '${newStatus.label} توسط $handlerName (۷ آبان - الان)',
      ],
    );
    notifyListeners();
  }
}
