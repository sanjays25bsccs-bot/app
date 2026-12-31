import 'package:material_ui/material_ui.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text('Projects', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Keep your work growing, one project at a time.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.spa_outlined, size: 30, color: colors.primary),
                  const SizedBox(height: 14),
                  Text('Your workspace starts here', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Create a project to organize tasks, share progress, and bring your team together.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('New project'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Quick overview', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          const _OverviewRow(
            icon: Icons.task_alt,
            title: 'Active projects',
            value: '0',
          ),
          const SizedBox(height: 10),
          const _OverviewRow(
            icon: Icons.check_circle_outline,
            title: 'Completed projects',
            value: '0',
          ),
        ],
      ),
    );
  }
}

class _OverviewRow extends StatelessWidget {
  const _OverviewRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: colors.primary),
        title: Text(title),
        trailing: Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}