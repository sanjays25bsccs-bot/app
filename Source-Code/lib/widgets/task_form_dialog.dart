import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

class TaskDraft {
  const TaskDraft({
    required this.title,
    required this.description,
    required this.dueAt,
  });

  final String title;
  final String description;
  final DateTime dueAt;
}

class TaskFormDialog extends StatefulWidget {
  const TaskFormDialog({super.key, this.initialTask});

  final Task? initialTask;

  @override
  State<TaskFormDialog> createState() => _TaskFormDialogState();
}

class _TaskFormDialogState extends State<TaskFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  DateTime? _dueDate;
  bool _deadlineError = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.initialTask?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.initialTask?.description ?? '',
    );
    _dueDate = widget.initialTask?.dueAt;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final selected = await showDatePicker(
      context: context,
      initialDate: DateUtils.dateOnly(
        _dueDate ?? today.add(const Duration(days: 7)),
      ),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year + 10),
      helpText: 'Select task deadline',
    );
    if (selected != null && mounted) {
      setState(() {
        _dueDate = selected;
        _deadlineError = false;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (_dueDate == null) {
      setState(() {
        _deadlineError = true;
      });
      return;
    }

    Navigator.of(context).pop(
      TaskDraft(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        dueAt: DateTime(
          _dueDate!.year,
          _dueDate!.month,
          _dueDate!.day,
          23,
          59,
          59,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.initialTask == null ? 'Add task' : 'Edit task'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                key: const ValueKey('task-title-field'),
                controller: _titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Task title'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a task title.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('task-description-field'),
                controller: _descriptionController,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  alignLabelWithHint: true,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a task description.'
                    : null,
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                key: const ValueKey('task-deadline-button'),
                onPressed: _selectDueDate,
                icon: const Icon(Icons.event_outlined),
                label: Text(
                  _dueDate == null
                      ? 'Choose deadline'
                      : 'Due ${MaterialLocalizations.of(context).formatMediumDate(_dueDate!)}',
                ),
              ),
              if (_deadlineError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text(
                    'Choose a deadline for this task.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('save-task-button'),
          onPressed: _submit,
          child: Text(widget.initialTask == null ? 'Add task' : 'Save changes'),
        ),
      ],
    );
  }
}
