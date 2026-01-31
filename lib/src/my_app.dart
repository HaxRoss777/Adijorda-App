import 'package:adijorda/src/routes/pages.dart';
// import 'package:adijorda/src/utils/app_colors.dart';
// import 'package:adijorda/src/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      initialRoute: Pages.initial,
      routes: Pages.routes,
    );
  }
}
