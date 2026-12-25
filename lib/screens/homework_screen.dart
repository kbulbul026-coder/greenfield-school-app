import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Homework & assignments tracker with filtering, submission notes, and teacher creation flow.
class HomeworkScreen extends StatefulWidget {
  const HomeworkScreen({super.key});

  @override
  State<HomeworkScreen> createState() => _HomeworkScreenState();
}

class _HomeworkScreenState extends State<HomeworkScreen> {
  HomeworkStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final filtered = _filter == null
        ? state.homework
        : state.homework.where((h) => h.status == _filter).toList();
    final subtle = AppFormat.subtleText(context);

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterPill(
                          label: 'All (${state.homework.length})',
                          selected: _filter == null,
                          onTap: () => setState(() => _filter = null),
                        ),
                        ...HomeworkStatus.values.map((status) {
                          final count = state.homework
                              .where((h) => h.status == status)
                              .length;
                          return _FilterPill(
                            label: '${status.label} ($count)',
                            selected: _filter == status,
                            onTap: () => setState(() => _filter = status),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                if (state.role == UserRole.teacher) ...[
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () => _showAddHomeworkSheet(context, state),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Assign'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),
            if (filtered.isEmpty)
              const EmptyStateCard(
                icon: Icons.assignment_turned_in_outlined,
                title: 'No assignments here',
                subtitle: 'Try selecting another status filter.',
              )
            else
              ...filtered.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _showHomeworkDetail(context, state, item),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: [
                                      StatusBadge(
                                        label: item.subject,
                                        color: item.color,
                                      ),
                                      StatusBadge(
                                        label: item.status.label,
                                        color: homeworkColor(item.status),
                                      ),
                                    ],
                                  ),
                                ),
                                if (item.grade != null) ...[
                                  const SizedBox(width: 8),
                                  Text(
                                    item.grade!,
                                    style: const TextStyle(
                                      color: AppTheme.successGreen,
                                      fontWeight: FontWeight.w800,
                                      fontFeatures: [FontFeature.tabularFigures()],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: subtle),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(Icons.schedule_rounded, size: 15, color: subtle),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    'Due ${AppFormat.dayAndDate(item.dueDate)} • ${item.assignedBy}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ),
                                if (item.attachmentsCount > 0) ...[
                                  Icon(
                                    Icons.attach_file_rounded,
                                    size: 14,
                                    color: subtle,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    '${item.attachmentsCount}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showHomeworkDetail(
    BuildContext context,
    SchoolState state,
    HomeworkItem item,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _HomeworkDetailSheet(state: state, item: item),
    );
  }

  Future<void> _showAddHomeworkSheet(BuildContext context, SchoolState state) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _AddHomeworkSheet(state: state),
    );
  }
}

class _HomeworkDetailSheet extends StatefulWidget {
  const _HomeworkDetailSheet({required this.state, required this.item});

  final SchoolState state;
  final HomeworkItem item;

  @override
  State<_HomeworkDetailSheet> createState() => _HomeworkDetailSheetState();
}

class _HomeworkDetailSheetState extends State<_HomeworkDetailSheet> {
  late final TextEditingController _noteController =
      TextEditingController(text: widget.item.submissionNote ?? '');

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final state = widget.state;
    final subtle = AppFormat.subtleText(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                StatusBadge(label: item.subject, color: item.color),
                StatusBadge(
                  label: item.status.label,
                  color: homeworkColor(item.status),
                ),
                if (item.grade != null)
                  StatusBadge(
                    label: 'Score: ${item.grade}',
                    color: AppTheme.successGreen,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '${item.className} • Assigned by ${item.assignedBy} • Due ${AppFormat.mediumDate(item.dueDate)}',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: subtle),
            ),
            const SizedBox(height: 14),
            Text(
              item.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.45,
                  ),
            ),
            const SizedBox(height: 18),
            if (item.status == HomeworkStatus.pending) ...[
              TextField(
                controller: _noteController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Submission note (optional)',
                  hintText: 'e.g. Completed in notebook, PDF ready',
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    final messenger = ScaffoldMessenger.of(context);
                    state.submitHomework(item.id, note: _noteController.text);
                    Navigator.of(context).pop();
                    messenger.showSnackBar(
                      const SnackBar(
                        content: Text('Assignment marked as submitted.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Mark as Submitted'),
                ),
              ),
            ] else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: homeworkColor(item.status).withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  item.submissionNote ?? 'Submitted successfully.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              if (item.status == HomeworkStatus.submitted) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      state.reopenHomework(item.id);
                      Navigator.of(context).pop();
                    },
                    child: const Text('Move Back to Pending'),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _AddHomeworkSheet extends StatefulWidget {
  const _AddHomeworkSheet({required this.state});

  final SchoolState state;

  @override
  State<_AddHomeworkSheet> createState() => _AddHomeworkSheetState();
}

class _AddHomeworkSheetState extends State<_AddHomeworkSheet> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedSubject = 'Mathematics';
  int _dueInDays = 3;

  static const _subjects = [
    'Mathematics',
    'Physics',
    'English Literature',
    'Computer Science',
    'Social Studies',
    'Hindi',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Assignment',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _selectedSubject,
              decoration: const InputDecoration(labelText: 'Subject'),
              items: _subjects
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedSubject = v);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Assignment title',
                hintText: 'e.g. Trigonometry Worksheet 5.1',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Instructions',
                hintText: 'Add chapters, exercises, or grading criteria',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  'Due in:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text('2 days'),
                  selected: _dueInDays == 2,
                  onSelected: (_) => setState(() => _dueInDays = 2),
                ),
                const SizedBox(width: 6),
                ChoiceChip(
                  label: const Text('3 days'),
                  selected: _dueInDays == 3,
                  onSelected: (_) => setState(() => _dueInDays = 3),
                ),
                const SizedBox(width: 6),
                ChoiceChip(
                  label: const Text('7 days'),
                  selected: _dueInDays == 7,
                  onSelected: (_) => setState(() => _dueInDays = 7),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final title = _titleController.text.trim();
                  final desc = _descController.text.trim();
                  if (title.isEmpty) return;
                  final messenger = ScaffoldMessenger.of(context);
                  widget.state.addHomework(
                    subject: _selectedSubject,
                    title: title,
                    description: desc.isEmpty
                        ? 'Complete the assigned worksheet and submit on time.'
                        : desc,
                    dueDate:
                        DateTime(2026, 12, 25).add(Duration(days: _dueInDays)),
                  );
                  Navigator.of(context).pop();
                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text('Homework assigned to Grade 10-A.'),
                    ),
                  );
                },
                child: const Text('Publish Assignment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
