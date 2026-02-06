import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:flutter/material.dart';
import '../widgets/imaging_card.dart';

class ImagingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: MedicalRecordsService().getRecords(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final records = snapshot.data!
            .where((r) => r.radiology != null)
            .toList();

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: records.length,
          itemBuilder: (_, i) {
            return ImagingCard(record: records[i]);
          },
        );
      },
    );
  }
}










