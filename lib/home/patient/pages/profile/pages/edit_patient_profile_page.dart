
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class EditPatientProfilePage extends StatefulWidget {
  const EditPatientProfilePage({super.key});

  @override
  State<EditPatientProfilePage> createState() =>
      _EditPatientProfilePageState();
}

class _EditPatientProfilePageState
    extends State<EditPatientProfilePage> {
  late TextEditingController patientIdCtrl;
  late TextEditingController ssnCtrl;
  late TextEditingController nameCtrl;
  late TextEditingController addressCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController ageCtrl;
  late TextEditingController birthDateCtrl;
  late TextEditingController heightCtrl;
  late TextEditingController weightCtrl;

  String genderKey = PatientSession.genderKey;
  String bloodTypeKey = PatientSession.bloodType;

  final List<String> bloodTypes = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];

  @override
  void initState() {
    super.initState();

    patientIdCtrl =
        TextEditingController(text: PatientSession.patientId);
    ssnCtrl =
        TextEditingController(text: PatientSession.nationalId);

    nameCtrl = TextEditingController(text: PatientSession.name);
    addressCtrl =
        TextEditingController(text: PatientSession.address);
    phoneCtrl = TextEditingController(text: PatientSession.phone);
    emailCtrl = TextEditingController(text: PatientSession.email);
    ageCtrl = TextEditingController(text: PatientSession.age);
    birthDateCtrl =
        TextEditingController(text: PatientSession.birthDate);

    heightCtrl =
        TextEditingController(text: PatientSession.height);
    weightCtrl =
        TextEditingController(text: PatientSession.weight);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xffF7F8FA),
        appBar: AppBar(
          elevation: 0,
          title: Text(
            LocaleHelper.tr('edit'),
            style: const TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 30, 16, 100),
          children: [
            _field(LocaleHelper.tr('patient_id'), patientIdCtrl, enabled: false),
            _field(LocaleHelper.tr('ssn'), ssnCtrl, enabled: false),

            _field(LocaleHelper.tr('full_name'), nameCtrl),
            _dropdownGender(),
            _birthDateField(),
            _field(LocaleHelper.tr('email'), emailCtrl),
            _field(LocaleHelper.tr('phone'), phoneCtrl),
            _field(LocaleHelper.tr('address'), addressCtrl),

            _dropdownBloodType(),
            _field(LocaleHelper.tr('height_cm'), heightCtrl),
            _field(LocaleHelper.tr('weight_kg'), weightCtrl),

            _field(LocaleHelper.tr('age'), ageCtrl),

            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _save,
              child: Text(
                LocaleHelper.tr('save'),
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller,
      {bool enabled = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        enabled: enabled,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _dropdownGender() {
    final genderKeys = ['male', 'female'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: genderKey,
        items: genderKeys
            .map(
              (key) => DropdownMenuItem(
                value: key,
                child: Text(LocaleHelper.tr(key)),
              ),
            )
            .toList(),
        onChanged: (val) => setState(() => genderKey = val ?? genderKey),
        decoration: InputDecoration(
          labelText: LocaleHelper.tr('gender'),
          filled: true,
          fillColor: Colors.white,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _dropdownBloodType() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: bloodTypeKey.isNotEmpty ? bloodTypeKey : null,
        items: bloodTypes
            .map(
              (bt) => DropdownMenuItem(
                value: bt,
                child: Text(bt),
              ),
            )
            .toList(),
        onChanged: (val) => setState(() => bloodTypeKey = val ?? bloodTypeKey),
        decoration: InputDecoration(
          labelText: LocaleHelper.tr('blood_type'),
          filled: true,
          fillColor: Colors.white,
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _birthDateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: birthDateCtrl,
        readOnly: true,
        onTap: _pickBirthDate,
        decoration: InputDecoration(
          labelText: LocaleHelper.tr('date_of_birth'),
          border:
              OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.white,
          suffixIcon: const Icon(Icons.calendar_today),
        ),
      ),
    );
  }

  void _pickBirthDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      birthDateCtrl.text =
          "${picked.day} / ${picked.month} / ${picked.year}";
    }
  }

  void _save() {
    PatientSession.name = nameCtrl.text;
    PatientSession.address = addressCtrl.text;
    PatientSession.phone = phoneCtrl.text;
    PatientSession.email = emailCtrl.text;
    PatientSession.age = ageCtrl.text;
    PatientSession.genderKey = genderKey;
    PatientSession.birthDate = birthDateCtrl.text;
    PatientSession.bloodType = bloodTypeKey;
    PatientSession.height = heightCtrl.text;
    PatientSession.weight = weightCtrl.text;

    Navigator.pop(context);
  }
}












