import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:school_app/app.dart';
import 'package:school_app/models/models.dart';
import 'package:school_app/state/school_state.dart';

void main() {
  testWidgets('renders dashboard and navigates across all modules on desktop',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = SchoolState();
    await tester.pumpWidget(SchoolApp(initialState: state));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Aarav'), findsOneWidget);
    expect(find.text('Greenfield Public School'), findsOneWidget);

    // Navigate via rail to Grades and toggle Term 1
    await tester.tap(find.text('Grades').first);
    await tester.pumpAndSettle();
    expect(find.text('Performance vs Class Average'), findsOneWidget);
    await tester.tap(find.text('Term 1'));
    await tester.pumpAndSettle();
    expect(state.selectedTermLabel, 'Term 1');

    // Navigate to Fees and pay due invoice
    await tester.tap(find.text('Fees').first);
    await tester.pumpAndSettle();
    final initialDue = state.totalFeesDue;
    expect(initialDue, greaterThan(0));
    await tester.tap(find.text('Pay Now (Demo)').first);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Pay ₹').last);
    await tester.pumpAndSettle();
    expect(state.totalFeesDue, 0);

    // Navigate to Events
    await tester.tap(find.text('Events').first);
    await tester.pumpAndSettle();
    expect(find.text('Annual Science & Robotics Expo'), findsOneWidget);

    // Navigate to Notices and mark all read
    await tester.tap(find.text('Notices').first);
    await tester.pumpAndSettle();
    expect(state.unreadNoticesCount, greaterThan(0));
    await tester.tap(find.textContaining('Mark all read'));
    await tester.pumpAndSettle();
    expect(state.unreadNoticesCount, 0);
  });

  testWidgets('role switcher updates dashboard and teacher roll call works',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = SchoolState();
    await tester.pumpWidget(SchoolApp(initialState: state));
    await tester.pumpAndSettle();

    // Open role switcher chip and select Teacher
    await tester.tap(find.text('Student'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Teacher'));
    await tester.pumpAndSettle();

    expect(state.role, UserRole.teacher);
    expect(find.text('Welcome, Ms. Kavita Rao'), findsOneWidget);

    // Go to Attendance via bottom bar and mark all present
    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();
    expect(find.text('Roll Call • Grade 10-A'), findsOneWidget);
    await tester.tap(find.text('Mark all present'));
    await tester.pumpAndSettle();
    expect(state.rollCallAbsentCount, 0);

    final saveBtn = find.text('Save Attendance Register');
    await tester.ensureVisible(saveBtn);
    await tester.pumpAndSettle();
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();
    expect(state.rollCallSaved, isTrue);
  });

  testWidgets('homework submission updates pending count', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = SchoolState();
    await tester.pumpWidget(SchoolApp(initialState: state));
    await tester.pumpAndSettle();

    final initialPending = state.pendingHomeworkCount;
    await tester.tap(find.text('Homework'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Quadratic Equations Practice Set 4.3'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as Submitted'));
    await tester.pumpAndSettle();

    expect(state.pendingHomeworkCount, initialPending - 1);
  });
}
