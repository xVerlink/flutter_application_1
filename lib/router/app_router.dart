import 'package:flutter_application_1/presentation/widgets/screens/board/task_tracker_screen.dart';
import 'package:flutter_application_1/presentation/widgets/screens/create_task/create_task_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => TaskTrackerScreen(),
    ),
    GoRoute(
      path: '/create',
      builder: (context, state) => CreateTaskScreen(),
    )
  ]
);