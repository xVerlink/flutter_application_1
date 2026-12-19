import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/domain/repository/task_repository.dart';

class WatchTasksUseCase {
  final TaskRepository _repository;

  WatchTasksUseCase({required this._repository});

  Stream<List<Task>> watchTasks() {
    return _repository.watchTasks();
  }
}