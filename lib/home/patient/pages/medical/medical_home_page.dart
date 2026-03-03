
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/notifiers/medical_records_notifier.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'widgets/medical_top_tabs.dart';
import 'history/pages/medical_history_page.dart';
import 'imaging/pages/imaging_page.dart';
import 'prescriptions/pages/prescriptions_page.dart';

class MedicalHomePage extends StatefulWidget {
  final String patientId;
  const MedicalHomePage({super.key, required this.patientId});

  @override
  State<MedicalHomePage> createState() => _MedicalHomePageState();
}

class _MedicalHomePageState extends State<MedicalHomePage> {
  int currentIndex = 0;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    MedicalRecordsRepository.loadRecords(widget.patientId);

    pages = [
      const MedicalHistoryPage(),
      ImagingPage(patientId: widget.patientId),
      PrescriptionsPage(patientId: widget.patientId),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            // backgroundColor: const Color(0xffF7F8FA),
            appBar: AppBar(
              // backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                LocaleHelper.tr('medical'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(22),
                  // color: Colors.black,
                ),
              ),
              iconTheme: IconThemeData(
                color: Colors.black,
                size: r.sp(22),
              ),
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









