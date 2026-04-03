
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:io';

import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

class SurgeryCardWidget extends StatefulWidget {
  final SurgeryModel surgery;
  final Responsive resp;
  final VoidCallback onUpdated;

  const SurgeryCardWidget({
    super.key,
    required this.surgery,
    required this.resp,
    required this.onUpdated,
  });

  @override
  State<SurgeryCardWidget> createState() => _SurgeryCardWidgetState();
}

class _SurgeryCardWidgetState extends State<SurgeryCardWidget> {
  PatientModel? patient;

  @override
  void initState() {
    super.initState();
    _loadPatient();
  }

  void _loadPatient() {
    patient =
        FakePatientsService.getPatientById(widget.surgery.patientId);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.resp;

    final patientName = patient?.name ?? 'Unknown Patient';
    final patientImage = patient?.image ?? '';
    final patientId = patient?.id ?? 'Unknown ID';

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: r.w(14),
        vertical: r.h(10),
      ),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              CircleAvatar(
                radius: r.sp(24),
                backgroundImage: _getImage(patientImage),
              ),
              SizedBox(width: r.w(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patientName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(16),
                      ),
                    ),
                    SizedBox(height: r.h(4)),
                    Text(
                      'ID: $patientId',
                      style: TextStyle(
                        fontSize: r.sp(12),
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddSurgeryPage(
                        doctorId: widget.surgery.doctorId,
                        surgeryToEdit: widget.surgery,
                      ),
                    ),
                  );

                  widget.onUpdated();
                  _loadPatient();
                  if (mounted) setState(() {});
                },
              ),
            ],
          ),

          SizedBox(height: r.h(12)),

          /// SURGERY TYPE
          Text(
            widget.surgery.surgeryType,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: r.sp(14),
              color: Theme.of(context).primaryColor,
            ),
          ),

          SizedBox(height: r.h(4)),

          Text(
            DateFormat('dd/MM/yyyy').format(widget.surgery.date),
            style: TextStyle(
              fontSize: r.sp(12),
              color: Colors.grey.shade600,
            ),
          ),

          SizedBox(height: r.h(4)),

          if (widget.surgery.notes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(r.w(12)),
              margin: EdgeInsets.only(top: r.h(8)),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(r.w(12)),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                widget.surgery.notes,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: r.sp(12)),
              ),
            ),
        ],
      ),
    );
  }

  ImageProvider _getImage(String path) {
    if (path.isEmpty) {
      return const AssetImage('images/patient.avif');
    }

    if (path.startsWith('http')) {
      return NetworkImage(path);
    }

    if (File(path).existsSync()) {
      return FileImage(File(path));
    }

    return const AssetImage('images/patient.avif');
  }
}









