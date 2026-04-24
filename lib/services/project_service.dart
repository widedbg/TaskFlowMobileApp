import 'package:hive/hive.dart';

class ProjectService {
  final Box<dynamic> box = Hive.box<dynamic>('projects');

  List<Map<String, dynamic>> getProjects() {
    return box.values
        .whereType<Map>()
        .map((Map rawProject) {
          final Map<dynamic, dynamic> project =
              Map<dynamic, dynamic>.from(rawProject);
          return <String, dynamic>{
            'id': project['id']?.toString() ?? '',
            'name': project['name']?.toString() ?? '',
          };
        })
        .where(
          (Map<String, dynamic> project) =>
              (project['id'] as String).isNotEmpty &&
              (project['name'] as String).isNotEmpty,
        )
        .toList();
  }

  Future<void> addProject(Map<String, dynamic> project) async {
    await box.put(project['id'], project);
  }
}
