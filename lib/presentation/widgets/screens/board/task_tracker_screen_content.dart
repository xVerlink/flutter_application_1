import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/presentation/widgets/screens/board/task_board.dart';
import 'package:go_router/go_router.dart';

class BoardScreenContent extends StatefulWidget {
  const BoardScreenContent({super.key});

  @override
  State<BoardScreenContent> createState() => _BoardScreenContentState();
}

class _BoardScreenContentState extends State<BoardScreenContent> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Expanded(child: TaskBoard()),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white
            ),
            onPressed: () {
              context.push('/create');
            },
            child: Text(AppStrings.createTask)
          ),
        ],
      ),
    );
  }
}