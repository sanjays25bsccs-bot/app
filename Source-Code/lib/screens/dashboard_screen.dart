import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onCalculate});

  final VoidCallback onCalculate;

  static const _projects = [
    _ProjectSummary(
      name: 'Campus garden study',
      course: 'Environmental Science',
      progress: 0.72,
      color: Color(0xFF547B5A),
    ),
    _ProjectSummary(
      name: 'Community survey',
      course: 'Research Methods',
      progress: 0.45,
      color: Color(0xFFAA7B60),
    ),
    _ProjectSummary(
      name: 'Water quality report',
      course: 'Biology Lab',
      progress: 0.88,
      color: Color(0xFF65828A),
    ),
  ];

  static const _deadlines = [
    _DeadlineSummary(
      title: 'Submit field observations',
      course: 'Campus garden study',
      due: 'Today · 11:59 PM',
      urgent: true,
    ),
    _DeadlineSummary(
      title: 'Share survey findings',
      course: 'Community survey',
      due: 'Jan 5 · 9:00 AM',
      urgent: false,
    ),
  ];

  static const _recentTasks = [
    _TaskSummary(
      title: 'Collect soil samples',
      project: 'Campus garden study',
      completed: true,
    ),
    _TaskSummary(
      title: 'Draft survey questions',
      project: 'Community survey',
      completed: true,
    ),
    _TaskSummary(
      title: 'Review lab measurements',
      project: 'Water quality report',
      completed: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'STUDENT WORKSPACE · SAMPLE DATA',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text('Your dashboard', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 3),
                    Text(
                      'A little progress adds up.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Open calculator',
                onPressed: onCalculate,
                icon: const Icon(Icons.calculate_outlined),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _WorkSummaryCard(
            completedTasks: 12,
            totalTasks: 18,
            progress: 12 / 18,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.folder_open_outlined,
                  value: '3',
                  label: 'In progress',
                  tint: colors.primaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  icon: Icons.event_outlined,
                  value: '2',
                  label: 'Due this week',
                  tint: colors.tertiaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          _SectionHeading(
            title: 'Active projects',
            trailing: '3 projects',
          ),
          const SizedBox(height: 12),
          for (final project in _projects) ...[
            _ProjectCard(project: project),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 14),
          const _SectionHeading(title: 'Upcoming deadlines'),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                for (var index = 0; index < _deadlines.length; index++) ...[
                  _DeadlineTile(deadline: _deadlines[index]),
                  if (index < _deadlines.length - 1)
                    const Divider(height: 1, indent: 66),
                ],
              ],
            ),
          ),
          const SizedBox(height: 26),
          const _SectionHeading(title: 'Recent tasks'),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                for (var index = 0; index < _recentTasks.length; index++) ...[
                  _TaskTile(task: _recentTasks[index]),
                  if (index < _recentTasks.length - 1)
                    const Divider(height: 1, indent: 66),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkSummaryCard extends StatelessWidget {
  const _WorkSummaryCard({
    required this.completedTasks,
    required this.totalTasks,
    required this.progress,
  });

  final int completedTasks;
  final int totalTasks;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_outlined, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  'Student work summary',
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '$completedTasks of $totalTasks tasks completed',
              style: textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You’re building a good rhythm this week.',
              style: textTheme.bodySmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 20, color: colors.primary),
            ),
            const SizedBox(height: 12),
            Text(value, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      children: [
        Expanded(child: Text(title, style: textTheme.titleLarge)),
        if (trailing != null)
          Text(
            trailing!,
            style: textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class _ProjectSummary {
  const _ProjectSummary({
    required this.name,
    required this.course,
    required this.progress,
    required this.color,
  });

  final String name;
  final String course;
  final double progress;
  final Color color;
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final _ProjectSummary project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final percent = (project.progress * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: project.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.eco_outlined, color: project.color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(project.name, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 3),
                      Text(
                        project.course,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '$percent%',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: project.progress,
                minHeight: 6,
                backgroundColor: colors.surfaceContainerHighest,
                color: project.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeadlineSummary {
  const _DeadlineSummary({
    required this.title,
    required this.course,
    required this.due,
    required this.urgent,
  });

  final String title;
  final String course;
  final String due;
  final bool urgent;
}

class _DeadlineTile extends StatelessWidget {
  const _DeadlineTile({required this.deadline});

  final _DeadlineSummary deadline;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = deadline.urgent ? colors.error : colors.secondary;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        child: Icon(Icons.schedule, color: color, size: 20),
      ),
      title: Text(deadline.title),
      subtitle: Text('${deadline.course} · ${deadline.due}'),
      isThreeLine: true,
      dense: true,
    );
  }
}

class _TaskSummary {
  const _TaskSummary({
    required this.title,
    required this.project,
    required this.completed,
  });

  final String title;
  final String project;
  final bool completed;
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task});

  final _TaskSummary task;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(
        task.completed ? Icons.check_circle : Icons.radio_button_unchecked,
        color: task.completed ? colors.primary : colors.outline,
      ),
      title: Text(task.title),
      subtitle: Text(task.project),
      trailing: task.completed
          ? Text(
              'Done',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            )
          : null,
    );
  }
}
