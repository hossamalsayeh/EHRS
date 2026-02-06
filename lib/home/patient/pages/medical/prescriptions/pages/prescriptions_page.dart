import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:flutter/material.dart';
import '../widgets/prescription_card.dart';



class PrescriptionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: MedicalRecordsService().getRecords(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final records = snapshot.data!
            .where((r) => r.prescription != null)
            .toList();

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: records.length,
          itemBuilder: (_, i) {
            return PrescriptionCard(record: records[i]);
          },
        );
      },
    );
  }
}







