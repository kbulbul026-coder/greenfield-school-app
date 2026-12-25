import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Attendance screen: calendar & subject analytics for Student/Parent,
/// and interactive roll-call marking for Teacher.
class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    return state.role == UserRole.teacher
        ? _TeacherRollCallView(state: state)
        : _StudentAttendanceView(state: state);
  }
}

class _StudentAttendanceView extends StatelessWidget {
  const _StudentAttendanceView({required this.state});

  final SchoolState state;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    final historyByDay = <int, AttendanceDayRecord>{
      for (final r in state.attendanceHistory) r.date.day: r,
    };
    final notedDays = state.attendanceHistory
        .where((r) => r.status != AttendanceStatus.present || r.note != null)
        .toList()
        .reversed
        .toList();

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Wrap(
                  spacing: 24,
                  runSpacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AttendanceRing(
                      present: state.presentDays,
                      late: state.lateDays,
                      absent: state.absentDays,
                    ),
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 180, maxWidth: 420),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'December 2026 Summary',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${state.activeStudent.name} • ${state.activeStudent.gradeSection}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: subtle),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 14,
                            runSpacing: 10,
                            children: [
                              _CountChip(
                                label: 'Present',
                                count: state.presentDays,
                                color: AppTheme.successGreen,
                              ),
                              _CountChip(
                                label: 'Late',
                                count: state.lateDays,
                                color: AppTheme.warningAmber,
                              ),
                              _CountChip(
                                label: 'Absent',
                                count: state.absentDays,
                                color: AppTheme.dangerRose,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Monthly Calendar • Dec 2026'),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: const ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                          .map(
                            (d) => Expanded(
                              child: Center(
                                child: Text(
                                  d,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    // Dec 1, 2026 is a Tuesday (weekday = 2 -> leading offset 1)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 32,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                        childAspectRatio: 1.05,
                      ),
                      itemBuilder: (context, index) {
                        if (index == 0) return const SizedBox.shrink();
                        final day = index;
                        final record = historyByDay[day];
                        final date = DateTime(2026, 12, day);
                        final isWeekend = date.weekday == DateTime.sunday;
                        final Color bg;
                        final Color fg;

                        if (record != null) {
                          final base = attendanceColor(record.status);
                          bg = base.withValues(alpha: 0.16);
                          fg = base;
                        } else if (isWeekend || day >= 26) {
                          bg = Colors.transparent;
                          fg = subtle.withValues(alpha: 0.55);
                        } else {
                          bg = AppFormat.borderColor(context)
                              .withValues(alpha: 0.4);
                          fg = subtle;
                        }

                        return InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: record == null
                              ? null
                              : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${AppFormat.dayAndDate(record.date)}: ${record.status.label}'
                                        '${record.note != null ? ' — ${record.note}' : ''}',
                                      ),
                                    ),
                                  );
                                },
                          child: Container(
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(10),
                              border: day == 25
                                  ? Border.all(
                                      color: Theme.of(context).colorScheme.primary,
                                      width: 1.5,
                                    )
                                  : null,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '$day',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: record != null
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: fg,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 14,
                      runSpacing: 6,
                      children: [
                        _MiniLegend(
                          color: AppTheme.successGreen,
                          label: 'Present',
                        ),
                        _MiniLegend(
                          color: AppTheme.warningAmber,
                          label: 'Late',
                        ),
                        _MiniLegend(
                          color: AppTheme.dangerRose,
                          label: 'Absent',
                        ),
                        _MiniLegend(
                          color: subtle.withValues(alpha: 0.5),
                          label: 'Holiday / Sunday',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Subject-Wise Attendance'),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: List.generate(state.subjectAttendance.length, (i) {
                  final item = state.subjectAttendance[i];
                  return Column(
                    children: [
                      if (i > 0) const Divider(),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.subject,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${item.attended}/${item.total}  (${item.percentage.toStringAsFixed(0)}%)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: item.percentage >= 90
                                            ? AppTheme.successGreen
                                            : AppTheme.warningAmber,
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: item.percentage / 100,
                                minHeight: 7,
                                color: item.color,
                                backgroundColor: AppFormat.borderColor(context)
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
            if (notedDays.isNotEmpty) ...[
              const SizedBox(height: 20),
              const SectionHeader(title: 'Absences & Late Notes'),
              const SizedBox(height: 10),
              ...notedDays.map(
                (record) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: attendanceColor(record.status)
                            .withValues(alpha: 0.14),
                        child: Text(
                          record.status.shortLabel,
                          style: TextStyle(
                            color: attendanceColor(record.status),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      title: Text(
                        AppFormat.dayAndDate(record.date),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        record.note ?? 'Recorded by class teacher',
                      ),
                      trailing: StatusBadge(
                        label: record.status.label,
                        color: attendanceColor(record.status),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TeacherRollCallView extends StatelessWidget {
  const _TeacherRollCallView({required this.state});

  final SchoolState state;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Roll Call • ${SeedData.activeClassSection}',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                AppFormat.dayAndDate(state.rollCallDate),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: subtle),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(
                          label: state.rollCallSaved ? 'Saved' : 'Unsaved',
                          color: state.rollCallSaved
                              ? AppTheme.successGreen
                              : AppTheme.warningAmber,
                          icon: state.rollCallSaved
                              ? Icons.check_circle_outline_rounded
                              : Icons.edit_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _CountChip(
                          label: 'Present',
                          count: state.rollCallPresentCount,
                          color: AppTheme.successGreen,
                        ),
                        _CountChip(
                          label: 'Late',
                          count: state.rollCallLateCount,
                          color: AppTheme.warningAmber,
                        ),
                        _CountChip(
                          label: 'Absent',
                          count: state.rollCallAbsentCount,
                          color: AppTheme.dangerRose,
                        ),
                        TextButton.icon(
                          onPressed: state.markAllPresent,
                          icon: const Icon(Icons.done_all_rounded, size: 18),
                          label: const Text('Mark all present'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Column(
                children: List.generate(state.classRoster.length, (i) {
                  final student = state.classRoster[i];
                  final status = state.teacherRollCall[student.id] ??
                      AttendanceStatus.present;
                  return Column(
                    children: [
                      if (i > 0) const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            InitialsAvatar(
                              initials: student.initials,
                              color: student.avatarColor,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    student.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    'Roll ${student.rollNumber} • ${student.house}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: AttendanceStatus.values.map((option) {
                                final selected = status == option;
                                final color = attendanceColor(option);
                                return Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(10),
                                    onTap: () => state.setStudentRollCall(
                                      student.id,
                                      option,
                                    ),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 160),
                                      width: 36,
                                      height: 36,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? color
                                            : color.withValues(alpha: 0.08),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: selected
                                              ? color
                                              : color.withValues(alpha: 0.25),
                                        ),
                                      ),
                                      child: Text(
                                        option.shortLabel,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                          color: selected ? Colors.white : color,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  state.saveRollCall();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Attendance saved: ${state.rollCallPresentCount} present, '
                        '${state.rollCallLateCount} late, ${state.rollCallAbsentCount} absent.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.save_rounded),
                label: const Text('Save Attendance Register'),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Tip: Changes for Aarav Sharma sync immediately to the Student & Parent views.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: subtle),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            '$count $label',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniLegend extends StatelessWidget {
  const _MiniLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: color),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppFormat.subtleText(context),
              ),
        ),
      ],
    );
  }
}
