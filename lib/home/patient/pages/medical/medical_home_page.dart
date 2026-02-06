
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'widgets/medical_top_tabs.dart';
import 'history/pages/medical_history_page.dart';
import 'imaging/pages/imaging_page.dart';
import 'prescriptions/pages/prescriptions_page.dart';

class MedicalHomePage extends StatefulWidget {
  const MedicalHomePage({super.key});

  @override
  State<MedicalHomePage> createState() => _MedicalHomePageState();
}

class _MedicalHomePageState extends State<MedicalHomePage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const MedicalHistoryPage(),
    ImagingPage(),
    PrescriptionsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            // backgroundColor: Colors.grey[100],
            backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                LocaleHelper.tr('medical'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              iconTheme: const IconThemeData(color: Colors.black),
            ),
            body: Column(
              children: [
                MedicalTopTabs(
                  currentIndex: currentIndex,
                  onChange: (index) {
                    if (index == currentIndex) return;
                    setState(() => currentIndex = index);
                  },
                ),
                Expanded(
                  child: IndexedStack(
                    index: currentIndex,
                    children: pages,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}








