import 'package:flutter/material.dart';
import 'package:flutter_application_1/assets/app_strings.dart';
import 'package:flutter_application_1/router/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      theme: ThemeData(),
      routerConfig: appRouter,
    );
  }
}