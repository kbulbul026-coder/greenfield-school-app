import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Events calendar list with category filters and interactive RSVP toggles.
class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  EventCategory? _filter;

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final events = _filter == null
        ? state.events
        : state.events.where((e) => e.category == _filter).toList();
    final subtle = AppFormat.subtleText(context);
    final rsvpCount = state.events.where((e) => e.isRsvped).length;

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryIndigo.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.event_available_rounded,
                        color: AppTheme.primaryIndigo,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Academic Calendar 2026–27',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            '${state.events.length} upcoming events • $rsvpCount RSVP’d',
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
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('All'),
                      selected: _filter == null,
                      onSelected: (_) => setState(() => _filter = null),
                    ),
                  ),
                  ...EventCategory.values.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat.label),
                        selected: _filter == cat,
                        onSelected: (_) => setState(() => _filter = cat),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (events.isEmpty)
              const EmptyStateCard(
                icon: Icons.event_busy_outlined,
                title: 'No events found',
                subtitle: 'Switch categories to see more school dates.',
              )
            else
              ...events.map((event) {
                final color = eventCategoryColor(event.category);
                final monthStr =
                    AppFormat.shortDate(event.date).split(' ').first.toUpperCase();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 54,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  monthStr,
                                  style: TextStyle(
                                    color: color,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  '${event.date.day}',
                                  style: TextStyle(
                                    color: color,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 21,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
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
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    StatusBadge(
                                      label: event.category.label,
                                      color: color,
                                    ),
                                    if (event.isRsvped)
                                      const StatusBadge(
                                        label: 'Going',
                                        color: AppTheme.successGreen,
                                        icon: Icons.check_rounded,
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  event.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  event.description,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(color: subtle, height: 1.4),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 14,
                                  runSpacing: 6,
                                  children: [
                                    _IconMeta(
                                      icon: Icons.access_time_rounded,
                                      text: event.timeRange,
                                    ),
                                    _IconMeta(
                                      icon: Icons.place_outlined,
                                      text: event.location,
                                    ),
                                  ],
                                ),
                                if (event.category != EventCategory.holiday) ...[
                                  const SizedBox(height: 12),
                                  event.isRsvped
                                      ? OutlinedButton.icon(
                                          onPressed: () =>
                                              state.toggleEventRsvp(event.id),
                                          icon: const Icon(
                                            Icons.check_circle_rounded,
                                            size: 17,
                                            color: AppTheme.successGreen,
                                          ),
                                          label: const Text('RSVP Confirmed'),
                                        )
                                      : FilledButton.tonalIcon(
                                          onPressed: () {
                                            state.toggleEventRsvp(event.id);
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'RSVP saved for ${event.title}.',
                                                ),
                                              ),
                                            );
                                          },
                                          icon: const Icon(
                                            Icons.event_available_rounded,
                                            size: 17,
                                          ),
                                          label: const Text('RSVP Now'),
                                        ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _IconMeta extends StatelessWidget {
  const _IconMeta({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: subtle),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: subtle,
                ),
          ),
        ),
      ],
    );
  }
}
