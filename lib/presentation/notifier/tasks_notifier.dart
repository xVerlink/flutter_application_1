import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/model/task.dart';

class TasksNotifier extends ChangeNotifier {
  final List<Task> tasks = [];

  List<Task> get tasksToDo => List.unmodifiable(tasks.where((task) => task.status == TaskStatus.toDo));
  List<Task> get tasksInProgress => List.unmodifiable(tasks.where((task) => task.status == TaskStatus.inProgress));
  List<Task> get tasksDone => List.unmodifiable(tasks.where((task) => task.status == TaskStatus.done));

  void addTask(
    String title,
    String description,
    String createdAt,
    TaskStatus status,
  ) {
    tasks.add(
      Task(
        title: title,
        description: description,
        createdAt: createdAt,
        status: status,
      ),
    );
  }

  //final List<Task> _tasksToDo = [Task(title: 'title', description: 'description')];
  //List<Task> get tasksToDo => List.unmodifiable(_tasksToDo);

  //final List<Task> _tasksInProgress = [];
  //List<Task> get tasksInProgress => List.unmodifiable(_tasksInProgress);

  //final List<Task> _tasksDone = [];
  //List<Task> get tasksDone => List.unmodifiable(_tasksDone);
}
