import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Role-tailored overview with live metrics, quick links, schedule, and notices.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final role = state.role;
    final subtle = AppFormat.subtleText(context);
    final nextClasses = state.periodsForDay(0).where((p) => !p.isBreak).take(3).toList();
    final pendingHomework = state.homework
        .where((h) => h.status == HomeworkStatus.pending)
        .take(3)
        .toList();
    final pinnedNotices = state.notices.where((n) => n.isPinned).toList();
    final nextEvent = state.events.firstWhere(
      (e) => e.category != EventCategory.holiday,
      orElse: () => state.events.first,
    );

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WelcomeBanner(state: state),
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 700;
                final crossCount = wide ? 4 : 2;
                final cards = _buildMetrics(state);
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cards.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: wide ? 156 : 164,
                  ),
                  itemBuilder: (context, index) => cards[index],
                );
              },
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Quick Access'),
            const SizedBox(height: 10),
            _QuickAccessGrid(onNavigate: state.setSection),
            const SizedBox(height: 22),
            LayoutBuilder(
              builder: (context, constraints) {
                final scheduleCard = _SchedulePreviewCard(
                  periods: nextClasses,
                  onViewAll: () => state.setSection(AppSection.timetable),
                );
                final homeworkCard = _HomeworkPreviewCard(
                  role: role,
                  items: pendingHomework,
                  onViewAll: () => state.setSection(AppSection.homework),
                );

                if (constraints.maxWidth >= 760) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: scheduleCard),
                      const SizedBox(width: 14),
                      Expanded(child: homeworkCard),
                    ],
                  );
                }
                return Column(
                  children: [
                    scheduleCard,
                    const SizedBox(height: 16),
                    homeworkCard,
                  ],
                );
              },
            ),
            const SizedBox(height: 22),
            SectionHeader(
              title: 'Upcoming Highlight',
              actionLabel: 'All events',
              onAction: () => state.setSection(AppSection.events),
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => state.setSection(AppSection.events),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: eventCategoryColor(nextEvent.category)
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Text(
                              AppFormat.shortDate(nextEvent.date)
                                  .split(' ')
                                  .first
                                  .toUpperCase(),
                              style: TextStyle(
                                color: eventCategoryColor(nextEvent.category),
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              '${nextEvent.date.day}',
                              style: TextStyle(
                                color: eventCategoryColor(nextEvent.category),
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                                fontFeatures: const [FontFeature.tabularFigures()],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                StatusBadge(
                                  label: nextEvent.category.label,
                                  color: eventCategoryColor(nextEvent.category),
                                ),
                                if (nextEvent.isRsvped) ...[
                                  const SizedBox(width: 6),
                                  const StatusBadge(
                                    label: 'RSVP’d',
                                    color: AppTheme.successGreen,
                                    icon: Icons.check_rounded,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              nextEvent.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${nextEvent.timeRange} • ${nextEvent.location}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: subtle),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: subtle),
                    ],
                  ),
                ),
              ),
            ),
            if (pinnedNotices.isNotEmpty) ...[
              const SizedBox(height: 22),
              SectionHeader(
                title: 'Pinned Notices',
                actionLabel: 'All notices',
                onAction: () => state.setSection(AppSection.notices),
              ),
              const SizedBox(height: 10),
              ...pinnedNotices.map(
                (notice) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        state.markNoticeRead(notice.id);
                        state.setSection(AppSection.notices);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: noticeCategoryColor(notice.category)
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.push_pin_rounded,
                                size: 18,
                                color: noticeCategoryColor(notice.category),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notice.title,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ),
                                      if (!notice.isRead)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            color: AppTheme.dangerRose,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    notice.body,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(color: subtle),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${notice.author} • ${AppFormat.shortDate(notice.publishedAt)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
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

  List<Widget> _buildMetrics(SchoolState state) {
    if (state.role == UserRole.teacher) {
      return [
        StatCard(
          label: 'Class Attendance',
          value:
              '${state.rollCallPresentCount + state.rollCallLateCount}/${state.classRoster.length}',
          subtitle: '${state.rollCallAbsentCount} absent today',
          icon: Icons.fact_check_rounded,
          color: AppTheme.successGreen,
          onTap: () => state.setSection(AppSection.attendance),
        ),
        StatCard(
          label: 'Active Assignments',
          value: '${state.pendingHomeworkCount}',
          subtitle: 'Grade 10-A open tasks',
          icon: Icons.assignment_rounded,
          color: AppTheme.warningAmber,
          onTap: () => state.setSection(AppSection.homework),
        ),
        StatCard(
          label: 'Class Average',
          value: '81.2%',
          subtitle: 'Term 2 Mathematics',
          icon: Icons.bar_chart_rounded,
          color: AppTheme.primaryIndigo,
          onTap: () => state.setSection(AppSection.grades),
        ),
        StatCard(
          label: 'School Notices',
          value: '${state.notices.length}',
          subtitle: '${state.unreadNoticesCount} unread updates',
          icon: Icons.campaign_rounded,
          color: AppTheme.accentTeal,
          onTap: () => state.setSection(AppSection.notices),
        ),
      ];
    }

    return [
      StatCard(
        label: 'Attendance',
        value: '${state.attendancePercentage.toStringAsFixed(0)}%',
        subtitle:
            '${state.presentDays}P • ${state.lateDays}L • ${state.absentDays}A (Dec)',
        icon: Icons.fact_check_rounded,
        color: AppTheme.successGreen,
        onTap: () => state.setSection(AppSection.attendance),
      ),
      StatCard(
        label: 'Homework Due',
        value: '${state.pendingHomeworkCount}',
        subtitle: 'Pending submissions',
        icon: Icons.assignment_rounded,
        color: AppTheme.warningAmber,
        onTap: () => state.setSection(AppSection.homework),
      ),
      StatCard(
        label: '${state.selectedTermLabel} Average',
        value: '${state.averagePercentageForTerm.toStringAsFixed(1)}%',
        subtitle: 'Rank #3 in 10-A',
        icon: Icons.bar_chart_rounded,
        color: AppTheme.primaryIndigo,
        onTap: () => state.setSection(AppSection.grades),
      ),
      StatCard(
        label: 'Fees Due',
        value: AppFormat.inr(state.totalFeesDue),
        subtitle: state.totalFeesDue == 0 ? 'All cleared' : 'Due Jan 15, 2027',
        icon: Icons.receipt_long_rounded,
        color:
            state.totalFeesDue == 0 ? AppTheme.successGreen : AppTheme.dangerRose,
        onTap: () => state.setSection(AppSection.fees),
      ),
    ];
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.state});

  final SchoolState state;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgStart = isDark ? const Color(0xFF1E3A5F) : const Color(0xFF1E3A5F);
    final bgEnd = isDark ? const Color(0xFF0F766E) : const Color(0xFF0F766E);

    final greeting = switch (state.role) {
      UserRole.student =>
        'Good morning, ${state.activeUserName.split(' ').first}',
      UserRole.parent => 'Welcome, ${state.activeUserName}',
      UserRole.teacher => 'Welcome, ${state.activeUserName}',
    };
    final caption = switch (state.role) {
      UserRole.student =>
        '${state.activeStudent.gradeSection} • Roll ${state.activeStudent.rollNumber} • ${state.activeStudent.house}',
      UserRole.parent =>
        'Tracking ${state.activeStudent.name} (${state.activeStudent.gradeSection})',
      UserRole.teacher =>
        '${SeedData.teacherDepartment} • Class Teacher ${SeedData.activeClassSection}',
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [bgStart, bgEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'AY ${SeedData.academicYear} • ${state.role.label} View',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.86),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _BannerPill(
                      icon: Icons.calendar_today_rounded,
                      label: 'Fri, Dec 25 • Winter Break begins tomorrow',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            alignment: Alignment.center,
            child: Text(
              state.activeUserInitials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerPill extends StatelessWidget {
  const _BannerPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.white.withValues(alpha: 0.92)),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.94),
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAccessGrid extends StatelessWidget {
  const _QuickAccessGrid({required this.onNavigate});

  final ValueChanged<AppSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    final items = [
      (AppSection.grades, 'Grades', AppTheme.primaryIndigo),
      (AppSection.events, 'Events', const Color(0xFFBE185D)),
      (AppSection.fees, 'Fees', AppTheme.successGreen),
      (AppSection.notices, 'Notices', AppTheme.accentTeal),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 600 ? 4 : 4;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 86,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onNavigate(item.$1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: item.$3.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.$1.selectedIcon, color: item.$3, size: 20),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.$2,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _SchedulePreviewCard extends StatelessWidget {
  const _SchedulePreviewCard({
    required this.periods,
    required this.onViewAll,
  });

  final List<ClassPeriod> periods;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Next School Day (Mon)',
          actionLabel: 'Timetable',
          onAction: onViewAll,
        ),
        const SizedBox(height: 10),
        Card(
          child: Column(
            children: List.generate(periods.length, (i) {
              final period = periods[i];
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
                        Container(
                          width: 4,
                          height: 36,
                          decoration: BoxDecoration(
                            color: period.color,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                period.subject,
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                '${period.teacher} • ${period.room}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: subtle),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          period.startTime,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [FontFeature.tabularFigures()],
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
      ],
    );
  }
}

class _HomeworkPreviewCard extends StatelessWidget {
  const _HomeworkPreviewCard({
    required this.role,
    required this.items,
    required this.onViewAll,
  });

  final UserRole role;
  final List<HomeworkItem> items;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: role == UserRole.teacher ? 'Open Assignments' : 'Homework Due',
          actionLabel: 'View all',
          onAction: onViewAll,
        ),
        const SizedBox(height: 10),
        if (items.isEmpty)
          const EmptyStateCard(
            icon: Icons.task_alt_rounded,
            title: 'All caught up!',
            subtitle: 'No pending assignments remaining.',
          )
        else
          Card(
            child: Column(
              children: List.generate(items.length, (i) {
                final item = items[i];
                return Column(
                  children: [
                    if (i > 0) const Divider(),
                    InkWell(
                      onTap: onViewAll,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: item.color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.menu_book_rounded,
                                size: 17,
                                color: item.color,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${item.subject} • Due ${AppFormat.shortDate(item.dueDate)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ],
                              ),
                            ),
                            StatusBadge(
                              label: item.status.label,
                              color: homeworkColor(item.status),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
      ],
    );
  }
}
