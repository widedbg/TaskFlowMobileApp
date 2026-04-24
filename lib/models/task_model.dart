class TaskModel {
  final String id;
  final String title;
  final String status; // todo / doing / done
  final String projectId;
  final String? assignedUser;

  TaskModel({
    required this.id,
    required this.title,
    required this.status,
    required this.projectId,
    this.assignedUser,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'status': status,
        'projectId': projectId,
        'assignedUser': assignedUser,
      };

  factory TaskModel.fromMap(Map map) => TaskModel(
        id: map['id'],
        title: map['title'],
        status: map['status'],
        projectId: map['projectId'],
        assignedUser: map['assignedUser'],
      );
}