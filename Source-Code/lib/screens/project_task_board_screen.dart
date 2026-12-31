import 'package:material_ui/material_ui.dart';

import '../models/model_enums.dart';
import '../models/project_workspace_entry.dart';
import '../models/task.dart';
import '../services/project_store.dart';
import '../widgets/task_form_dialog.dart';

class ProjectTaskBoardScreen extends StatefulWidget {
  const ProjectTaskBoardScreen({
    super.key,
    required this.entry,
    required this.store,
  });

  final ProjectWorkspaceEntry entry;
  final ProjectStore store;

  @override
  State<ProjectTaskBoardScreen> createState() => _ProjectTaskBoardScreenState();
}

class _ProjectTaskBoardScreenState extends State<ProjectTaskBoardScreen> {
  late ProjectWorkspaceEntry _entry;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _entry = widget.entry;
  }

  Future<void> _openTaskForm({Task? task}) async {
    final draft = await showDialog<TaskDraft>(
      context: context,
      builder: (context) => TaskFormDialog(initialTask: task),
    );
    if (draft == null || !mounted) {
      return;
    }

    final now = DateTime.now();
    final updatedTask = Task(
      id: task?.id ?? 'task-${now.microsecondsSinceEpoch}',
      projectId: _entry.project.id,
      title: draft.title,
      description: draft.description,
      status: task?.status ?? TaskStatus.todo,
      priority: task?.priority ?? TaskPriority.medium,
      createdAt: task?.createdAt ?? now,
      assigneeStudentId: task?.assigneeStudentId,
      dueAt: draft.dueAt,
      completedAt: task?.completedAt,
    );

    setState(() {
      _isSaving = true;
    });
    try {
      final savedEntry = await widget.store.saveTask(
        projectId: _entry.project.id,
        task: updatedTask,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _entry = savedEntry;
        _isSaving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(task == null ? 'Task added.' : 'Task updated.'),
        ),
      );
    } on Exception catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save task: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedCount = _entry.tasks
        .where((task) => task.status == TaskStatus.completed)
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Project tasks')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              _entry.project.title,
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              _entry.project.description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Task progress', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 6),
                    Text('$completedCount of ${_entry.tasks.length} complete'),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: _entry.project.progress.fraction,
                        minHeight: 7,
                        backgroundColor: colors.surfaceContainerHighest,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text('Tasks', style: theme.textTheme.titleLarge),
                ),
                FilledButton.icon(
                  key: const ValueKey('add-task-button'),
                  onPressed: _isSaving ? null : () => _openTaskForm(),
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add),
                  label: const Text('Add task'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_entry.tasks.isEmpty)
              const _EmptyTasksCard()
            else
              for (final task in _entry.tasks) ...[
                _TaskCard(
                  task: task,
                  onEdit: () => _openTaskForm(task: task),
                ),
                const SizedBox(height: 10),
              ],
          ],
        ),
      ),
    );
  }
}

class _EmptyTasksCard extends StatelessWidget {
  const _EmptyTasksCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.checklist_outlined, size: 34, color: colors.primary),
            const SizedBox(height: 12),
            Text(
              'No tasks yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Add the first task to get this project moving.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.task, required this.onEdit});

  final Task task;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dueLabel = task.dueAt == null
        ? 'No deadline'
        : MaterialLocalizations.of(context).formatMediumDate(task.dueAt!);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Edit task ${task.title}',
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
            Text(
              task.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                Chip(
                  avatar: const Icon(Icons.radio_button_unchecked, size: 16),
                  label: Text(_statusLabel(task.status)),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  avatar: const Icon(Icons.event_outlined, size: 16),
                  label: Text(dueLabel),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _statusLabel(TaskStatus status) => switch (status) {
        TaskStatus.todo => 'To do',
        TaskStatus.inProgress => 'In progress',
        TaskStatus.completed => 'Completed',
      };
}
