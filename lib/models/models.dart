import 'package:material_ui/material_ui.dart';

/// User personas supported by the role switcher.
enum UserRole {
  student,
  parent,
  teacher;

  String get label {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.parent:
        return 'Parent';
      case UserRole.teacher:
        return 'Teacher';
    }
  }

  String get subtitle {
    switch (this) {
      case UserRole.student:
        return 'Grade 10 • Section A';
      case UserRole.parent:
        return 'Guardian of Aarav Sharma';
      case UserRole.teacher:
        return 'Mathematics • Class Teacher 10-A';
    }
  }

  IconData get icon {
    switch (this) {
      case UserRole.student:
        return Icons.school_outlined;
      case UserRole.parent:
        return Icons.family_restroom_outlined;
      case UserRole.teacher:
        return Icons.co_present_outlined;
    }
  }
}

/// Top-level modules accessible from navigation.
enum AppSection {
  dashboard,
  attendance,
  timetable,
  homework,
  grades,
  events,
  fees,
  notices;

  String get title {
    switch (this) {
      case AppSection.dashboard:
        return 'Dashboard';
      case AppSection.attendance:
        return 'Attendance';
      case AppSection.timetable:
        return 'Timetable';
      case AppSection.homework:
        return 'Homework';
      case AppSection.grades:
        return 'Grades';
      case AppSection.events:
        return 'Events';
      case AppSection.fees:
        return 'Fees';
      case AppSection.notices:
        return 'Notices';
    }
  }

  IconData get icon {
    switch (this) {
      case AppSection.dashboard:
        return Icons.dashboard_outlined;
      case AppSection.attendance:
        return Icons.fact_check_outlined;
      case AppSection.timetable:
        return Icons.calendar_view_week_outlined;
      case AppSection.homework:
        return Icons.assignment_outlined;
      case AppSection.grades:
        return Icons.bar_chart_outlined;
      case AppSection.events:
        return Icons.event_outlined;
      case AppSection.fees:
        return Icons.receipt_long_outlined;
      case AppSection.notices:
        return Icons.campaign_outlined;
    }
  }

  IconData get selectedIcon {
    switch (this) {
      case AppSection.dashboard:
        return Icons.dashboard_rounded;
      case AppSection.attendance:
        return Icons.fact_check_rounded;
      case AppSection.timetable:
        return Icons.calendar_view_week_rounded;
      case AppSection.homework:
        return Icons.assignment_rounded;
      case AppSection.grades:
        return Icons.bar_chart_rounded;
      case AppSection.events:
        return Icons.event_rounded;
      case AppSection.fees:
        return Icons.receipt_long_rounded;
      case AppSection.notices:
        return Icons.campaign_rounded;
    }
  }
}

enum AttendanceStatus {
  present,
  absent,
  late;

  String get label {
    switch (this) {
      case AttendanceStatus.present:
        return 'Present';
      case AttendanceStatus.absent:
        return 'Absent';
      case AttendanceStatus.late:
        return 'Late';
    }
  }

  String get shortLabel {
    switch (this) {
      case AttendanceStatus.present:
        return 'P';
      case AttendanceStatus.absent:
        return 'A';
      case AttendanceStatus.late:
        return 'L';
    }
  }
}

class StudentProfile {
  const StudentProfile({
    required this.id,
    required this.name,
    required this.initials,
    required this.gradeSection,
    required this.rollNumber,
    required this.house,
    required this.guardianName,
    required this.guardianPhone,
    required this.avatarColor,
  });

  final String id;
  final String name;
  final String initials;
  final String gradeSection;
  final String rollNumber;
  final String house;
  final String guardianName;
  final String guardianPhone;
  final Color avatarColor;
}

class AttendanceDayRecord {
  const AttendanceDayRecord({
    required this.date,
    required this.status,
    this.note,
  });

  final DateTime date;
  final AttendanceStatus status;
  final String? note;
}

class SubjectAttendanceSummary {
  const SubjectAttendanceSummary({
    required this.subject,
    required this.attended,
    required this.total,
    required this.color,
  });

  final String subject;
  final int attended;
  final int total;
  final Color color;

  double get percentage => total == 0 ? 100 : (attended / total) * 100;
}

class ClassPeriod {
  const ClassPeriod({
    required this.id,
    required this.dayIndex, // 0 = Mon .. 5 = Sat
    required this.periodNumber,
    required this.startTime,
    required this.endTime,
    required this.subject,
    required this.teacher,
    required this.room,
    required this.color,
    this.isBreak = false,
  });

  final String id;
  final int dayIndex;
  final int periodNumber;
  final String startTime;
  final String endTime;
  final String subject;
  final String teacher;
  final String room;
  final Color color;
  final bool isBreak;
}

enum HomeworkStatus {
  pending,
  submitted,
  graded;

  String get label {
    switch (this) {
      case HomeworkStatus.pending:
        return 'Pending';
      case HomeworkStatus.submitted:
        return 'Submitted';
      case HomeworkStatus.graded:
        return 'Graded';
    }
  }
}

