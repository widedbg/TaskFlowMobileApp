import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/project_provider.dart';
import '../tasks/tasks_view.dart';

class ProjectsView extends StatefulWidget {
  const ProjectsView({super.key});

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProjectProvider>().loadProjects();
    });
  }

  Future<void> _openAddProjectDialog() async {
    String projectInput = '';

    final String? projectName = await showDialog<String>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('New Project'),
          content: TextField(
            decoration: const InputDecoration(labelText: 'Project name'),
            autofocus: true,
            onChanged: (String value) {
              projectInput = value;
            },
            onSubmitted: (String value) {
              final String name = value.trim();
              if (name.isEmpty) {
                return;
              }
              Navigator.pop(dialogContext, name);
            },
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final String name = projectInput.trim();
                if (name.isEmpty) {
                  return;
                }
                Navigator.pop(dialogContext, name);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (!mounted || projectName == null) {
      return;
    }

    await context.read<ProjectProvider>().addProject(projectName);
  }

  @override
  Widget build(BuildContext context) {
    final ProjectProvider vm = context.watch<ProjectProvider>();
    final List<Map<String, dynamic>> projects = vm.projects;

    if (vm.error != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || vm.error == null) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(vm.error!)),
        );
        context.read<ProjectProvider>().clearError();
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddProjectDialog,
        child: const Icon(Icons.add),
      ),
      body: vm.isLoading && projects.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : projects.isEmpty
              ? const Center(child: Text('No projects yet'))
              : ListView.builder(
                  itemCount: projects.length,
                  itemBuilder: (_, int i) {
                    final Map p = projects[i];
                    return ListTile(
                      title: Text(p['name']?.toString() ?? ''),
                      subtitle: Text('id: ${p['id']}'),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                TasksView(projectId: p['id'].toString()),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
