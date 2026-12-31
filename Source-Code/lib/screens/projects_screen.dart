import 'package:material_ui/material_ui.dart';

import '../models/deadline.dart';
import '../models/model_enums.dart';
import '../models/progress.dart';
import '../models/project.dart';
import '../models/project_workspace_entry.dart';
import '../models/student.dart';
import '../models/team.dart';
import '../services/project_store.dart';
import '../widgets/create_project_dialog.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({
    super.key,
    this.store = const ProjectStore(),
  });

  final ProjectStore store;

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  late Future<List<ProjectWorkspaceEntry>> _projectsFuture;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _projectsFuture = widget.store.loadProjects();
  }

  Future<void> _reloadProjects() async {
    setState(() {
      _projectsFuture = widget.store.loadProjects();
    });
  }

  Future<void> _createProject() async {
    final draft = await showDialog<ProjectDraft>(
      context: context,
      builder: (context) => const CreateProjectDialog(),
    );
    if (draft == null || !mounted) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final entry = _createEntry(draft);
      await widget.store.addProject(entry);
      if (!mounted) {
        return;
      }
      setState(() {
        _projectsFuture = widget.store.loadProjects();
        _isSaving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Project created successfully.')),
      );
    } on Exception catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create project: $error')),
      );
    }
  }

  ProjectWorkspaceEntry _createEntry(ProjectDraft draft) {
    final now = DateTime.now();
    final projectId = 'project-${now.microsecondsSinceEpoch}';
    final teamId = 'team-${now.microsecondsSinceEpoch}';
    final members = [
      for (var index = 0; index < draft.memberNames.length; index++)
        Student(
          id: '$projectId-student-$index',
          fullName: draft.memberNames[index],
          teamIds: [teamId],
        ),
    ];
    final project = Project(
      id: projectId,
      teamId: teamId,
      title: draft.title,
      description: draft.description,
      courseName: '',
      status: ProjectStatus.active,
      progress: Progress(
        completedItems: 0,
        totalItems: 0,
        updatedAt: now,
      ),
      createdAt: now,
      dueAt: draft.dueAt,
    );
    final team = Team(
      id: teamId,
      name: '${draft.title} team',
      description: 'Project team for ${draft.title}',
      ownerStudentId: members.first.id,
      memberStudentIds: members.map((member) => member.id).toList(),
      projectIds: [projectId],
      createdAt: now,
    );
    final deadline = Deadline(
      id: '$projectId-deadline',
      projectId: projectId,
      title: draft.title,
      dueAt: draft.dueAt,
    );

    return ProjectWorkspaceEntry(
      project: project,
      team: team,
      members: members,
      deadline: deadline,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: FutureBuilder<List<ProjectWorkspaceEntry>>(
        future: _projectsFuture,
        builder: (context, snapshot) {
          final projects = snapshot.data ?? const <ProjectWorkspaceEntry>[];
          final activeCount = projects
              .where((entry) => entry.project.status == ProjectStatus.active)
              .length;
          final completedCount = projects
              .where((entry) => entry.project.status == ProjectStatus.completed)
              .length;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Projects',
                      style: theme.textTheme.headlineMedium,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _isSaving || snapshot.hasError
                        ? null
                        : _createProject,
                    icon: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.add),
                    label: const Text('New project'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Plan your work and bring your team together.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              if (snapshot.connectionState == ConnectionState.waiting)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (snapshot.hasError)
                _ProjectsLoadError(
                  error: snapshot.error!,
                  onRetry: _reloadProjects,
                )
              else if (projects.isEmpty)
                _EmptyProjectsCard(onCreateProject: _createProject)
              else ...[
                Row(
                  children: [
                    Expanded(
                      child: _OverviewCard(
                        title: 'Active projects',
                        count: activeCount,
                        icon: Icons.folder_open_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _OverviewCard(
                        title: 'Completed',
                        count: completedCount,
                        icon: Icons.task_alt,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                for (final entry in projects) ...[
                  _ProjectCard(entry: entry),
                  const SizedBox(height: 12),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _EmptyProjectsCard extends StatelessWidget {
  const _EmptyProjectsCard({required this.onCreateProject});

  final VoidCallback onCreateProject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.spa_outlined, size: 32, color: colors.primary),
            const SizedBox(height: 14),
            Text('Your workspace starts here', style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              'Create a project with a clear goal, teammates, and a deadline.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onCreateProject,
              icon: const Icon(Icons.add),
              label: const Text('Create your first project'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.title,
    required this.count,
    required this.icon,
  });

  final String title;
  final int count;
  final IconData icon;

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
            Icon(icon, color: colors.primary),
            const SizedBox(height: 10),
            Text('$count', style: theme.textTheme.headlineSmall),
            Text(
              title,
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

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.entry});

  final ProjectWorkspaceEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dueDate = entry.deadline.dueAt;
    final formattedDueDate =
        MaterialLocalizations.of(context).formatMediumDate(dueDate);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(entry.project.title, style: theme.textTheme.titleLarge),
                ),
                Chip(
                  avatar: Icon(
                    Icons.circle,
                    size: 10,
                    color: colors.primary,
                  ),
                  label: Text(entry.project.status.name),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            if (entry.project.description.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                entry.project.description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.groups_outlined, size: 18, color: colors.secondary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    entry.members.map((member) => member.fullName).join(', '),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.event_outlined, size: 18, color: colors.secondary),
                const SizedBox(width: 8),
                Text(
                  'Due $formattedDueDate',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectsLoadError extends StatelessWidget {
  const _ProjectsLoadError({
    required this.error,
    required this.onRetry,
  });

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Projects could not be loaded.'),
            const SizedBox(height: 8),
            Text('$error'),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onRetry,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
