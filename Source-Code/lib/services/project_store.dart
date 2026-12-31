import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/model_enums.dart';
import '../models/progress.dart';
import '../models/project_workspace_entry.dart';
import '../models/task.dart';

class ProjectStoreException implements Exception {
  const ProjectStoreException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ProjectStore {
  const ProjectStore();

  static const _storageKey = 'student_workspace_projects_v1';

  Future<List<ProjectWorkspaceEntry>> loadProjects() async {
    final preferences = await SharedPreferences.getInstance();
    final storedValue = preferences.getString(_storageKey);
    if (storedValue == null) {
      return const [];
    }

    final decoded = jsonDecode(storedValue);
    if (decoded is! List) {
      throw const FormatException('Saved projects must be a list.');
    }

    return List.unmodifiable(
      decoded.map(
        (entry) => ProjectWorkspaceEntry.fromMap(
          Map<String, Object?>.from(entry as Map),
        ),
      ),
    );
  }

  Future<void> addProject(ProjectWorkspaceEntry entry) async {
    final preferences = await SharedPreferences.getInstance();
    final projects = await loadProjects();
    if (projects.any((saved) => saved.project.id == entry.project.id)) {
      throw const ProjectStoreException('A project with this ID already exists.');
    }

    final updatedProjects = [...projects, entry];
    await _saveProjects(preferences, updatedProjects);
  }

  Future<ProjectWorkspaceEntry> saveTask({
    required String projectId,
    required Task task,
  }) async {
    if (task.projectId != projectId) {
      throw const ProjectStoreException(
        'The task must belong to the selected project.',
      );
    }

    final preferences = await SharedPreferences.getInstance();
    final projects = await loadProjects();
    final projectIndex =
        projects.indexWhere((entry) => entry.project.id == projectId);
    if (projectIndex == -1) {
      throw const ProjectStoreException('The selected project no longer exists.');
    }

    final projectEntry = projects[projectIndex];
    final tasks = [...projectEntry.tasks];
    final taskIndex = tasks.indexWhere((saved) => saved.id == task.id);
    if (taskIndex == -1) {
      tasks.add(task);
    } else {
      tasks[taskIndex] = task;
    }

    final completedCount =
        tasks.where((saved) => saved.status == TaskStatus.completed).length;
    final updatedEntry = projectEntry.copyWith(
      project: projectEntry.project.copyWith(
        progress: Progress(
          completedItems: completedCount,
          totalItems: tasks.length,
          updatedAt: DateTime.now(),
        ),
      ),
      tasks: tasks,
    );
    final updatedProjects = [...projects];
    updatedProjects[projectIndex] = updatedEntry;
    await _saveProjects(preferences, updatedProjects);
    return updatedEntry;
  }

  Future<void> _saveProjects(
    SharedPreferences preferences,
    List<ProjectWorkspaceEntry> projects,
  ) async {
    final saved = await preferences.setString(
      _storageKey,
      jsonEncode(projects.map((project) => project.toMap()).toList()),
    );
    if (!saved) {
      throw const ProjectStoreException(
        'The project could not be saved on this device.',
      );
    }
  }
}
