import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/domain/model/task.dart';

class TaskDetailScreenContent extends StatelessWidget {
  final Task task;

  const TaskDetailScreenContent({required this.task, super.key});

  String _statusText(TaskStatus status) {
    return switch (status) {
      TaskStatus.toDo => AppStrings.toDo,
      TaskStatus.inProgress => AppStrings.inProgress,
      TaskStatus.done => AppStrings.done,
    };
  }

  @override
  Widget build(BuildContext context) {
    final valueStyle = Theme.of(context).textTheme.bodyLarge;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.name),
          const SizedBox(height: 8),
          Text(task.title, style: valueStyle),
          const SizedBox(height: 32),

          Text(AppStrings.description),
          const SizedBox(height: 8),
          Text(task.description, style: valueStyle),
          const SizedBox(height: 32),

          Text(AppStrings.status),
          const SizedBox(height: 8),
          Text(_statusText(task.status), style: valueStyle),
          const SizedBox(height: 32),

          Text(AppStrings.deadline),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.event),
              const SizedBox(width: 8),
              Text(task.deadline, style: valueStyle),
            ],
          ),
        ],
      ),
    );
  }
}