class AppConstants {
  static const String appName = 'TaskFlow';

  static const String usersBox = 'users';
  static const String authBox = 'auth';
  static const String tasksBox = 'tasks';
  static const String projectsBox = 'projects';

  static const String currentUserIdKey = 'currentUserId';

  static const String todoStatus = 'todo';
  static const String inProgressStatus = 'in_progress';
  static const String doneStatus = 'done';

  static const List<String> taskStatuses = <String>[
    todoStatus,
    inProgressStatus,
    doneStatus,
  ];
}
