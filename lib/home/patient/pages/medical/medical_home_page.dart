
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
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

  @override
  void initState() {
    super.initState();
    context.read<MedicalRecordsCubit>().loadPatientRecords(widget.patientId);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {

        final pages = [
          const MedicalHistoryPage(),
          ImagingPage(patientId: widget.patientId),
          PrescriptionsPage(patientId: widget.patientId),
        ];

        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              elevation: 0,
              title: Text(
                LocaleHelper.tr('medical'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(22),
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

