
import 'package:ehr_app/home/doctor/pages/medical_history/history_filter_tabs.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/doctor_surgeries_page.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/doctor_medical_records_page.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MedicalHistoryHomePage extends StatefulWidget {
  final String doctorId;
  const MedicalHistoryHomePage({super.key, required this.doctorId});

  @override
  State<MedicalHistoryHomePage> createState() => _MedicalHistoryHomePageState();
}

class _MedicalHistoryHomePageState extends State<MedicalHistoryHomePage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          // centerTitle: true,
          title: Text(
            LocaleHelper.tr("medicalHistory"),
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: responsive.sp(20)),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: responsive.w(16), vertical: responsive.h(8)),
              child: HistoryFilterTabs(
                selectedIndex: _selectedTab,
                onChanged: (index) => setState(() => _selectedTab = index),
                isCompact: true,
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: [
                  DoctorMedicalRecordsPage(doctorId: widget.doctorId),
                  DoctorSurgeriesPage(doctorId: widget.doctorId),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}









