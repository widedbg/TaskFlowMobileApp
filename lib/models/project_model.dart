class ProjectModel {
  final String id;
  final String name;

  ProjectModel({required this.id, required this.name});

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
      };

  factory ProjectModel.fromMap(Map map) =>
      ProjectModel(id: map['id'], name: map['name']);
}