import 'package:drift/drift.dart';
import 'package:flutter_application_1/domain/model/task.dart';

@DataClassName('TaskRow')
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get createdAt => text()();
  TextColumn get deadline => text().withDefault(const Constant(''))();
  TextColumn get status => textEnum<TaskStatus>()();
}