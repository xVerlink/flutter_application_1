import 'package:flutter/material.dart';
import 'package:flutter_application_1/app.dart';
import 'package:flutter_application_1/data/database/app_database.dart';
import 'package:flutter_application_1/data/repository/task_repository_impl.dart';
import 'package:flutter_application_1/domain/repository/task_repository.dart';
import 'package:flutter_application_1/domain/usecase/add_task_use_case.dart';
import 'package:flutter_application_1/domain/usecase/update_status_use_case.dart';
import 'package:flutter_application_1/domain/usecase/watch_tasks_use_case.dart';
import 'package:flutter_application_1/presentation/notifier/tasks_notifier.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Task Tracker',
      theme: ThemeData(),         //TODO, но в конце, пусть сначала криво-косо заработает
      home: MultiProvider(
        providers: [
          Provider<AppDatabase>(
            create: (_) => AppDatabase(),
            dispose: (_, db) => db.close(),
          ),
          Provider<TaskRepository>(
            create: (context) => TaskRepositoryImpl(dao: context.read<AppDatabase>().tasksDao),
          ),
          ChangeNotifierProvider(
            create: (context) => TasksNotifier(
              addTaskUseCase: AddTaskUseCase(repository: context.read<TaskRepository>()),
              watchTasksUseCase: WatchTasksUseCase(repository: context.read<TaskRepository>()),
              updateStatusUseCase: UpdateStatusUseCase(repository: context.read<TaskRepository>())
            ),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}
