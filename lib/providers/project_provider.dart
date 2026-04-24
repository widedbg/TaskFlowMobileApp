import 'package:flutter/material.dart';

import '../services/project_service.dart';

class ProjectProvider extends ChangeNotifier {
  final ProjectService _service = ProjectService();

  List<Map<String, dynamic>> projects = <Map<String, dynamic>>[];
  bool isLoading = false;
  String? error;

  Future<void> loadProjects() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      projects = _service.getProjects();
    } catch (_) {
      projects = <Map<String, dynamic>>[];
      error = 'Unable to load projects.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProject(String name) async {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await _service.addProject(<String, dynamic>{
        'id': DateTime.now().microsecondsSinceEpoch.toString(),
        'name': trimmed,
      });
      projects = _service.getProjects();
    } catch (_) {
      error = 'Unable to create project.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    error = null;
    notifyListeners();
  }
}
