import 'package:material_ui/material_ui.dart';

import '../models/models.dart';

/// Deterministic offline sample data for Greenfield Public School.
class SeedData {
  SeedData._();

  static const String schoolName = 'Greenfield Public School';
  static const String academicYear = '2026–27';
  static const String activeClassSection = 'Grade 10-A';

  static final StudentProfile activeStudent = StudentProfile(
    id: 'stu-01',
    name: 'Aarav Sharma',
    initials: 'AS',
    gradeSection: 'Grade 10-A',
    rollNumber: '10A-04',
    house: 'Emerald House',
    guardianName: 'Rajesh Sharma',
    guardianPhone: '+91 98201 44512',
    avatarColor: const Color(0xFF1E3A5F),
  );

  static const String teacherName = 'Ms. Kavita Rao';
  static const String teacherDepartment = 'Mathematics Department';

  static final List<StudentProfile> classRoster = [
    activeStudent,
    const StudentProfile(
      id: 'stu-02',
      name: 'Ananya Iyer',
      initials: 'AI',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-01',
      house: 'Sapphire House',
      guardianName: 'Suresh Iyer',
      guardianPhone: '+91 98402 11908',
      avatarColor: Color(0xFF0F766E),
    ),
    const StudentProfile(
      id: 'stu-03',
      name: 'Rohan Verma',
      initials: 'RV',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-02',
      house: 'Ruby House',
      guardianName: 'Neha Verma',
      guardianPhone: '+91 98111 77623',
      avatarColor: Color(0xFFB45309),
    ),
    const StudentProfile(
      id: 'stu-04',
      name: 'Priya Nair',
      initials: 'PN',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-03',
      house: 'Amber House',
      guardianName: 'Mohan Nair',
      guardianPhone: '+91 98950 32145',
      avatarColor: Color(0xFF6D28D9),
    ),
    const StudentProfile(
      id: 'stu-05',
      name: 'Kabir Patel',
      initials: 'KP',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-05',
      house: 'Emerald House',
      guardianName: 'Amit Patel',
      guardianPhone: '+91 98250 65432',
      avatarColor: Color(0xFF0369A1),
    ),
    const StudentProfile(
      id: 'stu-06',
      name: 'Meera Krishnan',
      initials: 'MK',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-06',
      house: 'Sapphire House',
      guardianName: 'Lakshmi Krishnan',
      guardianPhone: '+91 94440 88219',
      avatarColor: Color(0xFFBE185D),
    ),
    const StudentProfile(
      id: 'stu-07',
      name: 'Devika Joshi',
      initials: 'DJ',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-07',
      house: 'Ruby House',
      guardianName: 'Prakash Joshi',
      guardianPhone: '+91 98220 90112',
      avatarColor: Color(0xFF15803D),
    ),
    const StudentProfile(
      id: 'stu-08',
      name: 'Siddharth Menon',
      initials: 'SM',
      gradeSection: 'Grade 10-A',
      rollNumber: '10A-08',
      house: 'Amber House',
      guardianName: 'Ravi Menon',
      guardianPhone: '+91 98450 51923',
      avatarColor: Color(0xFF4338CA),
    ),
  ];

  static Map<String, AttendanceStatus> initialTeacherRollCall() => {
        'stu-01': AttendanceStatus.present,
        'stu-02': AttendanceStatus.present,
        'stu-03': AttendanceStatus.late,
        'stu-04': AttendanceStatus.present,
        'stu-05': AttendanceStatus.absent,
        'stu-06': AttendanceStatus.present,
        'stu-07': AttendanceStatus.present,
        'stu-08': AttendanceStatus.present,
      };

