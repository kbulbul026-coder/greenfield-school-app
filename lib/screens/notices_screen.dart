import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// School announcements and notices feed with unread tracking and teacher posting.
class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  NoticeCategory? _filter;

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final subtle = AppFormat.subtleText(context);
    final items = (_filter == null
            ? List<Announcement>.of(state.notices)
            : state.notices.where((n) => n.category == _filter).toList())
      ..sort((a, b) {
        if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
        return b.publishedAt.compareTo(a.publishedAt);
      });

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
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: const Text('All'),
                            selected: _filter == null,
                            onSelected: (_) => setState(() => _filter = null),
                          ),
                        ),
                        ...NoticeCategory.values.map(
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
                ),
                if (state.role == UserRole.teacher) ...[
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () => _showComposeSheet(context, state),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Post'),
                  ),
                ],
              ],
            ),
            if (state.unreadNoticesCount > 0) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: state.markAllNoticesRead,
                  icon: const Icon(Icons.done_all_rounded, size: 16),
                  label: Text('Mark all read (${state.unreadNoticesCount})'),
                ),
              ),
            ] else
              const SizedBox(height: 14),
            if (items.isEmpty)
              const EmptyStateCard(
                icon: Icons.campaign_outlined,
                title: 'No notices in this category',
                subtitle: 'Choose another filter to view school circulars.',
              )
            else
              ...items.map((notice) {
                final color = noticeCategoryColor(notice.category);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        state.markNoticeRead(notice.id);
                        _showNoticeDetail(context, notice);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                StatusBadge(
                                  label: notice.category.label,
                                  color: color,
                                ),
                                if (notice.isPinned) ...[
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.push_pin_rounded,
                                    size: 15,
                                    color: subtle,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    'Pinned',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(color: subtle),
                                  ),
                                ],
                                const Spacer(),
                                if (!notice.isRead)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.dangerRose
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'NEW',
                                      style: TextStyle(
                                        color: AppTheme.dangerRose,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              notice.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: notice.isRead
                                        ? FontWeight.w700
                                        : FontWeight.w800,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              notice.body,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: subtle, height: 1.4),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${notice.author} (${notice.authorRole}) • ${AppFormat.mediumDate(notice.publishedAt)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: subtle),
                            ),
                          ],
                        ),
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

  Future<void> _showNoticeDetail(BuildContext context, Announcement notice) {
    final color = noticeCategoryColor(notice.category);
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final subtle = AppFormat.subtleText(sheetContext);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusBadge(label: notice.category.label, color: color),
                  const SizedBox(height: 12),
                  Text(
                    notice.title,
                    style: Theme.of(sheetContext)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${notice.author} • ${notice.authorRole}\n'
                    '${AppFormat.mediumDate(notice.publishedAt)} at ${AppFormat.timeOfDay(notice.publishedAt)}',
                    style: Theme.of(sheetContext)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: subtle, height: 1.35),
                  ),
                  const Divider(height: 24),
                  Text(
                    notice.body,
                    style: Theme.of(sheetContext)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.55),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _showComposeSheet(BuildContext context, SchoolState state) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _ComposeNoticeSheet(state: state),
    );
  }
}

class _ComposeNoticeSheet extends StatefulWidget {
  const _ComposeNoticeSheet({required this.state});

  final SchoolState state;

  @override
  State<_ComposeNoticeSheet> createState() => _ComposeNoticeSheetState();
}

class _ComposeNoticeSheetState extends State<_ComposeNoticeSheet> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  NoticeCategory _category = NoticeCategory.academic;
  bool _isPinned = false;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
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
              'Post Announcement',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<NoticeCategory>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: NoticeCategory.values
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(c.label),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Headline',
                hintText: 'e.g. Extra Revision Session on Tuesday',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _bodyController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Message',
                hintText: 'Write details for students and parents',
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Pin to top of notices'),
              value: _isPinned,
              onChanged: (v) => setState(() => _isPinned = v),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final title = _titleController.text.trim();
                  final body = _bodyController.text.trim();
                  if (title.isEmpty || body.isEmpty) return;
                  final messenger = ScaffoldMessenger.of(context);
                  widget.state.addAnnouncement(
                    title: title,
                    body: body,
                    category: _category,
                    isPinned: _isPinned,
                  );
                  Navigator.of(context).pop();
                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text('Announcement published.'),
                    ),
                  );
                },
                child: const Text('Publish Notice'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
