import 'package:flutter/material.dart';

import '../views/auth/login_view.dart';
import '../views/home/home_view.dart';
import '../views/tasks/task_detail_view.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String taskDetail = '/task-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute<void>(builder: (_) => const LoginView());
      case home:
        return MaterialPageRoute<void>(builder: (_) => const HomeView());
      case taskDetail:
        final Map task = settings.arguments as Map;
        return MaterialPageRoute<void>(
          builder: (_) => TaskDetailView(task: task),
        );
      default:
        return MaterialPageRoute<void>(builder: (_) => const LoginView());
    }
  }
}
