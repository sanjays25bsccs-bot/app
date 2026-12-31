import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/project_workspace_entry.dart';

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
    final saved = await preferences.setString(
      _storageKey,
      jsonEncode(updatedProjects.map((project) => project.toMap()).toList()),
    );
    if (!saved) {
      throw const ProjectStoreException(
        'The project could not be saved on this device.',
      );
    }
  }
}
