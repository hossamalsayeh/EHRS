
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'record_image_viewer_page.dart';

class RecordDetailsPage extends StatelessWidget {
  final MedicalRecordModel record;

  const RecordDetailsPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final PatientModel? patient =
        FakePatientsService.getPatientById(record.patientId);

    ImageProvider patientImage;

    if (patient != null &&
        patient.image != null &&
        patient.image!.isNotEmpty) {
      final img = patient.image!;

      if (img.startsWith('assets/')) {
        patientImage = AssetImage(img);
      } else if (img.startsWith('http')) {
        patientImage = NetworkImage(img);
      } else if (File(img).existsSync()) {
        patientImage = FileImage(File(img));
      } else {
        patientImage = const AssetImage('images/patient.avif');
      }
    } else {
      patientImage = const AssetImage('images/patient.avif');
    }

    final formattedDate =
        DateFormat('dd/MM/yyyy').format(record.date);

    final items = <_TimelineItem>[
      if (record.chiefComplaint != null &&
          record.chiefComplaint!.isNotEmpty)
        _TimelineItem(
          icon: Icons.sick,
          title: LocaleHelper.tr("chiefComplaint"),
          content: record.chiefComplaint!,
        ),
      if (record.diagnosis != null &&
          record.diagnosis!.isNotEmpty)
        _TimelineItem(
          icon: Icons.health_and_safety,
          title: LocaleHelper.tr("diagnosis"),
          content: record.diagnosis!,
        ),
      if (record.treatment != null &&
          record.treatment!.isNotEmpty)
        _TimelineItem(
          icon: Icons.medication,
          title: LocaleHelper.tr("treatment"),
          content: record.treatment!,
        ),
      if (record.clinicalNotes != null &&
          record.clinicalNotes!.isNotEmpty)
        _TimelineItem(
          icon: Icons.notes,
          title: LocaleHelper.tr("clinicalNotes"),
          content: record.clinicalNotes!,
        ),
      if (record.radiology != null &&
          record.radiology!.image.isNotEmpty)
        _TimelineItem(
          icon: Icons.monitor_heart,
          title: LocaleHelper.tr("radiologyImage"),
          imagePath: record.radiology!.image,
        ),
      if (record.prescription != null &&
          record.prescription!.image.isNotEmpty)
        _TimelineItem(
          icon: Icons.receipt_long,
          title: LocaleHelper.tr("prescriptionImage"),
          imagePath: record.prescription!.image,
        ),
    ];

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            LocaleHelper.tr("medicalRecordDetails"),
            style: TextStyle(fontSize: r.sp(18)),
          ),
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(r.w(16)),
          itemCount: items.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return _PressablePatientHeader(
                patient: patient,
                patientImage: patientImage,
                formattedDate: formattedDate,
                r: r,
              );
            }

            final item = items[index - 1];
            return _TimelineCard(item: item);
          },
        ),
      ),
    );
  }
}

class _PressablePatientHeader extends StatefulWidget {
  final PatientModel? patient;
  final ImageProvider patientImage;
  final String formattedDate;
  final Responsive r;

  const _PressablePatientHeader({
    super.key,
    required this.patient,
    required this.patientImage,
    required this.formattedDate,
    required this.r,
  });

  @override
  State<_PressablePatientHeader> createState() =>
      _PressablePatientHeaderState();
}

class _PressablePatientHeaderState
    extends State<_PressablePatientHeader> {
  bool _pressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _pressed = true);
  }

  void _onTapUp(TapUpDetails details) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) setState(() => _pressed = false);

    if (widget.patient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PatientProfilePage(
            patientId: widget.patient!.id,
            isReadOnly: true,
          ),
        ),
      );
    }
  }

  void _onTapCancel() {
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.r;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: Container(
          margin: EdgeInsets.only(bottom: r.h(12)),
          padding: EdgeInsets.all(r.w(16)),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(r.w(14)),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 6)
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: r.sp(24),
                backgroundImage: widget.patientImage,
              ),
              SizedBox(width: r.w(12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.patient?.name ??
                          LocaleHelper.tr("unknownPatient"),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(15),
                      ),
                    ),
                    SizedBox(height: r.h(4)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: r.w(10),
                        vertical: r.h(4),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(.12),
                        borderRadius: BorderRadius.circular(r.w(10)),
                      ),
                      child: Text(
                        widget.formattedDate,
                        style: TextStyle(
                          fontSize: r.sp(11),
                          color: Colors.blueAccent,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineItem {
  final String title;
  final String? content;
  final String? imagePath;
  final IconData icon;

  _TimelineItem({
    required this.icon,
    required this.title,
    this.content,
    this.imagePath,
  });
}

class _TimelineCard extends StatelessWidget {
  final _TimelineItem item;

  const _TimelineCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bool isImage =
        item.imagePath != null && item.imagePath!.isNotEmpty;

    return Padding(
      padding: EdgeInsets.only(bottom: r.h(4)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(r.w(8)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  color: Colors.blueAccent,
                  size: r.sp(16),
                ),
              ),
              Container(
                width: 2,
                height: isImage ? r.h(120) : r.h(60),
                color: Colors.grey.shade300,
              )
            ],
          ),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: r.sp(14),
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: r.h(2)),
                if (isImage)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecordImageViewerPage(
                            imagePath: item.imagePath!,
                            heroTag: item.imagePath!,
                            title: item.title,
                          ),
                        ),
                      );
                    },
                    child: Hero(
                      tag: item.imagePath!,
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(r.w(12)),
                        child: Image(
                          image: item.imagePath!.startsWith('assets/')
                              ? AssetImage(item.imagePath!)
                                  as ImageProvider
                              : FileImage(File(item.imagePath!)),
                          height: r.h(150),
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(r.w(12)),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius:
                          BorderRadius.circular(r.w(12)),
                      border:
                          Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      item.content ?? "",
                      style:
                          TextStyle(fontSize: r.sp(13), height: 1.4),
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}









