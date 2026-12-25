import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/models.dart';

/// Reactive offline state store powering all roles and modules.
class SchoolState extends ChangeNotifier {
  SchoolState() {
    _attendanceHistory = SeedData.attendanceHistory();
    _teacherRollCall = SeedData.initialTeacherRollCall();
    _timetable = SeedData.timetable();
    _homework = SeedData.homeworkItems();
    _events = SeedData.events();
    _fees = SeedData.fees();
    _notices = SeedData.notices();
  }

  UserRole _role = UserRole.student;
  AppSection _section = AppSection.dashboard;
  ThemeMode _themeMode = ThemeMode.light;
  DateTime _rollCallDate = DateTime(2026, 12, 24);
  bool _rollCallSaved = true;
  int _selectedTermIndex = 1; // 0 = Term 1, 1 = Term 2

  late List<AttendanceDayRecord> _attendanceHistory;
  late Map<String, AttendanceStatus> _teacherRollCall;
  late List<ClassPeriod> _timetable;
  late List<HomeworkItem> _homework;
  late List<SchoolEvent> _events;
  late List<FeeInvoice> _fees;
  late List<Announcement> _notices;
  int _receiptCounter = 8901;

  // Getters
  UserRole get role => _role;
  AppSection get section => _section;
  ThemeMode get themeMode => _themeMode;
  DateTime get rollCallDate => _rollCallDate;
  bool get rollCallSaved => _rollCallSaved;
  int get selectedTermIndex => _selectedTermIndex;
  String get selectedTermLabel => _selectedTermIndex == 0 ? 'Term 1' : 'Term 2';

  StudentProfile get activeStudent => SeedData.activeStudent;
  List<StudentProfile> get classRoster => SeedData.classRoster;
  List<AttendanceDayRecord> get attendanceHistory =>
      List.unmodifiable(_attendanceHistory);
  List<SubjectAttendanceSummary> get subjectAttendance =>
      SeedData.subjectAttendance;
  Map<String, AttendanceStatus> get teacherRollCall =>
      Map.unmodifiable(_teacherRollCall);
  List<ClassPeriod> get timetable => List.unmodifiable(_timetable);
  List<HomeworkItem> get homework => List.unmodifiable(_homework);
  List<SchoolEvent> get events => List.unmodifiable(_events);
  List<FeeInvoice> get fees => List.unmodifiable(_fees);
  List<Announcement> get notices => List.unmodifiable(_notices);

  // Derived metrics
  String get activeUserName {
    switch (_role) {
      case UserRole.student:
        return activeStudent.name;
      case UserRole.parent:
        return activeStudent.guardianName;
      case UserRole.teacher:
        return SeedData.teacherName;
    }
  }

  String get activeUserInitials {
    switch (_role) {
      case UserRole.student:
        return activeStudent.initials;
      case UserRole.parent:
        return 'RS';
      case UserRole.teacher:
        return 'KR';
    }
  }

  int get presentDays => _attendanceHistory
      .where((r) => r.status == AttendanceStatus.present)
      .length;

  int get lateDays =>
      _attendanceHistory.where((r) => r.status == AttendanceStatus.late).length;

  int get absentDays => _attendanceHistory
      .where((r) => r.status == AttendanceStatus.absent)
      .length;

  double get attendancePercentage {
    if (_attendanceHistory.isEmpty) return 100;
    final attended = presentDays + lateDays;
    return (attended / _attendanceHistory.length) * 100;
  }

  int get pendingHomeworkCount =>
      _homework.where((h) => h.status == HomeworkStatus.pending).length;

  int get unreadNoticesCount => _notices.where((n) => !n.isRead).length;

  int get totalFeesDue => _fees
      .where((f) => f.status == FeeStatus.due)
      .fold(0, (sum, f) => sum + f.amount);

  int get totalFeesPaid => _fees
      .where((f) => f.status == FeeStatus.paid)
      .fold(0, (sum, f) => sum + f.amount);

  int get totalFeesAnnual => _fees.fold(0, (sum, f) => sum + f.amount);

  List<SubjectGrade> get gradesForSelectedTerm =>
      SeedData.grades.where((g) => g.term == selectedTermLabel).toList();

  double get averagePercentageForTerm {
    final list = gradesForSelectedTerm;
    if (list.isEmpty) return 0;
    final total = list.fold<double>(0, (sum, g) => sum + g.percentage);
    return total / list.length;
  }

  List<ClassPeriod> periodsForDay(int dayIndex) =>
      _timetable.where((p) => p.dayIndex == dayIndex).toList();

  int get rollCallPresentCount => _teacherRollCall.values
      .where((s) => s == AttendanceStatus.present)
      .length;

  int get rollCallAbsentCount =>
      _teacherRollCall.values.where((s) => s == AttendanceStatus.absent).length;

  int get rollCallLateCount =>
      _teacherRollCall.values.where((s) => s == AttendanceStatus.late).length;

  // Actions
  void setRole(UserRole role) {
    if (_role == role) return;
    _role = role;
    notifyListeners();
  }

  void setSection(AppSection section) {
    if (_section == section) return;
    _section = section;
    notifyListeners();
  }

