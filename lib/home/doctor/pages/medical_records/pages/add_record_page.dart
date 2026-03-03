
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/radiology_model.dart';
import 'package:ehr_app/core/models/prescription_model.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AddRecordPage extends StatefulWidget {
  final String doctorId;
  const AddRecordPage({super.key, required this.doctorId});

  @override
  State<AddRecordPage> createState() => _AddRecordPageState();
}

class _AddRecordPageState extends State<AddRecordPage> {
  final _patientId = TextEditingController();
  final _chiefComplaint = TextEditingController();
  final _diagnosis = TextEditingController();
  final _clinicalNotes = TextEditingController();
  final _treatment = TextEditingController();

  File? _radiologyImage;
  File? _prescriptionImage;

  final MedicalRecordsService _service = MedicalRecordsService();
  Map<String, dynamic>? doctorData;

  late Responsive resp;

  @override
  void initState() {
    super.initState();
    doctorData = FakeDoctorsService.getDoctorById(widget.doctorId);
  }

  Future<void> _pickImage(bool isRadiology) async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isRadiology) {
          _radiologyImage = File(image.path);
        } else {
          _prescriptionImage = File(image.path);
        }
      });
    }
  }

  Widget _buildInputField(String label, TextEditingController controller,
      {int maxLines = 1, bool enabled = true}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
              offset: Offset(0, 20 * resp.scaleHeight * (1 - value)), child: child),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(16)),
        child: TextField(
          controller: controller,
          enabled: enabled,
          maxLines: maxLines,
          style: TextStyle(fontSize: resp.sp(14)),
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                EdgeInsets.symmetric(horizontal: resp.w(12), vertical: resp.h(14)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(resp.w(14)),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker(String title, File? image, VoidCallback onTap) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
              offset: Offset(0, 20 * resp.scaleHeight * (1 - value)), child: child),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(10)),
        padding: EdgeInsets.all(resp.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(resp.w(16)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: resp.sp(11))),
            SizedBox(height: resp.h(10)),
            Row(
              children: [
                ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade200,
                    foregroundColor: Colors.black87,
                    elevation: 0,
                  ),
                  child: Text(LocaleHelper.tr("chooseFile"),
                      style: TextStyle(fontSize: resp.sp(12))),
                ),
                SizedBox(width: resp.w(12)),
                if (image != null)
                  Icon(Icons.check_circle, color: Colors.green, size: resp.sp(20))
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitRecord() async {
    if (_patientId.text.isEmpty || _diagnosis.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr("enterPatientIdAndDiagnosis"))),
      );
      return;
    }

    final patient = FakePatientsService.getPatientById(_patientId.text);
    if (patient == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr("patientNotRegistered"))),
      );
      return;
    }

    final autoAppointmentId = "APT-${DateTime.now().millisecondsSinceEpoch}";

    await _service.addRecord(
      patientId: _patientId.text,
      doctorId: widget.doctorId,
      appointmentId: autoAppointmentId,
      chiefComplaint: _chiefComplaint.text,
      diagnosis: _diagnosis.text,
      clinicalNotes: _clinicalNotes.text,
      treatment: _treatment.text,
      radiology: _radiologyImage != null
          ? RadiologyModel(
              image: _radiologyImage!.path,
              report: '',
              date: DateTime.now().toIso8601String(),
            )
          : null,
      prescription: _prescriptionImage != null
          ? PrescriptionModel(
              image: _prescriptionImage!.path,
              date: DateTime.now(),
            )
          : null,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);
    final autoAppointmentId = "APT-${DateTime.now().millisecondsSinceEpoch}";

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
            centerTitle: true,
          title: Text(LocaleHelper.tr("addMedicalRecord"),
              style: TextStyle(fontSize: resp.sp(20))),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(resp.w(16)),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(resp.w(12)),
                      margin: EdgeInsets.only(bottom: resp.h(16)),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(resp.w(12)),
                      ),
                      child: Text(
                        "${LocaleHelper.tr("doctorId")}: ${doctorData?['id'] ?? widget.doctorId}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: resp.sp(9)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  SizedBox(width: resp.w(12)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(resp.w(12)),
                      margin: EdgeInsets.only(bottom: resp.h(16)),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(resp.w(12)),
                      ),
                      child: Text(
                        "${LocaleHelper.tr("appointmentId")}: $autoAppointmentId",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: resp.sp(9)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
              _buildInputField(LocaleHelper.tr("patientId"), _patientId),
              _buildInputField(LocaleHelper.tr("chiefComplaint"), _chiefComplaint),
              _buildInputField(LocaleHelper.tr("diagnosis"), _diagnosis),
              _buildInputField(LocaleHelper.tr("clinicalNotes"), _clinicalNotes,
                  maxLines: 3),
              _buildInputField(LocaleHelper.tr("treatment"), _treatment,
                  maxLines: 3),
              _buildImagePicker(LocaleHelper.tr("radiologyImage"), _radiologyImage,
                  () => _pickImage(true)),
              _buildImagePicker(LocaleHelper.tr("prescriptionImage"),
                  _prescriptionImage, () => _pickImage(false)),
              SizedBox(height: resp.h(16)),
              _AnimatedAddButton(onTap: _submitRecord, resp: resp),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedAddButton extends StatefulWidget {
  final VoidCallback onTap;
  final Responsive resp;
  const _AnimatedAddButton({required this.onTap, required this.resp});

  @override
  State<_AnimatedAddButton> createState() => _AnimatedAddButtonState();
}

class _AnimatedAddButtonState extends State<_AnimatedAddButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.resp;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(Duration(milliseconds: (100 * r.scaleWidth).toInt()));
        if (!mounted) return;
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.95)) : Matrix4.identity(),
        height: r.h(55),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(r.w(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: r.w(8),
              offset: Offset(0, r.h(3)),
            ),
          ],
        ),
        child: Center(
          child: Text(
            "+ Add Record",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: r.sp(14)),
          ),
        ),
      ),
    );
  }
}




























