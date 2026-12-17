import 'package:flutter/material.dart';
import 'package:flutter_application_1/app.dart';
import 'package:flutter_application_1/presentation/notifier/tasks_notifier.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(MaterialApp(
    title: 'Task Tracker',
    theme: ThemeData(),               //TODO, но в конце, пусть сначала криво-косо заработает
    home: ChangeNotifierProvider(
      create: (_) => TasksNotifier(),
      child: const MyApp(),    
    ),
  ));
}