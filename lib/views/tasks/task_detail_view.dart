import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/task_provider.dart';

class TaskDetailView extends StatelessWidget {
  final Map task;

  const TaskDetailView({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final TaskProvider vm = context.read<TaskProvider>();
    final String taskId = task['id'].toString();
    final String projectId = task['projectId'].toString();
    final String status = task['status']?.toString() ?? 'todo';
    final String title = task['title']?.toString() ?? '';
    final String assignedUser = task['assignedUser']?.toString() ?? 'None';

    return Scaffold(
      appBar: AppBar(title: const Text('Task Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Status: $status'),
            const SizedBox(height: 8),
            Text('User: $assignedUser'),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: status,
              items: const <DropdownMenuItem<String>>[
                DropdownMenuItem<String>(value: 'todo', child: Text('To Do')),
                DropdownMenuItem<String>(value: 'doing', child: Text('Doing')),
                DropdownMenuItem<String>(value: 'done', child: Text('Done')),
              ],
              onChanged: (String? newStatus) {
                if (newStatus == null) {
                  return;
                }
                vm.changeStatus(task, newStatus);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                vm.assignUser(taskId, 'User1', projectId);
                Navigator.pop(context);
              },
              child: const Text('Assign User1'),
            ),
            ElevatedButton(
              onPressed: () {
                vm.removeUser(taskId, projectId);
                Navigator.pop(context);
              },
              child: const Text('Remove User'),
            ),
            ElevatedButton(
              onPressed: () {
                vm.deleteTask(taskId, projectId);
                Navigator.pop(context);
              },
              child: const Text('Delete Task'),
            ),
          ],
        ),
      ),
    );
  }
}
