import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'routes.dart';  // ← تأكد إن هذا السطر موجود وصحيح

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق البلديات',
      debugShowCheckedModeBanner: false,           // اختياري: يشيل الـ debug banner
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black87),
        ),
        useMaterial3: true,                         // اختياري: يفعّل Material 3
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar', ''),   // أوسع دعم للعربية (بدل 'AE' لو بدك يشتغل في كل الدول العربية)
      ],
      locale: const Locale('ar'),
      initialRoute: '/welcome',
      routes: routes,         // ← هنا المفتاح: لازم 'routes' معرّف في routes.dart
    );
  }
}


