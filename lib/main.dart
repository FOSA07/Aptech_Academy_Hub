import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme.dart';
import 'package:flutter_application_1/view/onboard/splash.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: kDebugMode,
      builder: (context) => const InitialScreen(),
    ),
  );
}

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ApTech Academy Hub',
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      home: const Splash(),
    );
  }
}
