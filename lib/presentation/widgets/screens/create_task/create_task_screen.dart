import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/presentation/widgets/screens/create_task/create_task_screen_content.dart';
import 'package:go_router/go_router.dart';

class CreateTaskScreen extends StatelessWidget {
  const CreateTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: IconButton(onPressed: context.pop, icon: Icon(Icons.close)),
          titleSpacing: 0,
          title: Text(
            AppStrings.newTask,
            style: TextStyle(fontSize: 20)
          ),
        ),
        body: SingleChildScrollView(
          child: CreateTaskScreenContent()
        ),
      ),
    );
  }
}