  void toggleThemeMode() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setSelectedTerm(int index) {
    if (_selectedTermIndex == index) return;
    _selectedTermIndex = index;
    notifyListeners();
  }

  void setRollCallDate(DateTime date) {
    _rollCallDate = date;
    notifyListeners();
  }

  void setStudentRollCall(String studentId, AttendanceStatus status) {
    _teacherRollCall[studentId] = status;
    _rollCallSaved = false;
    notifyListeners();
  }

  void markAllPresent() {
    for (final student in classRoster) {
      _teacherRollCall[student.id] = AttendanceStatus.present;
    }
    _rollCallSaved = false;
    notifyListeners();
  }

  void saveRollCall() {
    _rollCallSaved = true;
    // Reflect Aarav Sharma's status into the December history so switching roles stays consistent.
    final aaravStatus = _teacherRollCall[activeStudent.id];
    if (aaravStatus != null) {
      final idx = _attendanceHistory.indexWhere(
        (r) =>
            r.date.year == _rollCallDate.year &&
            r.date.month == _rollCallDate.month &&
            r.date.day == _rollCallDate.day,
      );
      if (idx >= 0) {
        _attendanceHistory[idx] = AttendanceDayRecord(
          date: _rollCallDate,
          status: aaravStatus,
          note: aaravStatus == AttendanceStatus.present
              ? null
              : 'Updated by ${SeedData.teacherName}',
        );
      }
    }
    notifyListeners();
  }

  void submitHomework(String id, {String? note}) {
    final idx = _homework.indexWhere((h) => h.id == id);
    if (idx == -1) return;
    _homework[idx] = _homework[idx].copyWith(
      status: HomeworkStatus.submitted,
      submissionNote:
          note?.trim().isNotEmpty == true ? note!.trim() : 'Marked done on Dec 25.',
    );
    notifyListeners();
  }

  void reopenHomework(String id) {
    final idx = _homework.indexWhere((h) => h.id == id);
    if (idx == -1) return;
    _homework[idx] = _homework[idx].copyWith(
      status: HomeworkStatus.pending,
    );
    notifyListeners();
  }

  void addHomework({
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
  }) {
    final colorMap = <String, Color>{
      'Mathematics': const Color(0xFF1E3A5F),
      'Physics': const Color(0xFF0F766E),
      'English Literature': const Color(0xFFB45309),
      'Computer Science': const Color(0xFF4338CA),
      'Social Studies': const Color(0xFFBE185D),
      'Hindi': const Color(0xFF15803D),
    };
    _homework.insert(
      0,
      HomeworkItem(
        id: 'hw-${DateTime.now().microsecondsSinceEpoch}',
        subject: subject,
        title: title,
        description: description,
        assignedBy: SeedData.teacherName,
        className: SeedData.activeClassSection,
        dueDate: dueDate,
        status: HomeworkStatus.pending,
        color: colorMap[subject] ?? const Color(0xFF1E3A5F),
      ),
    );
    notifyListeners();
  }

  void toggleEventRsvp(String eventId) {
    final idx = _events.indexWhere((e) => e.id == eventId);
    if (idx == -1) return;
    final current = _events[idx];
    _events[idx] = current.copyWith(isRsvped: !current.isRsvped);
    notifyListeners();
  }

  FeeInvoice? payFeeInvoice(String invoiceId, {required String method}) {
    final idx = _fees.indexWhere((f) => f.id == invoiceId);
    if (idx == -1) return null;
    _receiptCounter += 1;
    final updated = _fees[idx].copyWith(
      status: FeeStatus.paid,
      paidOn: DateTime(2026, 12, 25),
      receiptNumber: 'GPS-2026-0$_receiptCounter',
      paymentMethod: method,
    );
    _fees[idx] = updated;
    notifyListeners();
    return updated;
  }

  void markNoticeRead(String noticeId) {
    final idx = _notices.indexWhere((n) => n.id == noticeId);
    if (idx == -1 || _notices[idx].isRead) return;
    _notices[idx] = _notices[idx].copyWith(isRead: true);
    notifyListeners();
  }

  void markAllNoticesRead() {
    for (int i = 0; i < _notices.length; i++) {
      _notices[i] = _notices[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  void addAnnouncement({
    required String title,
    required String body,
    required NoticeCategory category,
    required bool isPinned,
  }) {
    _notices.insert(
      0,
      Announcement(
        id: 'n-${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        body: body,
        author: SeedData.teacherName,
        authorRole: 'Class Teacher • 10-A',
        publishedAt: DateTime(2026, 12, 25, 16, 20),
        category: category,
        isPinned: isPinned,
        isRead: false,
      ),
    );
    notifyListeners();
  }
}

/// InheritedNotifier scope for lightweight dependency injection.
class SchoolScope extends InheritedNotifier<SchoolState> {
  const SchoolScope({
    super.key,
    required SchoolState state,
    required super.child,
  }) : super(notifier: state);

  static SchoolState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SchoolScope>();
    assert(scope != null, 'No SchoolScope found in context.');
    return scope!.notifier!;
  }
}
