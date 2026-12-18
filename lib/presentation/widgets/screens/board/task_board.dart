import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/domain/model/task.dart';
import 'package:flutter_application_1/presentation/notifier/tasks_notifier.dart';
import 'package:flutter_application_1/presentation/widgets/screens/board/view_board_item_card.dart';
import 'package:flutter_boardview/board_item.dart';
import 'package:flutter_boardview/board_list.dart';
import 'package:flutter_boardview/boardview.dart';
import 'package:flutter_boardview/boardview_controller.dart';
import 'package:provider/provider.dart';

class TaskBoard extends StatelessWidget {
  const TaskBoard({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TasksNotifier>();
    final List<Task> tasksToDo = viewModel.tasksToDo;
    final List<Task> tasksInProgress = viewModel.tasksInProgress;
    final List<Task> tasksDone = viewModel.tasksDone;

    final BoardViewController boardViewController = BoardViewController();

    return BoardView(
      boardViewController: boardViewController,
      lists: [
        _createBoardList(AppStrings.toDo, tasksToDo),
        _createBoardList(AppStrings.inProgress, tasksInProgress),
        _createBoardList(AppStrings.done, tasksDone)
      ],
    );
  }

  BoardList _createBoardList(String title, List<Task> tasks) {
    return BoardList(
      headerBackgroundColor: Colors.black,
      backgroundColor: const Color.fromARGB(255, 233, 226, 226),
      header: [
        Text(
          title,
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ],
      items: tasks.map((task) {
        return BoardItem(
          item: ViewBoardItemCard(
            taskTitle: task.title,
            taskDescription: task.description,
          ),
        );
      }).toList(),
    );
  }
}
