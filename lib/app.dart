import 'package:flutter/material.dart';
import 'package:utility_toolkit_app/core/theme/theme.dart';
import 'package:utility_toolkit_app/features/home/presentation/pages/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Utility Toolkit App',
      theme: UtilityToolkitAppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
