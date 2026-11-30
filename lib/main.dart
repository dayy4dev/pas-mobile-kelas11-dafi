import 'package:dafi_23/routes.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "PAS Kuliner",
      theme: AppTheme.lightTheme,
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}