
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/notifiers/medical_records_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import '../widgets/prescription_card.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';

class ActivePrescriptionsPage extends StatelessWidget {
  final String patientId;
  const ActivePrescriptionsPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder<List<MedicalRecordModel>>(
      valueListenable: MedicalRecordsNotifier.records,
      builder: (_, records, __) {
        final activeRecords = records
            .where(
              (r) =>
                  r.patientId == patientId &&
                  DateTime.now().difference(r.date).inDays <= 30 &&
                  ((r.prescription != null &&
                          r.prescription!.image.isNotEmpty) ||
                      (r.diagnosis != null &&
                          r.diagnosis!.isNotEmpty) ||
                      (r.treatment != null &&
                          r.treatment!.isNotEmpty) ||
                      (r.chiefComplaint != null &&
                          r.chiefComplaint!.isNotEmpty)),
            )
            .toList();

        if (activeRecords.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: Text(
                LocaleHelper.tr("noActivePrescriptions"),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: r.sp(14),
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(r.w(16)),
          itemCount: activeRecords.length,
          itemBuilder: (_, i) =>
              PrescriptionCard(record: activeRecords[i]),
        );
      },
    );
  }
}














