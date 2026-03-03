
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecordCardWidget extends StatelessWidget {
  final MedicalRecordModel record;
  final Responsive responsive;

  const RecordCardWidget({super.key, required this.record, required this.responsive});

  @override
  Widget build(BuildContext context) {
    final patient = FakePatientsService.getPatientById(record.patientId);
    final r = responsive;

    return GestureDetector(
      onTap: () {
        if (patient != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PatientProfilePage(
                patientId: patient['id'],
                isReadOnly: true,
              ),
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: r.w(8),
              offset: Offset(0, r.h(4)),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    patient?['name'] ?? LocaleHelper.tr("unknownPatient"),
                    style: TextStyle(fontSize: r.sp(14), fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: r.w(8)),
                Text(
                  DateFormat.yMMMd().format(record.date),
                  style: TextStyle(color: Colors.grey, fontSize: r.sp(10)),
                ),
                SizedBox(width: r.w(8)),
                Icon(Icons.arrow_forward_ios_rounded, size: r.sp(14), color: Colors.grey),
              ],
            ),
            SizedBox(height: r.h(14)),
            if (record.diagnosis.isNotEmpty) ...[
              Text(LocaleHelper.tr("diagnosis"),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: r.sp(14),color: Theme.of(context).primaryColor )),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(record.diagnosis, style: TextStyle(fontSize: r.sp(14))),
              ),
              SizedBox(height: r.h(12)),
            ],
            if (record.treatment != null && record.treatment!.isNotEmpty) ...[
              Text(LocaleHelper.tr("treatment"),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: r.sp(14),color: Theme.of(context).primaryColor),),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(record.treatment!, style: TextStyle(fontSize: r.sp(14))),
              ),
            ],
          ],
        ),
      ),
    );
  }
}










