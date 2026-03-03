
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'active_prescriptions_page.dart';
import 'past_prescriptions_page.dart';

class PrescriptionsPage extends StatelessWidget {
  final String patientId;
  const PrescriptionsPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelStyle: TextStyle(
              fontSize: r.sp(14),
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: r.sp(13),
            ),
            tabs: [
              Tab(text: LocaleHelper.tr("active")),
              Tab(text: LocaleHelper.tr("past")),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ActivePrescriptionsPage(patientId: patientId),
                PastPrescriptionsPage(patientId: patientId),
              ],
            ),
          ),
        ],
      ),
    );
  }
}










