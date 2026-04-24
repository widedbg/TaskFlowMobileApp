import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/task_provider.dart';
import 'task_detail_view.dart';

class TasksView extends StatefulWidget {
  final String projectId;

  const TasksView({super.key, required this.projectId});

  @override
  State<TasksView> createState() => _TasksViewState();
}

class _TasksViewState extends State<TasksView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskProvider>().loadTasks(widget.projectId);
    });
  }

  Future<void> _openAddTaskDialog() async {
    String taskInput = '';

    final String? taskTitle = await showDialog<String>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('New Task'),
          content: TextField(
            decoration: const InputDecoration(
              labelText: 'Task title',
            ),
            autofocus: true,
            onChanged: (String value) {
              taskInput = value;
            },
            onSubmitted: (String value) {
              final String title = value.trim();
              if (title.isEmpty) {
                return;
              }
              Navigator.pop(dialogContext, title);
            },
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final String title = taskInput.trim();
                if (title.isEmpty) {
                  return;
                }
                Navigator.pop(dialogContext, title);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (!mounted || taskTitle == null) {
      return;
    }

    await context.read<TaskProvider>().addTask(taskTitle, widget.projectId);
  }

  @override
  Widget build(BuildContext context) {
    final TaskProvider vm = context.watch<TaskProvider>();

    final List<Map<String, dynamic>> todo = vm.tasks
        .where((dynamic t) => t['status'] == 'todo')
        .map((Map<String, dynamic> t) => Map<String, dynamic>.from(t))
        .toList();
    final List<Map<String, dynamic>> doing = vm.tasks
        .where((dynamic t) => t['status'] == 'doing')
        .map((Map<String, dynamic> t) => Map<String, dynamic>.from(t))
        .toList();
    final List<Map<String, dynamic>> done = vm.tasks
        .where((dynamic t) => t['status'] == 'done')
        .map((Map<String, dynamic> t) => Map<String, dynamic>.from(t))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTaskDialog,
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: <Widget>[
            _buildColumn(context, 'To Do', todo, vm),
            const SizedBox(width: 12),
            _buildColumn(context, 'Doing', doing, vm),
            const SizedBox(width: 12),
            _buildColumn(context, 'Done', done, vm),
          ],
        ),
      ),
    );
  }

  Widget _buildColumn(
    BuildContext context,
    String title,
    List<Map<String, dynamic>> tasks,
    TaskProvider vm,
  ) {
    return SizedBox(
      width: 280,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              if (tasks.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('No tasks'),
                ),
              ...tasks.map((Map<String, dynamic> task) {
                return Card(
                  child: ListTile(
                    title: Text(task['title']?.toString() ?? ''),
                    subtitle: Text(
                      'User: ${task['assignedUser']?.toString() ?? 'None'}',
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              TaskDetailView(task: Map<String, dynamic>.from(task)),
                        ),
                      );
                      if (mounted) {
                        vm.loadTasks(widget.projectId);
                      }
                    },
                    trailing: PopupMenuButton<String>(
                      onSelected: (String value) {
                        if (value == 'delete') {
                          vm.deleteTask(
                            task['id'].toString(),
                            widget.projectId,
                          );
                        } else {
                          vm.changeStatus(task, value);
                        }
                      },
                      itemBuilder: (_) => const <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'todo',
                          child: Text('Move to To Do'),
                        ),
                        PopupMenuItem<String>(
                          value: 'doing',
                          child: Text('Move to Doing'),
                        ),
                        PopupMenuItem<String>(
                          value: 'done',
                          child: Text('Move to Done'),
                        ),
                        PopupMenuDivider(),
                        PopupMenuItem<String>(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
