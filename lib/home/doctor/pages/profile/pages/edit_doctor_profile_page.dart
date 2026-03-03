
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class EditDoctorProfilePage extends StatefulWidget {
  final String doctorId;
  const EditDoctorProfilePage({super.key, required this.doctorId});

  @override
  State<EditDoctorProfilePage> createState() => _EditDoctorProfilePageState();
}

class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
  late TextEditingController nameCtrl;
  late TextEditingController specialtyCtrl;
  late TextEditingController licenseCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController hospitalCtrl;
  late TextEditingController areaCtrl;
  late TextEditingController aboutCtrl;

  Map<String, dynamic>? doctorData;

  @override
  void initState() {
    super.initState();
    doctorData = FakeDoctorsService.getDoctorById(widget.doctorId);
    if (doctorData != null) {
      licenseCtrl = TextEditingController(text: doctorData!['medicalLicense']);
      nameCtrl = TextEditingController(text: doctorData!['name']);
      specialtyCtrl = TextEditingController(text: doctorData!['specialty']);
      emailCtrl = TextEditingController(text: doctorData!['email']);
      phoneCtrl = TextEditingController(text: doctorData!['phone']);
      hospitalCtrl = TextEditingController(text: doctorData!['hospital']);
      areaCtrl = TextEditingController(text: doctorData!['area']);
      aboutCtrl = TextEditingController(text: doctorData!['about']);
    }
  }

  void _save() {
    if (doctorData != null) {
      FakeDoctorsService.updateDoctor(widget.doctorId, {
        "name": nameCtrl.text,
        "specialty": specialtyCtrl.text,
        "email": emailCtrl.text,
        "phone": phoneCtrl.text,
        "hospital": hospitalCtrl.text,
        "area": areaCtrl.text,
        "about": aboutCtrl.text,
      });
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (doctorData == null) {
      return Scaffold(
          body: Center(child: Text(LocaleHelper.tr('doctorNotFound'))));
    }

    final scale = MediaQuery.of(context).size.width / 375; // base width

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
         centerTitle: true,
        // backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          LocaleHelper.tr('edit_profile'),
          style: TextStyle(
              fontSize: 20 * scale),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16 * scale),
        child: Column(
          children: [
            _field(LocaleHelper.tr('medical_license'), licenseCtrl,
                readOnly: true,
                filledColor: Colors.grey.shade200,
                scale: scale),
            _field(LocaleHelper.tr('name'), nameCtrl, scale: scale),
            _field(LocaleHelper.tr('specialty'), specialtyCtrl, scale: scale),
            _field(LocaleHelper.tr('email'), emailCtrl, scale: scale),
            _field(LocaleHelper.tr('phone'), phoneCtrl, scale: scale),
            _field(LocaleHelper.tr('affiliatedhospital'), hospitalCtrl,
                scale: scale),
            _field(LocaleHelper.tr('area'), areaCtrl, scale: scale),
            _field(LocaleHelper.tr('about'), aboutCtrl, maxLines: 4, scale: scale),
            SizedBox(height: 20 * scale),
            GestureDetector(
              onTap: _save,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 12 * scale),
                decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(14 * scale)),
                child: Center(
                  child: Text(LocaleHelper.tr('save'),
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16 * scale,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl,
      {int maxLines = 1,
      bool readOnly = false,
      Color? filledColor,
      required double scale}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12 * scale),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        readOnly: readOnly,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: filledColor ?? Colors.white,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(14 * scale)),
        ),
        style: TextStyle(fontSize: 13 * scale),
      ),
    );
  }
}





