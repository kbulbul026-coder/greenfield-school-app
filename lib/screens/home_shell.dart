import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'attendance_screen.dart';
import 'dashboard_screen.dart';
import 'events_screen.dart';
import 'fees_screen.dart';
import 'grades_screen.dart';
import 'homework_screen.dart';
import 'notices_screen.dart';
import 'timetable_screen.dart';

/// Adaptive navigation shell hosting all 8 school modules.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  static const _mobilePrimary = [
    AppSection.dashboard,
    AppSection.attendance,
    AppSection.timetable,
    AppSection.homework,
  ];

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final section = state.section;
    final isWide = MediaQuery.sizeOf(context).width >= 840;

    final bodyContent = AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      child: KeyedSubtree(
        key: ValueKey('${section.name}-${state.role.name}'),
        child: _buildSection(section),
      ),
    );

    final appBar = AppBar(
      titleSpacing: isWide ? 20 : 16,
      title: Row(
        children: [
          if (!isWide) ...[
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.school_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  section == AppSection.dashboard
                      ? SeedData.schoolName
                      : section.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                ),
                if (section == AppSection.dashboard && !isWide)
                  Text(
                    'AY ${SeedData.academicYear}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppFormat.subtleText(context),
                        ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        _NoticeBellButton(
          unreadCount: state.unreadNoticesCount,
          onTap: () => state.setSection(AppSection.notices),
        ),
        const SizedBox(width: 4),
        _RoleSwitcherChip(
          role: state.role,
          onTap: () => showRoleSwitcherSheet(
            context,
            currentRole: state.role,
            onSelect: state.setRole,
          ),
        ),
        IconButton(
          tooltip: state.themeMode == ThemeMode.dark
              ? 'Switch to light mode'
              : 'Switch to dark mode',
          onPressed: state.toggleThemeMode,
          icon: Icon(
            state.themeMode == ThemeMode.dark
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined,
          ),
        ),
        const SizedBox(width: 6),
      ],
    );

    if (isWide) {
      final railIndex = AppSection.values.indexOf(section);
      return Scaffold(
        body: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                border: Border(
                  right: BorderSide(color: AppFormat.borderColor(context)),
                ),
              ),
              child: NavigationRail(
                extended: MediaQuery.sizeOf(context).width >= 1120,
                selectedIndex: railIndex,
                onDestinationSelected: (index) =>
                    state.setSection(AppSection.values[index]),
                leading: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 18),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.school_rounded,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 20,
                        ),
                      ),
                      if (MediaQuery.sizeOf(context).width >= 1120) ...[
                        const SizedBox(width: 10),
                        const Text(
                          'Greenfield',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                destinations: AppSection.values.map((s) {
                  final icon = s == AppSection.notices && state.unreadNoticesCount > 0
                      ? Badge.count(
                          count: state.unreadNoticesCount,
                          child: Icon(s.icon),
                        )
                      : Icon(s.icon);
                  final selectedIcon =
                      s == AppSection.notices && state.unreadNoticesCount > 0
                          ? Badge.count(
                              count: state.unreadNoticesCount,
                              child: Icon(s.selectedIcon),
                            )
                          : Icon(s.selectedIcon);
                  return NavigationRailDestination(
                    icon: icon,
                    selectedIcon: selectedIcon,
                    label: Text(s.title),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: Scaffold(
                appBar: appBar,
                body: bodyContent,
              ),
            ),
          ],
        ),
      );
    }

    final primaryIndex = _mobilePrimary.indexOf(section);
    final navIndex = primaryIndex >= 0 ? primaryIndex : 4;

    return Scaffold(
      appBar: appBar,
      body: bodyContent,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppFormat.borderColor(context)),
          ),
        ),
        child: NavigationBar(
          selectedIndex: navIndex,
          onDestinationSelected: (index) {
            if (index < _mobilePrimary.length) {
              state.setSection(_mobilePrimary[index]);
            } else {
              _showMoreMenu(context, state);
            }
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.fact_check_outlined),
              selectedIcon: Icon(Icons.fact_check_rounded),
              label: 'Attendance',
            ),
            const NavigationDestination(
              icon: Icon(Icons.calendar_view_week_outlined),
              selectedIcon: Icon(Icons.calendar_view_week_rounded),
              label: 'Schedule',
            ),
            NavigationDestination(
              icon: state.pendingHomeworkCount > 0
                  ? Badge.count(
                      count: state.pendingHomeworkCount,
                      child: const Icon(Icons.assignment_outlined),
                    )
                  : const Icon(Icons.assignment_outlined),
              selectedIcon: const Icon(Icons.assignment_rounded),
              label: 'Homework',
            ),
            NavigationDestination(
              icon: state.unreadNoticesCount > 0
                  ? Badge(
                      child: const Icon(Icons.grid_view_outlined),
                    )
                  : const Icon(Icons.grid_view_outlined),
              selectedIcon: const Icon(Icons.grid_view_rounded),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(AppSection section) {
    switch (section) {
      case AppSection.dashboard:
        return const DashboardScreen();
      case AppSection.attendance:
        return const AttendanceScreen();
      case AppSection.timetable:
        return const TimetableScreen();
      case AppSection.homework:
        return const HomeworkScreen();
      case AppSection.grades:
        return const GradesScreen();
      case AppSection.events:
        return const EventsScreen();
      case AppSection.fees:
        return const FeesScreen();
      case AppSection.notices:
        return const NoticesScreen();
    }
  }

  Future<void> _showMoreMenu(BuildContext context, SchoolState state) {
    const moreSections = [
      (AppSection.grades, 'Report cards & charts', AppTheme.primaryIndigo),
      (AppSection.events, 'School calendar & RSVP', Color(0xFFBE185D)),
      (AppSection.fees, 'Invoices & receipts', AppTheme.successGreen),
      (AppSection.notices, 'Circulars & alerts', AppTheme.accentTeal),
    ];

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
                  'More Modules',
                  style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                ...moreSections.map((entry) {
                  final section = entry.$1;
                  final selected = state.section == section;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: selected
                              ? entry.$3
                              : AppFormat.borderColor(sheetContext),
                        ),
                      ),
                      tileColor:
                          selected ? entry.$3.withValues(alpha: 0.08) : null,
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: entry.$3.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(section.selectedIcon, color: entry.$3),
                      ),
                      title: Text(
                        section.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(entry.$2),
                      trailing: section == AppSection.notices &&
                              state.unreadNoticesCount > 0
                          ? StatusBadge(
                              label: '${state.unreadNoticesCount} new',
                              color: AppTheme.dangerRose,
                            )
                          : const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        state.setSection(section);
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
}

class _RoleSwitcherChip extends StatelessWidget {
  const _RoleSwitcherChip({
    required this.role,
    required this.onTap,
  });

  final UserRole role;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Material(
      color: primary.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(role.icon, size: 15, color: primary),
              const SizedBox(width: 5),
              Text(
                role.label,
                style: TextStyle(
                  color: primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 2),
              Icon(Icons.expand_more_rounded, size: 16, color: primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoticeBellButton extends StatelessWidget {
  const _NoticeBellButton({
    required this.unreadCount,
    required this.onTap,
  });

  final int unreadCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Notices',
      onPressed: onTap,
      icon: unreadCount > 0
          ? Badge.count(
              count: unreadCount,
              child: const Icon(Icons.notifications_outlined),
            )
          : const Icon(Icons.notifications_outlined),
    );
  }
}
