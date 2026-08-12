import 'package:flutter/material.dart';
import 'package:reclation_management/core/theme/app_theme.dart';
import 'package:reclation_management/data/repositories/repository_impl.dart';
import 'package:reclation_management/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orange CRM',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: HomeScreen(repository: AppRepositoryImpl()),
    );
  }
}
