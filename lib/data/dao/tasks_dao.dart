import 'package:drift/drift.dart';
import 'package:flutter_application_1/data/database/app_database.dart';
import 'package:flutter_application_1/data/entity/tasks_table.dart';

part 'tasks_dao.g.dart';

@DriftAccessor(tables: [Tasks])
class TasksDao extends DatabaseAccessor<AppDatabase> with _$TasksDaoMixin {
  TasksDao(super.attachedDatabase);

  Stream<List<TaskRow>> watchAll() => (select(tasks)..orderBy([(t) => OrderingTerm.desc(t.id)])).watch();

  Future<int> insertTask(TasksCompanion entry) => into(tasks).insert(entry);
}