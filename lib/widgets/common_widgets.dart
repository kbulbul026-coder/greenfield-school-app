import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';

/// Responsive padded page wrapper that keeps line lengths comfortable on desktop.
class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.child,
    this.maxWidth = 1040,
    this.padding = const EdgeInsets.fromLTRB(16, 12, 16, 32),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// Clean section title with an optional action link on the right.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

/// Compact pill badge used for statuses, categories, and grades.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Monogram avatar with subtle tint.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = 40,
  });

  final String initials;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Text(
        initials,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.36,
        ),
      ),
    );
  }
}

/// Dashboard metric card with icon, primary figure, and supporting note.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.onTap,
  });

  final String label;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 18, color: color),
                  ),
                  const Spacer(),
                  if (onTap != null)
                    Icon(Icons.arrow_forward_rounded, size: 16, color: subtle),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: subtle,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom circular progress ring showing Present / Late / Absent breakdown.
class AttendanceRing extends StatelessWidget {
  const AttendanceRing({
    super.key,
    required this.present,
    required this.late,
    required this.absent,
    this.size = 132,
  });

  final int present;
  final int late;
  final int absent;
  final double size;

  @override
  Widget build(BuildContext context) {
    final total = present + late + absent;
    final pct = total == 0 ? 100.0 : ((present + late) / total) * 100;
    final trackColor = AppFormat.borderColor(context);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AttendanceRingPainter(
          present: present,
          late: late,
          absent: absent,
          trackColor: trackColor,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${pct.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
              ),
              Text(
                'Attendance',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppFormat.subtleText(context),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AttendanceRingPainter extends CustomPainter {
  _AttendanceRingPainter({
    required this.present,
    required this.late,
    required this.absent,
    required this.trackColor,
  });

  final int present;
  final int late;
  final int absent;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final total = present + late + absent;
    final stroke = size.width * 0.105;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(rect, 0, math.pi * 2, false, trackPaint);

    if (total == 0) return;

    double startAngle = -math.pi / 2;
    void drawSegment(int count, Color color) {
      if (count <= 0) return;
      final sweep = (count / total) * math.pi * 2;
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweep - 0.03, false, paint);
      startAngle += sweep;
    }

    drawSegment(present, AppTheme.successGreen);
    drawSegment(late, AppTheme.warningAmber);
    drawSegment(absent, AppTheme.dangerRose);
  }

  @override
  bool shouldRepaint(covariant _AttendanceRingPainter oldDelegate) {
    return oldDelegate.present != present ||
        oldDelegate.late != late ||
        oldDelegate.absent != absent ||
        oldDelegate.trackColor != trackColor;
  }
}

/// Horizontal comparison bar chart displaying student score vs class average.
class SubjectScoreChart extends StatelessWidget {
  const SubjectScoreChart({
    super.key,
    required this.grades,
  });

  final List<SubjectGrade> grades;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    final track = AppFormat.borderColor(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _LegendDot(color: Theme.of(context).colorScheme.primary, label: 'Your score'),
            const SizedBox(width: 16),
            _LegendDot(color: subtle, label: 'Class average', isLine: true),
          ],
        ),
        const SizedBox(height: 14),
        ...grades.map((grade) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        grade.subject,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Text(
                      '${grade.score.toStringAsFixed(0)}%',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                    ),
                    Text(
                      '  (avg ${grade.classAverage.toStringAsFixed(0)}%)',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: subtle,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final maxW = constraints.maxWidth;
                    final scoreW = (grade.percentage.clamp(0, 100) / 100) * maxW;
                    final avgX =
                        (grade.classAverage.clamp(0, 100) / 100) * maxW;
                    return SizedBox(
                      height: 14,
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          Container(
                            height: 10,
                            width: maxW,
                            decoration: BoxDecoration(
                              color: track.withValues(alpha: 0.65),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOutCubic,
                            height: 10,
                            width: scoreW,
                            decoration: BoxDecoration(
                              color: grade.color,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          Positioned(
                            left: (avgX - 1.25).clamp(0, maxW - 2.5),
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 2.5,
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.onSurface,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
    this.isLine = false,
  });

  final Color color;
  final String label;
  final bool isLine;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: isLine ? 3 : 10,
          height: isLine ? 12 : 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(isLine ? 2 : 3),
          ),
        ),
        const SizedBox(width: 6),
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

/// Interactive bottom sheet for switching between Student, Parent, and Teacher views.
Future<void> showRoleSwitcherSheet(
  BuildContext context, {
  required UserRole currentRole,
  required ValueChanged<UserRole> onSelect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Switch Role View',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Preview Greenfield Public School from any persona.',
                style: Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                      color: AppFormat.subtleText(sheetContext),
                    ),
              ),
              const SizedBox(height: 14),
              ...UserRole.values.map((role) {
                final selected = role == currentRole;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: selected
                            ? Theme.of(sheetContext).colorScheme.primary
                            : AppFormat.borderColor(sheetContext),
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    tileColor: selected
                        ? Theme.of(sheetContext)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.08)
                        : null,
                    leading: CircleAvatar(
                      backgroundColor: selected
                          ? Theme.of(sheetContext).colorScheme.primary
                          : AppFormat.borderColor(sheetContext)
                              .withValues(alpha: 0.6),
                      foregroundColor: selected
                          ? Theme.of(sheetContext).colorScheme.onPrimary
                          : Theme.of(sheetContext).colorScheme.onSurface,
                      child: Icon(role.icon, size: 20),
                    ),
                    title: Text(
                      role.label,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(role.subtitle),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: Theme.of(sheetContext).colorScheme.primary,
                          )
                        : null,
                    onTap: () {
                      onSelect(role);
                      Navigator.of(sheetContext).pop();
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      );
    },
  );
}

/// Simple empty state card used when filters match no items.
class EmptyStateCard extends StatelessWidget {
  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 40,
              color: AppFormat.subtleText(context),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppFormat.subtleText(context),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

Color attendanceColor(AttendanceStatus status) {
  switch (status) {
    case AttendanceStatus.present:
      return AppTheme.successGreen;
    case AttendanceStatus.late:
      return AppTheme.warningAmber;
    case AttendanceStatus.absent:
      return AppTheme.dangerRose;
  }
}

Color homeworkColor(HomeworkStatus status) {
  switch (status) {
    case HomeworkStatus.pending:
      return AppTheme.warningAmber;
    case HomeworkStatus.submitted:
      return AppTheme.accentTeal;
    case HomeworkStatus.graded:
      return AppTheme.successGreen;
  }
}

Color eventCategoryColor(EventCategory category) {
  switch (category) {
    case EventCategory.academic:
      return AppTheme.primaryIndigo;
    case EventCategory.sports:
      return AppTheme.successGreen;
    case EventCategory.cultural:
      return const Color(0xFFBE185D);
    case EventCategory.holiday:
      return AppTheme.warningAmber;
  }
}

Color noticeCategoryColor(NoticeCategory category) {
  switch (category) {
    case NoticeCategory.academic:
      return AppTheme.primaryIndigo;
    case NoticeCategory.admin:
      return AppTheme.accentTeal;
    case NoticeCategory.events:
      return const Color(0xFF7C3AED);
    case NoticeCategory.urgent:
      return AppTheme.dangerRose;
  }
}

Color feeStatusColor(FeeStatus status) {
  switch (status) {
    case FeeStatus.paid:
      return AppTheme.successGreen;
    case FeeStatus.due:
      return AppTheme.dangerRose;
    case FeeStatus.upcoming:
      return AppTheme.warningAmber;
  }
}
