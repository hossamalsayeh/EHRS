import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

class EditPatientProfilePage extends StatefulWidget {
  final String patientId;
  const EditPatientProfilePage({super.key, required this.patientId});

  @override
  State<EditPatientProfilePage> createState() => _EditPatientProfilePageState();
}

class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
  late Map<String, dynamic> patientData;

  String genderKey = '';
  String bloodTypeKey = '';

  final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];
  final List<String> genders = ['male', 'female'];

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController heightController;
  late TextEditingController weightController;
  late TextEditingController ageController;
  late TextEditingController birthDateController;

  @override
  void initState() {
    super.initState();
    patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};

    genderKey = patientData['gender'] ?? '';
    bloodTypeKey = patientData['bloodType'] ?? '';

    nameController = TextEditingController(text: patientData['name']);
    emailController = TextEditingController(text: patientData['email']);
    phoneController = TextEditingController(text: patientData['phone']);
    addressController = TextEditingController(text: patientData['address']);
    heightController = TextEditingController(text: patientData['height'] ?? '');
    weightController = TextEditingController(text: patientData['weight'] ?? '');
    ageController = TextEditingController(text: patientData['age'] ?? '');
    birthDateController = TextEditingController(
      text: patientData['birth_date'] ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    heightController.dispose();
    weightController.dispose();
    ageController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  void _save() {
    patientData['name'] = nameController.text;
    patientData['email'] = emailController.text;
    patientData['phone'] = phoneController.text;
    patientData['address'] = addressController.text;
    patientData['height'] = heightController.text;
    patientData['weight'] = weightController.text;
    patientData['age'] = ageController.text;
    patientData['gender'] = genderKey;
    patientData['bloodType'] = bloodTypeKey;
    patientData['birth_date'] = birthDateController.text;

    FakePatientsService.updatePatient(widget.patientId, patientData);

    Navigator.pop(context);
  }

  void _updateAgeFromBirthDate(DateTime picked) {
    final today = DateTime.now();
    int calculatedAge = today.year - picked.year;
    if (today.month < picked.month ||
        (today.month == picked.month && today.day < picked.day)) {
      calculatedAge--;
    }
    setState(() {
      ageController.text = calculatedAge.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.isRTL()
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        // backgroundColor: const Color(0xffF7F8FA),
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            LocaleHelper.tr('edit_profile'),
            style: TextStyle(fontSize: r.sp(20)),
          ),
          // backgroundColor: Colors.white,
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(r.w(16), r.h(30), r.w(16), r.h(100)),
          children: [
            _buildField(
              "patient_id",
              patientData['id'],
              LocaleHelper.tr('patient_id'),
              r,
              readOnly: true,
            ),
            _buildField(
              "ssn",
              patientData['ssn'] ?? '',
              LocaleHelper.tr('ssn'),
              r,
              readOnly: true,
            ),
            _buildFieldController(
              "name",
              nameController,
              LocaleHelper.tr('full_name'),
              r,
            ),
            _buildDropdown(
              "gender",
              LocaleHelper.tr('gender'),
              genders,
              genderKey,
              (val) {
                setState(() {
                  genderKey = val;
                  patientData['gender'] = val;
                });
              },
              r,
            ),
            _buildDateField(
              "birth_date",
              LocaleHelper.tr('date_of_birth'),
              birthDateController,
              r,
            ),
            _buildFieldController(
              "email",
              emailController,
              LocaleHelper.tr('email'),
              r,
            ),
            _buildFieldController(
              "phone",
              phoneController,
              LocaleHelper.tr('phone'),
              r,
            ),
            _buildFieldController(
              "address",
              addressController,
              LocaleHelper.tr('address'),
              r,
            ),
            _buildDropdown(
              "bloodType",
              LocaleHelper.tr('blood_type'),
              bloodTypes,
              bloodTypeKey,
              (val) {
                setState(() {
                  bloodTypeKey = val;
                  patientData['bloodType'] = val;
                });
              },
              r,
            ),
            _buildFieldController(
              "height",
              heightController,
              LocaleHelper.tr('height_cm'),
              r,
            ),
            _buildFieldController(
              "weight",
              weightController,
              LocaleHelper.tr('weight_kg'),
              r,
            ),
            _buildFieldController(
              "age",
              ageController,
              LocaleHelper.tr('age'),
              r,
              readOnly: true,
            ),
            SizedBox(height: r.h(24)),
            _PressableCard(
              onTap: _save,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: r.h(14)),
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Center(
                  child: Text(
                    LocaleHelper.tr('save'),
                    style: TextStyle(
                      fontSize: r.sp(18),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    String key,
    String value,
    String labelText,
    Responsive r, {
    bool readOnly = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(14)),
      child: TextField(
        readOnly: readOnly,
        controller: TextEditingController(text: value),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: labelText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: r.w(16),
            vertical: r.h(14),
          ),
        ),
        style: TextStyle(
          color: readOnly ? Colors.grey : Colors.black87,
          fontSize: r.sp(14),
        ),
      ),
    );
  }

  Widget _buildFieldController(
    String key,
    TextEditingController controller,
    String labelText,
    Responsive r, {
    bool readOnly = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(14)),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: labelText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: r.w(16),
            vertical: r.h(14),
          ),
        ),
        style: TextStyle(fontSize: r.sp(16)),
      ),
    );
  }

  Widget _buildDropdown(
    String key,
    String label,
    List<String> items,
    String selected,
    Function(String) onChanged,
    Responsive r,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(14)),
      child: DropdownButtonFormField<String>(
        value: selected.isNotEmpty ? selected : null,
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(
                  key == "gender" ? LocaleHelper.tr(e) : e,
                  style: TextStyle(fontSize: r.sp(14)),
                ),
              ),
            )
            .toList(),
        onChanged: (val) {
          if (val != null) onChanged(val);
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: r.w(16),
            vertical: r.h(14),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(
    String key,
    String label,
    TextEditingController controller,
    Responsive r,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(14)),
      child: TextField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: r.w(16),
            vertical: r.h(14),
          ),
          suffixIcon: Icon(Icons.calendar_today, size: r.w(20)),
        ),
        style: TextStyle(fontSize: r.sp(14)),
        onTap: () async {
          DateTime? picked = await showDatePicker(
            context: context,
            initialDate: controller.text.isNotEmpty
                ? DateTime.parse(controller.text)
                : DateTime(2000, 1, 1),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );
          if (picked != null) {
            setState(() {
              controller.text = picked.toIso8601String().split('T')[0];
              _updateAgeFromBirthDate(picked);
            });
          }
        },
      ),
    );
  }
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableCard({required this.child, required this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 60));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 60),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}
