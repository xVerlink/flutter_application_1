import 'package:flutter/material.dart';

class ViewBoardItemCard extends StatelessWidget {
  final String taskTitle;
  final String taskDescription;
  const ViewBoardItemCard({
    required this.taskTitle,
    required this.taskDescription,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(taskTitle),
        subtitle: Text(taskDescription),
      ),
    );
  }
}