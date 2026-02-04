import 'package:airbnb_v1/bindings/main_binding.dart';
import 'package:airbnb_v1/controllers/navbar_controller.dart';
import 'package:airbnb_v1/lang/translation.dart';

import 'package:airbnb_v1/theme/app_theme.dart';
import 'package:airbnb_v1/views/history_screen.dart';
import 'package:airbnb_v1/controllers/property_controller';
import 'package:airbnb_v1/controllers/wishlist_controller.dart';
import 'package:airbnb_v1/views/auth/auth_screen.dart';
import 'package:airbnb_v1/views/main_screen.dart';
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
      title: 'AirBnB',
      translations: AppTranslation(),
      locale: const Locale('en'),
      fallbackLocale: const Locale('en'),
      initialBinding: MainBinding(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: const AuthScreen(),
    );
  }
}

