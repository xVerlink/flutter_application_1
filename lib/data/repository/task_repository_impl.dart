import 'package:drift/drift.dart';
import 'package:flutter_application_1/data/dao/tasks_dao.dart';
import 'package:flutter_application_1/data/database/app_database.dart';
import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/domain/repository/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
final TasksDao _dao;

TaskRepositoryImpl({required this._dao});

  @override
  Stream<List<Task>> watchTasks() {
    return _dao.watchAll().map((rows) => rows.map((taskRow) => _toDomain(taskRow)).toList());
  }

  @override
  Future<void> addTask({
    required String title,
    required String description,
    required String createdAt,
    required String deadline,
    required TaskStatus status}) async {
      await _dao.insertTask(TasksCompanion.insert(
        title: title,
        description: Value(description),
        createdAt: createdAt,
        deadline: deadline,
        status: status
      ));
  }

  Task _toDomain(TaskRow row) {
    return Task(
      id: row.id,
      title: row.title,
      description: row.description,
      createdAt: row.createdAt,
      deadline: row.deadline,
      status: row.status
    );
  }

  @override
  Future<void> updateTask({required int id, required TaskStatus status}) async {
    await _dao.updateStatus(id, status);
  }
}