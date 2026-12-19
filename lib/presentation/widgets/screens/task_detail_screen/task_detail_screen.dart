import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/notifier/tasks_notifier.dart';
import 'package:flutter_application_1/presentation/widgets/screens/task_detail_screen/task_detail_screen_content.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class TaskDetailScreen extends StatelessWidget {
  final int taskId;

  const TaskDetailScreen({required this.taskId, super.key});

  @override
  Widget build(BuildContext context) {
    final task = context.watch<TasksNotifier>().taskById(taskId);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6F8),
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: context.pop,
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
        ),
      ),
      body: TaskDetailScreenContent(task: task)
    );
  }
}