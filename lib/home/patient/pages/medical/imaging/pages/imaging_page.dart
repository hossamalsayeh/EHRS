import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/notifiers/medical_records_notifier.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/home/patient/pages/medical/imaging/widgets/imaging_card.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ImagingPage extends StatelessWidget {
  final String patientId;
  const ImagingPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    return ValueListenableBuilder<List<MedicalRecordModel>>(
      valueListenable: MedicalRecordsNotifier.records,
      builder: (_, records, __) {
        final radiologyRecords = records
            .where((r) => r.radiology != null && r.patientId == patientId)
            .toList();

        radiologyRecords.sort((a, b) {
          final dateA = DateTime.parse(a.radiology!.date);
          final dateB = DateTime.parse(b.radiology!.date);
          return dateB.compareTo(dateA); 
        });

        if (radiologyRecords.isEmpty) {
          return Center(
            child: Text(
              LocaleHelper.tr('no_radiology_records'),
              style: TextStyle(
                fontSize: res.sp(14),
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(res.w(16)),
          itemCount: radiologyRecords.length,
          itemBuilder: (_, i) => ImagingCard(record: radiologyRecords[i]),
        );
      },
    );
  }
}
