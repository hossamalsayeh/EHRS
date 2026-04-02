
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_details_page.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecordCardWidget extends StatefulWidget {
  final MedicalRecordModel record;
  final Responsive responsive;

  const RecordCardWidget({
    super.key,
    required this.record,
    required this.responsive,
  });

  @override
  State<RecordCardWidget> createState() => _RecordCardWidgetState();
}

class _RecordCardWidgetState extends State<RecordCardWidget> {
  bool _pressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _pressed = true);
  }

  void _onTapUp(TapUpDetails details) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) setState(() => _pressed = false);

    final PatientModel? patient =
        FakePatientsService.getPatientById(widget.record.patientId);

    if (patient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecordDetailsPage(record: widget.record),
        ),
      );
    }
  }

  void _onTapCancel() {
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;

    final PatientModel? patient =
        FakePatientsService.getPatientById(widget.record.patientId);

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: EdgeInsets.symmetric(
          horizontal: r.w(16),
          vertical: r.h(8),
        ),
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
                    patient?.name ??
                        LocaleHelper.tr("unknownPatient"),
                    style: TextStyle(
                      fontSize: r.sp(14),
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: r.w(8)),
                Text(
                  DateFormat.yMMMd().format(widget.record.date),
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: r.sp(10),
                  ),
                ),
                SizedBox(width: r.w(8)),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: r.sp(14),
                  color: Colors.grey,
                ),
              ],
            ),
            SizedBox(height: r.h(14)),

            /// Diagnosis
            if (widget.record.diagnosis.isNotEmpty) ...[
              Text(
                LocaleHelper.tr("diagnosis"),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(14),
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(
                  widget.record.diagnosis,
                  style: TextStyle(fontSize: r.sp(14)),
                ),
              ),
              SizedBox(height: r.h(12)),
            ],

            if (widget.record.treatment != null &&
                widget.record.treatment!.isNotEmpty) ...[
              Text(
                LocaleHelper.tr("treatment"),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: r.sp(14),
                  color: Theme.of(context).primaryColor,
                ),
              ),
              SizedBox(height: r.h(6)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(r.w(12)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.04),
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Text(
                  widget.record.treatment!,
                  style: TextStyle(fontSize: r.sp(14)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}











