import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/domain/usecase/add_task_use_case.dart';
import 'package:flutter_application_1/domain/usecase/update_status_use_case.dart';
import 'package:flutter_application_1/domain/usecase/watch_tasks_use_case.dart';

class TasksNotifier extends ChangeNotifier {
  final AddTaskUseCase addTaskUseCase;
  final WatchTasksUseCase watchTasksUseCase;
  final UpdateStatusUseCase updateStatusUseCase;
  late final StreamSubscription<List<Task>> _subscription;
  List<Task> _tasks = [];

  TasksNotifier({
    required this.addTaskUseCase,
    required this.watchTasksUseCase,
    required this.updateStatusUseCase
  }) {
    _subscription = watchTasksUseCase.watchTasks().listen((tasks) {
      _tasks = tasks;
      notifyListeners();
    });
  }


  List<Task> get tasksToDo => List.unmodifiable(_tasks.where((task) => task.status == TaskStatus.toDo));
  List<Task> get tasksInProgress => List.unmodifiable(_tasks.where((task) => task.status == TaskStatus.inProgress));
  List<Task> get tasksDone => List.unmodifiable(_tasks.where((task) => task.status == TaskStatus.done));
  Task taskById(int id) => _tasks.firstWhere((t) => t.id == id);

  Future<void> addTask({
    required String title,
    required String description,
    required String createdAt,
    required String deadline,
    required TaskStatus status,
  }) {
    return addTaskUseCase.addTask(
    title,
    description,
    createdAt,
    deadline, status
    );
  }

  Future<void> moveTask(int id, TaskStatus status) async {
    final task = taskById(id);
    if (task.status == status) return;
    await updateStatusUseCase.updateStatus(id, status);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