  static List<AttendanceDayRecord> attendanceHistory() {
    // December 2026 school days (Mon-Sat, excluding Sundays & winter break after 24th)
    return [
      AttendanceDayRecord(
        date: DateTime(2026, 12, 1),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 2),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 3),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 4),
        status: AttendanceStatus.late,
        note: 'School bus delayed by 15 mins due to fog.',
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 5),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 7),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 8),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 9),
        status: AttendanceStatus.absent,
        note: 'Medical leave — viral fever (note submitted).',
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 10),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 11),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 12),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 14),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 15),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 16),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 17),
        status: AttendanceStatus.late,
        note: 'Arrived during morning assembly.',
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 18),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 19),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 21),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 22),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 23),
        status: AttendanceStatus.present,
      ),
      AttendanceDayRecord(
        date: DateTime(2026, 12, 24),
        status: AttendanceStatus.present,
      ),
    ];
  }

  static const List<SubjectAttendanceSummary> subjectAttendance = [
    SubjectAttendanceSummary(
      subject: 'Mathematics',
      attended: 46,
      total: 48,
      color: Color(0xFF1E3A5F),
    ),
    SubjectAttendanceSummary(
      subject: 'Physics & Lab',
      attended: 39,
      total: 42,
      color: Color(0xFF0F766E),
    ),
    SubjectAttendanceSummary(
      subject: 'English Literature',
      attended: 36,
      total: 38,
      color: Color(0xFFB45309),
    ),
    SubjectAttendanceSummary(
      subject: 'Computer Science',
      attended: 29,
      total: 30,
      color: Color(0xFF4338CA),
    ),
    SubjectAttendanceSummary(
      subject: 'Social Studies',
      attended: 34,
      total: 38,
      color: Color(0xFFBE185D),
    ),
    SubjectAttendanceSummary(
      subject: 'Hindi',
      attended: 33,
      total: 36,
      color: Color(0xFF15803D),
    ),
  ];

  static const List<String> weekDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  static List<ClassPeriod> timetable() {
    const math = Color(0xFF1E3A5F);
    const sci = Color(0xFF0F766E);
    const eng = Color(0xFFB45309);
    const cs = Color(0xFF4338CA);
    const sst = Color(0xFFBE185D);
    const hin = Color(0xFF15803D);
    const pe = Color(0xFF0369A1);
    const brk = Color(0xFF64748B);

    List<ClassPeriod> buildDay(int day, List<List<dynamic>> items) {
      final times = [
        ('08:15', '09:00'),
        ('09:05', '09:50'),
        ('09:55', '10:40'),
        ('10:40', '11:05'), // Recess
        ('11:05', '11:50'),
        ('11:55', '12:40'),
        ('12:45', '13:30'),
      ];
      return List.generate(items.length, (i) {
        final entry = items[i];
        return ClassPeriod(
          id: 'p-$day-$i',
          dayIndex: day,
          periodNumber: i + 1,
          startTime: times[i].$1,
          endTime: times[i].$2,
          subject: entry[0] as String,
          teacher: entry[1] as String,
          room: entry[2] as String,
          color: entry[3] as Color,
          isBreak: entry[4] as bool,
        );
      });
    }

    return [
      ...buildDay(0, [
        ['Mathematics', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Physics', 'Mr. Vikram Mehta', 'Lab 1', sci, false],
        ['English Literature', 'Ms. Sunita Bose', 'Room 204', eng, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['Computer Science', 'Mr. Arjun Deshmukh', 'IT Lab 2', cs, false],
        ['Social Studies', 'Ms. Rekha Nair', 'Room 204', sst, false],
        ['Hindi', 'Mr. Rajesh Tiwari', 'Room 202', hin, false],
      ]),
      ...buildDay(1, [
        ['English Literature', 'Ms. Sunita Bose', 'Room 204', eng, false],
        ['Mathematics', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Chemistry', 'Dr. Pooja Kulkarni', 'Chem Lab', sci, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['Social Studies', 'Ms. Rekha Nair', 'Room 204', sst, false],
        ['Hindi', 'Mr. Rajesh Tiwari', 'Room 202', hin, false],
        ['Physical Education', 'Coach R. Singh', 'Sports Field', pe, false],
      ]),
      ...buildDay(2, [
        ['Physics Lab', 'Mr. Vikram Mehta', 'Lab 1', sci, false],
        ['Computer Science', 'Mr. Arjun Deshmukh', 'IT Lab 2', cs, false],
        ['Mathematics', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['English Literature', 'Ms. Sunita Bose', 'Room 204', eng, false],
        ['Biology', 'Dr. Pooja Kulkarni', 'Bio Lab', sci, false],
        ['Library & Reading', 'Ms. Anita George', 'Central Library', eng, false],
      ]),
      ...buildDay(3, [
        ['Social Studies', 'Ms. Rekha Nair', 'Room 204', sst, false],
        ['Mathematics', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Hindi', 'Mr. Rajesh Tiwari', 'Room 202', hin, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['Physics', 'Mr. Vikram Mehta', 'Room 204', sci, false],
        ['English Grammar', 'Ms. Sunita Bose', 'Room 204', eng, false],
        ['Art & Design', 'Ms. Maya Sen', 'Studio B', sst, false],
      ]),
      ...buildDay(4, [
        ['Mathematics', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Chemistry Lab', 'Dr. Pooja Kulkarni', 'Chem Lab', sci, false],
        ['Computer Science', 'Mr. Arjun Deshmukh', 'IT Lab 2', cs, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['Social Studies', 'Ms. Rekha Nair', 'Room 204', sst, false],
        ['English Literature', 'Ms. Sunita Bose', 'Room 204', eng, false],
        ['Club Activities', 'House Mentors', 'Activity Wing', pe, false],
      ]),
      ...buildDay(5, [
        ['Mathematics Revision', 'Ms. Kavita Rao', 'Room 204', math, false],
        ['Science Quiz Workshop', 'Mr. Vikram Mehta', 'Auditorium', sci, false],
        ['Robotics & Coding', 'Mr. Arjun Deshmukh', 'IT Lab 2', cs, false],
        ['Morning Recess', 'Campus Courtyard', 'Ground Floor', brk, true],
        ['Sports Practice', 'Coach R. Singh', 'Sports Field', pe, false],
      ]),
    ];
  }

  static List<HomeworkItem> homeworkItems() {
    final now = DateTime(2026, 12, 25);
    return [
      HomeworkItem(
        id: 'hw-1',
        subject: 'Mathematics',
        title: 'Quadratic Equations Practice Set 4.3',
        description:
            'Solve questions 1–12 using completing the square and the quadratic formula. Show all intermediate steps clearly in your notebook.',
        assignedBy: 'Ms. Kavita Rao',
        className: 'Grade 10-A',
        dueDate: now.add(const Duration(days: 2)),
        status: HomeworkStatus.pending,
        color: const Color(0xFF1E3A5F),
        attachmentsCount: 1,
      ),
      HomeworkItem(
        id: 'hw-2',
        subject: 'Physics',
        title: 'Ray Optics Lab Observation Sheet',
        description:
            'Plot the ray diagrams for a convex lens at 2F, between F and 2F, and inside F. Record focal length error percentage.',
        assignedBy: 'Mr. Vikram Mehta',
        className: 'Grade 10-A',
        dueDate: now.add(const Duration(days: 4)),
        status: HomeworkStatus.pending,
        color: const Color(0xFF0F766E),
        attachmentsCount: 2,
      ),
      HomeworkItem(
        id: 'hw-3',
        subject: 'English Literature',
        title: 'Analytical Essay: Theme of Resilience',
        description:
            'Write a 600-word essay comparing the protagonist’s turning point in Chapters 4 and 7. Include at least three textual citations.',
        assignedBy: 'Ms. Sunita Bose',
        className: 'Grade 10-A',
        dueDate: now.add(const Duration(days: 5)),
        status: HomeworkStatus.submitted,
        submissionNote: 'Uploaded PDF draft on Dec 24, 6:40 PM.',
        color: const Color(0xFFB45309),
        attachmentsCount: 1,
      ),
      HomeworkItem(
        id: 'hw-4',
        subject: 'Computer Science',
        title: 'Python Sorting Benchmark Script',
        description:
            'Implement insertion sort and merge sort, benchmark both on 1,000 and 10,000 random integers, and write a brief complexity note.',
        assignedBy: 'Mr. Arjun Deshmukh',
        className: 'Grade 10-A',
        dueDate: now.subtract(const Duration(days: 2)),
        status: HomeworkStatus.graded,
        grade: '19 / 20',
        submissionNote: 'Great benchmark charts and clean docstrings.',
        color: const Color(0xFF4338CA),
      ),
      HomeworkItem(
        id: 'hw-5',
        subject: 'Social Studies',
        title: 'Map Work: Major Industrial Corridors',
        description:
            'Mark and shade the five major industrial corridors on the outline map and add a legend summarizing key industries.',
        assignedBy: 'Ms. Rekha Nair',
        className: 'Grade 10-A',
        dueDate: now.add(const Duration(days: 6)),
        status: HomeworkStatus.pending,
        color: const Color(0xFFBE185D),
      ),
      HomeworkItem(
        id: 'hw-6',
        subject: 'Hindi',
        title: 'Paragraph Writing on Environmental Care',
        description:
            'Write a structured 200-word paragraph highlighting practical water conservation habits for school campuses.',
        assignedBy: 'Mr. Rajesh Tiwari',
        className: 'Grade 10-A',
        dueDate: now.subtract(const Duration(days: 4)),
        status: HomeworkStatus.graded,
        grade: 'A',
        submissionNote: 'Clear vocabulary and well-organized points.',
        color: const Color(0xFF15803D),
      ),
    ];
  }

  static const List<SubjectGrade> grades = [
    // Term 2
    SubjectGrade(
      subject: 'Mathematics',
      term: 'Term 2',
      score: 94,
      maxScore: 100,
      classAverage: 79,
      letterGrade: 'A+',
      teacherName: 'Ms. Kavita Rao',
      remark: 'Strong conceptual grasp in trigonometry and quadratics.',
      color: Color(0xFF1E3A5F),
      internalScore: 19,
      examScore: 75,
    ),
    SubjectGrade(
      subject: 'Science',
      term: 'Term 2',
      score: 91,
      maxScore: 100,
      classAverage: 76,
      letterGrade: 'A+',
      teacherName: 'Mr. Vikram Mehta',
      remark: 'Excellent lab precision and thorough analytical write-ups.',
      color: Color(0xFF0F766E),
      internalScore: 18,
      examScore: 73,
    ),
    SubjectGrade(
      subject: 'English',
      term: 'Term 2',
      score: 88,
      maxScore: 100,
      classAverage: 81,
      letterGrade: 'A',
      teacherName: 'Ms. Sunita Bose',
      remark: 'Thoughtful literary essays; keep polishing concise endings.',
      color: Color(0xFFB45309),
      internalScore: 18,
      examScore: 70,
    ),
    SubjectGrade(
      subject: 'Computer Sc.',
      term: 'Term 2',
      score: 96,
      maxScore: 100,
      classAverage: 83,
      letterGrade: 'A+',
      teacherName: 'Mr. Arjun Deshmukh',
      remark: 'Top of class in Python problem solving and algorithms.',
      color: Color(0xFF4338CA),
      internalScore: 20,
      examScore: 76,
    ),
    SubjectGrade(
      subject: 'Social Studies',
      term: 'Term 2',
      score: 84,
      maxScore: 100,
      classAverage: 77,
      letterGrade: 'A',
      teacherName: 'Ms. Rekha Nair',
      remark: 'Consistent participation; revise timeline dates before finals.',
      color: Color(0xFFBE185D),
      internalScore: 17,
      examScore: 67,
    ),
    SubjectGrade(
      subject: 'Hindi',
      term: 'Term 2',
      score: 86,
      maxScore: 100,
      classAverage: 78,
      letterGrade: 'A',
      teacherName: 'Mr. Rajesh Tiwari',
      remark: 'Good fluency in oral reading and neat written presentation.',
      color: Color(0xFF15803D),
      internalScore: 17,
      examScore: 69,
    ),
    // Term 1
    SubjectGrade(
      subject: 'Mathematics',
      term: 'Term 1',
      score: 89,
      maxScore: 100,
      classAverage: 77,
      letterGrade: 'A',
      teacherName: 'Ms. Kavita Rao',
      remark: 'Great accuracy; double-check signs in polynomial division.',
      color: Color(0xFF1E3A5F),
      internalScore: 18,
      examScore: 71,
    ),
    SubjectGrade(
      subject: 'Science',
      term: 'Term 1',
      score: 87,
      maxScore: 100,
      classAverage: 74,
      letterGrade: 'A',
      teacherName: 'Mr. Vikram Mehta',
      remark: 'Curious and attentive during practical demonstrations.',
      color: Color(0xFF0F766E),
      internalScore: 18,
      examScore: 69,
    ),
    SubjectGrade(
      subject: 'English',
      term: 'Term 1',
      score: 85,
      maxScore: 100,
      classAverage: 79,
      letterGrade: 'A',
      teacherName: 'Ms. Sunita Bose',
      remark: 'Expressive vocabulary and confident class discussions.',
      color: Color(0xFFB45309),
      internalScore: 17,
      examScore: 68,
    ),
    SubjectGrade(
      subject: 'Computer Sc.',
      term: 'Term 1',
      score: 92,
      maxScore: 100,
      classAverage: 80,
      letterGrade: 'A+',
      teacherName: 'Mr. Arjun Deshmukh',
      remark: 'Clean coding habits and quick debugging skills.',
      color: Color(0xFF4338CA),
      internalScore: 19,
      examScore: 73,
    ),
    SubjectGrade(
      subject: 'Social Studies',
      term: 'Term 1',
      score: 80,
      maxScore: 100,
      classAverage: 75,
      letterGrade: 'B+',
      teacherName: 'Ms. Rekha Nair',
      remark: 'Good map interpretation; add more structured essay points.',
      color: Color(0xFFBE185D),
      internalScore: 16,
      examScore: 64,
    ),
    SubjectGrade(
      subject: 'Hindi',
      term: 'Term 1',
      score: 82,
      maxScore: 100,
      classAverage: 76,
      letterGrade: 'B+',
      teacherName: 'Mr. Rajesh Tiwari',
      remark: 'Steady progress in grammar exercises this term.',
      color: Color(0xFF15803D),
      internalScore: 16,
      examScore: 66,
    ),
  ];

  static List<SchoolEvent> events() {
    return [
      SchoolEvent(
        id: 'ev-1',
        title: 'Winter Break',
        description:
            'School remains closed for the annual winter vacation. Regular classes resume on January 4, 2027 at 8:15 AM.',
        date: DateTime(2026, 12, 26),
        timeRange: 'All Day (Dec 26 – Jan 3)',
        location: 'Campus Closed',
        category: EventCategory.holiday,
        organizer: 'Administration',
      ),
      SchoolEvent(
        id: 'ev-2',
        title: 'Annual Science & Robotics Expo',
        description:
            'Students from Grades 6–12 showcase working models in renewable energy, robotics, and sustainable urban design. Parents are warmly invited.',
        date: DateTime(2027, 1, 9),
        timeRange: '09:30 AM – 01:30 PM',
        location: 'Main Auditorium & Atrium',
        category: EventCategory.academic,
        organizer: 'Science Department',
        isRsvped: true,
      ),
      SchoolEvent(
        id: 'ev-3',
        title: 'Parent–Teacher Conference (Term 2)',
        description:
            'Individual 15-minute progress reviews covering Term 2 assessments, attendance, and pre-board exam preparation plans.',
        date: DateTime(2027, 1, 16),
        timeRange: '08:30 AM – 12:30 PM',
        location: 'Grade 10-A Classroom (Room 204)',
        category: EventCategory.academic,
        organizer: 'Ms. Kavita Rao',
      ),
      SchoolEvent(
        id: 'ev-4',
        title: 'Inter-House Athletics Meet',
        description:
            'Track and field events including 100m sprint, 4x100m relay, long jump, and tug-of-war finals across all four houses.',
        date: DateTime(2027, 1, 22),
        timeRange: '08:00 AM – 02:00 PM',
        location: 'Greenfield Sports Ground',
        category: EventCategory.sports,
        organizer: 'Physical Education Dept.',
        isRsvped: true,
      ),
      SchoolEvent(
        id: 'ev-5',
        title: 'Republic Day Cultural Assembly',
        description:
            'Flag hoisting ceremony followed by choir performance, classical dance showcase, and student speeches.',
        date: DateTime(2027, 1, 26),
        timeRange: '08:00 AM – 10:30 AM',
        location: 'Central Quadrangle',
        category: EventCategory.cultural,
        organizer: 'Cultural Committee',
      ),
      SchoolEvent(
        id: 'ev-6',
        title: 'Pre-Board Mathematics Mock Exam',
        description:
            'Full-syllabus 3-hour timed practice exam under board guidelines. Bring geometry box and blue/black ballpoint pens.',
        date: DateTime(2027, 2, 3),
        timeRange: '09:00 AM – 12:15 PM',
        location: 'Exam Hall B',
        category: EventCategory.academic,
        organizer: 'Examination Cell',
      ),
    ];
  }

  static List<FeeInvoice> fees() {
    return [
      FeeInvoice(
        id: 'fee-1',
        title: 'Quarter 4 Tuition & Activity Fee',
        term: 'Jan – Mar 2027',
        amount: 24500,
        dueDate: DateTime(2027, 1, 15),
        status: FeeStatus.due,
        breakdown: const {
          'Tuition Fee': 18500,
          'Computer & Science Lab': 3200,
          'Library & Digital Portal': 1500,
          'Sports & Co-curricular': 1300,
        },
      ),
      FeeInvoice(
        id: 'fee-2',
        title: 'Annual Science Expo & Field Trip',
        term: 'Optional • Grade 10',
        amount: 1200,
        dueDate: DateTime(2027, 1, 20),
        status: FeeStatus.upcoming,
        breakdown: const {
          'Planetarium Visit Transport': 700,
          'Entry Pass & Workshop Kit': 500,
        },
      ),
      FeeInvoice(
        id: 'fee-3',
        title: 'Quarter 3 Tuition & Activity Fee',
        term: 'Oct – Dec 2026',
        amount: 24500,
        dueDate: DateTime(2026, 10, 15),
        status: FeeStatus.paid,
        paidOn: DateTime(2026, 10, 10),
        receiptNumber: 'GPS-2026-08412',
        paymentMethod: 'UPI • Auto-confirmed',
        breakdown: const {
          'Tuition Fee': 18500,
          'Computer & Science Lab': 3200,
          'Library & Digital Portal': 1500,
          'Sports & Co-curricular': 1300,
        },
      ),
      FeeInvoice(
        id: 'fee-4',
        title: 'Quarter 2 Tuition & Activity Fee',
        term: 'Jul – Sep 2026',
        amount: 24500,
        dueDate: DateTime(2026, 7, 15),
        status: FeeStatus.paid,
        paidOn: DateTime(2026, 7, 11),
        receiptNumber: 'GPS-2026-05298',
        paymentMethod: 'Net Banking',
        breakdown: const {
          'Tuition Fee': 18500,
          'Computer & Science Lab': 3200,
          'Library & Digital Portal': 1500,
          'Sports & Co-curricular': 1300,
        },
      ),
      FeeInvoice(
        id: 'fee-5',
        title: 'Quarter 1 Tuition & Admission Kit',
        term: 'Apr – Jun 2026',
        amount: 27800,
        dueDate: DateTime(2026, 4, 15),
        status: FeeStatus.paid,
        paidOn: DateTime(2026, 4, 8),
        receiptNumber: 'GPS-2026-01904',
        paymentMethod: 'Debit Card',
        breakdown: const {
          'Tuition Fee': 18500,
          'Computer & Science Lab': 3200,
          'Library & Digital Portal': 1500,
          'Annual Diary & ID Card': 1300,
          'Smart Classroom Subscription': 3300,
        },
      ),
    ];
  }

  static List<Announcement> notices() {
    return [
      Announcement(
        id: 'n-1',
        title: 'Winter Break Schedule & Reopening Date',
        body:
            'Winter vacation begins on Saturday, December 26, 2026. The school office will operate on reduced hours (10:00 AM – 1:00 PM) on weekdays. Classes for all grades resume on Monday, January 4, 2027 at regular morning timings.',
        author: 'Dr. Madhuri Kulkarni',
        authorRole: 'Principal',
        publishedAt: DateTime(2026, 12, 23, 14, 30),
        category: NoticeCategory.admin,
        isPinned: true,
        isRead: false,
      ),
      Announcement(
        id: 'n-2',
        title: 'Term 2 Report Cards Now Available',
        body:
            'Digital Term 2 assessments and subject teacher remarks have been published. Please review them in the Grades section before the upcoming Parent–Teacher Conference on January 16.',
        author: 'Examination Cell',
        authorRole: 'Academic Office',
        publishedAt: DateTime(2026, 12, 21, 10, 15),
        category: NoticeCategory.academic,
        isPinned: true,
        isRead: false,
      ),
      Announcement(
        id: 'n-3',
        title: 'Winter Uniform Guidelines from January',
        body:
            'Students are requested to wear the navy school blazer and full-sleeve pullover during morning assemblies throughout January. Sports uniforms are permitted only on scheduled PE days.',
        author: 'Administration Desk',
        authorRole: 'Student Affairs',
        publishedAt: DateTime(2026, 12, 18, 9, 0),
        category: NoticeCategory.urgent,
        isRead: true,
      ),
      Announcement(
        id: 'n-4',
        title: 'Registration Open: Science & Robotics Expo',
        body:
            'Teams of 2–3 students can register their project abstracts with the Science Department by January 4. Working prototypes will be evaluated by visiting engineers and alumni.',
        author: 'Mr. Vikram Mehta',
        authorRole: 'Head of Science',
        publishedAt: DateTime(2026, 12, 15, 16, 20),
        category: NoticeCategory.events,
        isRead: true,
      ),
      Announcement(
        id: 'n-5',
        title: 'Bus Route 4 Minor Stop Timing Update',
        body:
            'Due to ongoing road maintenance near Lakeview Circle, Bus Route 4 will depart 10 minutes earlier (7:20 AM) effective January 4 until further notice.',
        author: 'Transport Coordinator',
        authorRole: 'Operations',
        publishedAt: DateTime(2026, 12, 12, 11, 45),
        category: NoticeCategory.admin,
        isRead: true,
      ),
    ];
  }
}
