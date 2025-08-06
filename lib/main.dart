import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/constants/app.route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Video App',
      initialRoute: AppPaths.splashScreen,
      debugShowCheckedModeBanner: false,
      getPages: AppRoute.route,
    );
  }
}
