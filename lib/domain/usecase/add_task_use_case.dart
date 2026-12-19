import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/domain/repository/task_repository.dart';

class AddTaskUseCase {
  final TaskRepository _repository;

  AddTaskUseCase({required this._repository});

  Future<void> addTask(
    String title,
    String description,
    String createdAt,
    String deadline,
    TaskStatus status,
  ) {
    return _repository.addTask(
      title: title,
      description: description,
      createdAt: createdAt,
      deadline: deadline,
      status: status,
    );
  }
}
