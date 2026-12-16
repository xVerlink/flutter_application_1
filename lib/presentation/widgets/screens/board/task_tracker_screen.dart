import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/presentation/widgets/screens/board/task_tracker_screen_content.dart';

class TaskTrackerScreen extends StatelessWidget {
  const TaskTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.appBar,
                style: TextStyle(
                  fontSize: 26
                ),
              ),
              Text(
                'Сделать: Сделано 2 из 7', // Добавить viewModel и брать оттуда
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey
                ),
              )
            ],
          )
        ),
        body: BoardScreenContent(),
      )
    );
  }
}