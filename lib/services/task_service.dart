import 'package:hive/hive.dart';

class TaskService {
  final box = Hive.box('tasks');

  List getTasksByProject(String projectId) {
    return box.values
        .where((t) => t['projectId'] == projectId)
        .toList();
  }

  Future<void> addTask(Map task) async {
    await box.put(task['id'], task);
  }

  Future<void> deleteTask(String id) async {
    await box.delete(id);
  }

  Future<void> updateTask(String id, Map newTask) async {
    await box.put(id, newTask);
  }

  Future<void> assignUser(String id, String user) async {
    final task = box.get(id);
    task['assignedUser'] = user;
    await box.put(id, task);
  }

  Future<void> removeUser(String id) async {
    final task = box.get(id);
    task['assignedUser'] = null;
    await box.put(id, task);
  }
}