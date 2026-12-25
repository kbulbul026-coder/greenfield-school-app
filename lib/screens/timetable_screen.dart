import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Weekly class schedule with day switcher and period timeline.
class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  int _selectedDay = 0; // Monday

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final periods = state.periodsForDay(_selectedDay);
    final subtle = AppFormat.subtleText(context);
    final instructionalCount = periods.where((p) => !p.isBreak).length;

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(SeedData.weekDays.length, (i) {
                  final selected = i == _selectedDay;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(SeedData.weekDays[i]),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedDay = i),
                      selectedColor: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.14),
                      labelStyle: TextStyle(
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${SeedData.activeClassSection} • ${SeedData.weekDays[_selectedDay]} Schedule',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
                StatusBadge(
                  label: '$instructionalCount classes',
                  color: AppTheme.primaryIndigo,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...List.generate(periods.length, (index) {
              final period = periods[index];
              final isHighlighted = _selectedDay == 0 && index == 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 60,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              period.startTime,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                            Text(
                              period.endTime,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: subtle,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        color: period.isBreak
                            ? Theme.of(context)
                                .scaffoldBackgroundColor
                                .withValues(alpha: 0.7)
                            : null,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: isHighlighted
                                ? period.color
                                : AppFormat.borderColor(context),
                            width: isHighlighted ? 1.5 : 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 5,
                                height: period.isBreak ? 28 : 44,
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
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            period.subject,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                        ),
                                        if (isHighlighted)
                                          StatusBadge(
                                            label: 'Next Up',
                                            color: period.color,
                                          )
                                        else if (period.isBreak)
                                          Icon(
                                            Icons.free_breakfast_outlined,
                                            size: 16,
                                            color: subtle,
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      period.isBreak
                                          ? '${period.teacher} • 25 min break'
                                          : '${period.teacher} • ${period.room}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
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
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
