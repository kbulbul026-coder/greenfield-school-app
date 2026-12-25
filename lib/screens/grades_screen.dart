import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../state/school_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// Grades & report cards screen with term toggle, score comparison chart, and subject remarks.
class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = SchoolScope.of(context);
    final grades = state.gradesForSelectedTerm;
    final avg = state.averagePercentageForTerm;
    final subtle = AppFormat.subtleText(context);
    final totalScore = grades.fold<double>(0, (s, g) => s + g.score);
    final totalMax = grades.fold<double>(0, (s, g) => s + g.maxScore);
    final bestSubject = grades.reduce((a, b) => a.percentage >= b.percentage ? a : b);

    return SingleChildScrollView(
      child: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Term 1')),
                      ButtonSegment(value: 1, label: Text('Term 2')),
                    ],
                    selected: {state.selectedTermIndex},
                    onSelectionChanged: (s) => state.setSelectedTerm(s.first),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Wrap(
                  spacing: 24,
                  runSpacing: 14,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${state.selectedTermLabel} Overall',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: subtle,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '${avg.toStringAsFixed(1)}%',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                            const SizedBox(width: 10),
                            StatusBadge(
                              label: avg >= 90 ? 'Grade A+' : 'Grade A',
                              color: AppTheme.successGreen,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Total ${totalScore.toStringAsFixed(0)} / ${totalMax.toStringAsFixed(0)} • '
                          '${state.activeStudent.name}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: subtle),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        _MiniHighlight(
                          label: 'Class Rank',
                          value: state.selectedTermIndex == 1 ? '#3' : '#5',
                          color: AppTheme.primaryIndigo,
                        ),
                        _MiniHighlight(
                          label: 'Top Subject',
                          value: bestSubject.subject,
                          color: bestSubject.color,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Performance vs Class Average'),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: SubjectScoreChart(grades: grades),
              ),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Subject Report Cards'),
            const SizedBox(height: 10),
            ...grades.map(
              (grade) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _SubjectGradeCard(grade: grade),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniHighlight extends StatelessWidget {
  const _MiniHighlight({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppFormat.subtleText(context),
                ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectGradeCard extends StatelessWidget {
  const _SubjectGradeCard({required this.grade});

  final SubjectGrade grade;

  @override
  Widget build(BuildContext context) {
    final subtle = AppFormat.subtleText(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: Container(
          width: 42,
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: grade.color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            grade.letterGrade,
            style: TextStyle(
              color: grade.color,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ),
        title: Text(
          grade.subject,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          'Internal ${grade.internalScore.toStringAsFixed(0)}/20 • Exam ${grade.examScore.toStringAsFixed(0)}/80',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: subtle),
        ),
        trailing: Text(
          '${grade.score.toStringAsFixed(0)} / ${grade.maxScore.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
        ),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: grade.color.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Teacher Remark (${grade.teacherName})',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: grade.color,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  grade.remark,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
