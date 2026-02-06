
import 'package:ehr_app/home/firstscreen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // استخدام getter الجديد
      locale: LocaleHelper.currentLocale,


      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],

      // Delegates مهمة جدًا لتجنب warnings
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // اتجاه النص حسب اللغة
      builder: (context, child) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child!,
        );
      },

      home: HomePage(),
    );
  }
}