class HomeworkItem {
  const HomeworkItem({
    required this.id,
    required this.subject,
    required this.title,
    required this.description,
    required this.assignedBy,
    required this.className,
    required this.dueDate,
    required this.status,
    required this.color,
    this.grade,
    this.submissionNote,
    this.attachmentsCount = 0,
  });

  final String id;
  final String subject;
  final String title;
  final String description;
  final String assignedBy;
  final String className;
  final DateTime dueDate;
  final HomeworkStatus status;
  final Color color;
  final String? grade;
  final String? submissionNote;
  final int attachmentsCount;

  HomeworkItem copyWith({
    HomeworkStatus? status,
    String? submissionNote,
    String? grade,
  }) {
    return HomeworkItem(
      id: id,
      subject: subject,
      title: title,
      description: description,
      assignedBy: assignedBy,
      className: className,
      dueDate: dueDate,
      status: status ?? this.status,
      color: color,
      grade: grade ?? this.grade,
      submissionNote: submissionNote ?? this.submissionNote,
      attachmentsCount: attachmentsCount,
    );
  }
}

class SubjectGrade {
  const SubjectGrade({
    required this.subject,
    required this.term,
    required this.score,
    required this.maxScore,
    required this.classAverage,
    required this.letterGrade,
    required this.teacherName,
    required this.remark,
    required this.color,
    required this.internalScore,
    required this.examScore,
  });

  final String subject;
  final String term;
  final double score;
  final double maxScore;
  final double classAverage;
  final String letterGrade;
  final String teacherName;
  final String remark;
  final Color color;
  final double internalScore;
  final double examScore;

  double get percentage => maxScore == 0 ? 0 : (score / maxScore) * 100;
}

enum EventCategory {
  academic,
  sports,
  cultural,
  holiday;

  String get label {
    switch (this) {
      case EventCategory.academic:
        return 'Academic';
      case EventCategory.sports:
        return 'Sports';
      case EventCategory.cultural:
        return 'Cultural';
      case EventCategory.holiday:
        return 'Holiday';
    }
  }
}

class SchoolEvent {
  const SchoolEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.timeRange,
    required this.location,
    required this.category,
    required this.organizer,
    this.isRsvped = false,
  });

  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String timeRange;
  final String location;
  final EventCategory category;
  final String organizer;
  final bool isRsvped;

  SchoolEvent copyWith({bool? isRsvped}) {
    return SchoolEvent(
      id: id,
      title: title,
      description: description,
      date: date,
      timeRange: timeRange,
      location: location,
      category: category,
      organizer: organizer,
      isRsvped: isRsvped ?? this.isRsvped,
    );
  }
}

enum FeeStatus {
  paid,
  due,
  upcoming;

  String get label {
    switch (this) {
      case FeeStatus.paid:
        return 'Paid';
      case FeeStatus.due:
        return 'Due';
      case FeeStatus.upcoming:
        return 'Upcoming';
    }
  }
}

class FeeInvoice {
  const FeeInvoice({
    required this.id,
    required this.title,
    required this.term,
    required this.amount,
    required this.dueDate,
    required this.status,
    required this.breakdown,
    this.paidOn,
    this.receiptNumber,
    this.paymentMethod,
  });

  final String id;
  final String title;
  final String term;
  final int amount;
  final DateTime dueDate;
  final FeeStatus status;
  final Map<String, int> breakdown;
  final DateTime? paidOn;
  final String? receiptNumber;
  final String? paymentMethod;

  FeeInvoice copyWith({
    FeeStatus? status,
    DateTime? paidOn,
    String? receiptNumber,
    String? paymentMethod,
  }) {
    return FeeInvoice(
      id: id,
      title: title,
      term: term,
      amount: amount,
      dueDate: dueDate,
      status: status ?? this.status,
      breakdown: breakdown,
      paidOn: paidOn ?? this.paidOn,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }
}

enum NoticeCategory {
  academic,
  admin,
  events,
  urgent;

  String get label {
    switch (this) {
      case NoticeCategory.academic:
        return 'Academic';
      case NoticeCategory.admin:
        return 'Admin';
      case NoticeCategory.events:
        return 'Events';
      case NoticeCategory.urgent:
        return 'Urgent';
    }
  }
}

class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.authorRole,
    required this.publishedAt,
    required this.category,
    this.isPinned = false,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final String author;
  final String authorRole;
  final DateTime publishedAt;
  final NoticeCategory category;
  final bool isPinned;
  final bool isRead;

  Announcement copyWith({bool? isRead, bool? isPinned}) {
    return Announcement(
      id: id,
      title: title,
      body: body,
      author: author,
      authorRole: authorRole,
      publishedAt: publishedAt,
      category: category,
      isPinned: isPinned ?? this.isPinned,
      isRead: isRead ?? this.isRead,
    );
  }
}
