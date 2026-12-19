import 'package:flutter_application_1/domain/model/task.dart';

abstract interface class TaskRepository {
  Stream<List<Task>> watchTasks();
  Future<void> addTask({
    required String title,
    required String description,
    required String createdAt,
    required String deadline,
    required TaskStatus status
  });

  Future<void> updateTask({
    required int id,
    required TaskStatus status
  });
}