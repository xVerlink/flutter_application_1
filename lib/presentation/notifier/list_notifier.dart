import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/model/task.dart';

class ListNotifier extends ChangeNotifier {
  final List<Task> _tasksToDo = [Task(title: 'title', description: 'description')];
  List<Task> get tasksToDo => List.unmodifiable(_tasksToDo);

  final List<Task> _tasksInProgress = [];
  List<Task> get tasksInProgress => List.unmodifiable(_tasksInProgress);
  
  final List<Task> _tasksDone = [];
  List<Task> get tasksDone => List.unmodifiable(_tasksDone);
}