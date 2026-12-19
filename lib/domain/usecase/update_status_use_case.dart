import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/domain/repository/task_repository.dart';

class UpdateStatusUseCase {
  final TaskRepository _repository;

  UpdateStatusUseCase({
    required this._repository
  });

  Future<void> updateStatus(int id, TaskStatus status) {
    return _repository.updateTask(id: id, status: status);
  }
}