import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:device_preview/device_preview.dart';
import 'app_constant.dart';
import 'splash_screen.dart'; // Ensure this file defines a SplashScreen class

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: AppConstant.APP_NAME,
      theme: ThemeData(
        primaryColor: AppConstant.PRIMARY_COLOR,
        scaffoldBackgroundColor: AppConstant.BACKGROUND_COLOR,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppConstant.PRIMARY_COLOR,
          background: AppConstant.BACKGROUND_COLOR,
          surface: AppConstant.SURFACE_COLOR,
          error: AppConstant.ERROR_COLOR,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}