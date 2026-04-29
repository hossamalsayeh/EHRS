
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_tabs.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/surgery/pages/surgery_tab.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import '../../medical_history/pages/medical_history_tab.dart';
 
class PatientSearchPage extends StatefulWidget {
  const PatientSearchPage({super.key});
 
  @override
  State<PatientSearchPage> createState() => _PatientSearchPageState();
}
 
class _PatientSearchPageState extends State<PatientSearchPage> {
  int selectedIndex = 0;
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('search_patient'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(22),
                ),
              ),
            ),
            body: Column(
              children: [
                SizedBox(height: r.h(8)),
 
                
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: r.w(16)),
                  child: PatientSearchTabs(
                    selectedIndex: selectedIndex,
                    onChanged: (i) => setState(() => selectedIndex = i),
                  ),
                ),
 
                SizedBox(height: r.h(12)),
 
                
                Expanded(
                  child: selectedIndex == 0
                      ? const MedicalHistoryTab()
                      : const SurgeryTab(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

