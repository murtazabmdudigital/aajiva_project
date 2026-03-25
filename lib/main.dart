import 'package:aajiva_project/module/auth/views/login_screen.dart';
import 'package:aajiva_project/module/auth/views/otp_screen.dart';
import 'package:aajiva_project/module/categories/views/category_screen.dart';
import 'package:aajiva_project/module/home/views/home_screen.dart';
import 'package:aajiva_project/module/splash/splash_screen.dart';
import 'package:aajiva_project/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'module/bottom_navBar/bottom_nav_bar.dart';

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
      title: 'Flutter Demo',
      // home:  SplashScreen(),
      getPages: AppRoutes.routes,
    );
  }
}

