import 'package:drift/backends.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_application_1/data/dao/tasks_dao.dart';
import 'package:flutter_application_1/data/entity/tasks_table.dart';
import 'package:flutter_application_1/domain/model/task.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Tasks], daos: [TasksDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'task_tracker'));

  @override
  int get schemaVersion => 1;
}