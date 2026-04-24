import 'package:flutter/material.dart';

import '../services/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _service = TaskService();

  List<Map<String, dynamic>> tasks = <Map<String, dynamic>>[];
  String currentProjectId = '';
  bool isLoading = false;

  Future<void> loadTasks(String projectId) async {
    currentProjectId = projectId;
    final List raw = _service.getTasksByProject(projectId);
    tasks = raw
        .map((dynamic t) => Map<String, dynamic>.from(t as Map))
        .toList();
    notifyListeners();
  }

  Future<void> addTask(String title, String projectId) async {
    final String trimmed = title.trim();
    if (trimmed.isEmpty) {
      return;
    }

    isLoading = true;
    notifyListeners();

    await _service.addTask(<String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': trimmed,
      'status': 'todo',
      'projectId': projectId,
      'assignedUser': null,
    });

    await loadTasks(projectId);

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteTask(String id, String projectId) async {
    await _service.deleteTask(id);
    await loadTasks(projectId);
  }

  Future<void> changeStatus(Map task, String status) async {
    final Map<String, dynamic> updated = Map<String, dynamic>.from(task);
    updated['status'] = status;
    await _service.updateTask(updated['id'].toString(), updated);
    await loadTasks(updated['projectId'].toString());
  }

  Future<void> assignUser(String id, String user, String projectId) async {
    await _service.assignUser(id, user);
    await loadTasks(projectId);
  }

  Future<void> removeUser(String id, String projectId) async {
    await _service.removeUser(id);
    await loadTasks(projectId);
  }
}
