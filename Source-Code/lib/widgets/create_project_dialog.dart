import 'package:material_ui/material_ui.dart';

class ProjectDraft {
  const ProjectDraft({
    required this.title,
    required this.description,
    required this.memberNames,
    required this.dueAt,
  });

  final String title;
  final String description;
  final List<String> memberNames;
  final DateTime dueAt;
}

class CreateProjectDialog extends StatefulWidget {
  const CreateProjectDialog({super.key});

  @override
  State<CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<CreateProjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _membersController = TextEditingController();
  DateTime? _dueDate;
  String? _memberError;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _membersController.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final selected = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? today.add(const Duration(days: 7)),
      firstDate: today,
      lastDate: DateTime(today.year + 10),
      helpText: 'Select project deadline',
    );
    if (selected != null && mounted) {
      setState(() {
        _dueDate = selected;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final memberNames = _membersController.text
        .split(RegExp(r'[,;\n]'))
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .toList();
    final uniqueNames = <String>[];
    final seenNames = <String>{};
    for (final name in memberNames) {
      if (seenNames.add(name.toLowerCase())) {
        uniqueNames.add(name);
      }
    }

    if (uniqueNames.isEmpty) {
      setState(() {
        _memberError = 'Add at least one team member, including yourself.';
      });
      return;
    }
    if (_dueDate == null) {
      setState(() {
        _memberError = null;
      });
      return;
    }

    final deadline = DateTime(
      _dueDate!.year,
      _dueDate!.month,
      _dueDate!.day,
      23,
      59,
      59,
    );
    Navigator.of(context).pop(
      ProjectDraft(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        memberNames: List.unmodifiable(uniqueNames),
        dueAt: deadline,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: const Text('Create project'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                key: const ValueKey('project-title-field'),
                controller: _titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Project title',
                  hintText: 'e.g. Campus garden study',
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a project title.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('project-description-field'),
                controller: _descriptionController,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'What will your team work on?',
                  alignLabelWithHint: true,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a short description.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('project-members-field'),
                controller: _membersController,
                minLines: 2,
                maxLines: 3,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Team members',
                  hintText: 'Your name, teammate names',
                  helperText: 'Separate names with commas or new lines.',
                  errorText: _memberError,
                  alignLabelWithHint: true,
                ),
                onChanged: (_) {
                  if (_memberError != null) {
                    setState(() {
                      _memberError = null;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const ValueKey('project-deadline-button'),
                onPressed: _selectDueDate,
                icon: const Icon(Icons.calendar_month_outlined),
                label: Text(
                  _dueDate == null
                      ? 'Choose deadline'
                      : 'Due ${MaterialLocalizations.of(context).formatMediumDate(_dueDate!)}',
                ),
              ),
              if (_dueDate == null)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text(
                    'Choose a deadline for this project.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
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
          key: const ValueKey('create-project-submit'),
          onPressed: _submit,
          child: const Text('Create project'),
        ),
      ],
    );
  }
}