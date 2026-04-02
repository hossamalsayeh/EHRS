
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class EditPatientProfilePage extends StatefulWidget {
  final String patientId;

  const EditPatientProfilePage({
    super.key,
    required this.patientId,
  });

  @override
  State<EditPatientProfilePage> createState() =>
      _EditPatientProfilePageState();
}

class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
  late PatientModel patientData;

  String genderKey = '';
  String bloodTypeKey = '';

  final List<String> bloodTypes = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-',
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

  String? emailError;

  @override
  void initState() {
    super.initState();

    final data =
        FakePatientsService.getPatientById(widget.patientId);

    if (data == null) {
      throw Exception("Patient not found");
    }

    patientData = data;

    genderKey = patientData.gender;
    bloodTypeKey = patientData.bloodType;

    nameController = TextEditingController(text: patientData.name);
    emailController = TextEditingController(text: patientData.email);
    phoneController = TextEditingController(text: patientData.phone);
    addressController = TextEditingController(text: patientData.address);
    heightController = TextEditingController(text: patientData.height);
    weightController = TextEditingController(text: patientData.weight);
    ageController = TextEditingController(text: patientData.age);
    birthDateController =
        TextEditingController(text: patientData.birthDate);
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

  bool isValidEmail(String email) {
    return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email);
  }

  void _save() {
    final email = emailController.text.trim();

    setState(() => emailError = null);

    if (!isValidEmail(email)) {
      setState(() {
        emailError = LocaleHelper.tr('invalidEmail');
      });
      return;
    }

    final updated = PatientModel(
      id: patientData.id,
      name: nameController.text,
      gender: genderKey,
      age: ageController.text,
      birthDate: birthDateController.text,
      bloodType: bloodTypeKey,
      email: emailController.text,
      password: patientData.password,
      phone: phoneController.text,
      address: addressController.text,
      height: heightController.text,
      weight: weightController.text,
      ssn: patientData.ssn,
      image: patientData.image,
    );

    FakePatientsService.updatePatient(
      patientData.id,
      updated.toMap(),
    );

    Navigator.pop(context);
  }

  void _updateAgeFromBirthDate(DateTime picked) {
    final today = DateTime.now();
    int age = today.year - picked.year;

    if (today.month < picked.month ||
        (today.month == picked.month &&
            today.day < picked.day)) {
      age--;
    }

    setState(() {
      ageController.text = age.toString();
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
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          title: Text(
            LocaleHelper.tr('edit_profile'),
            style: TextStyle(fontSize: r.sp(20)),
          ),
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
              r.w(16), r.h(30), r.w(16), r.h(100)),
          children: [
            _buildField(
              LocaleHelper.tr('patient_id'),
              patientData.id,
              readOnly: true,
            ),
            _buildField(
              LocaleHelper.tr('ssn'),
              patientData.ssn,
              readOnly: true,
            ),
            _buildFieldController(
              LocaleHelper.tr('full_name'),
              nameController,
            ),
            _buildDropdown(
              LocaleHelper.tr('gender'),
              genders,
              genderKey,
              (val) => setState(() => genderKey = val),
            ),
            _buildDateField(
              LocaleHelper.tr('date_of_birth'),
              birthDateController,
            ),
            _buildFieldController(
              LocaleHelper.tr('email'),
              emailController,
              errorText: emailError,
            ),
            _buildFieldController(
              LocaleHelper.tr('phone'),
              phoneController,
            ),
            _buildFieldController(
              LocaleHelper.tr('address'),
              addressController,
            ),
            _buildDropdown(
              LocaleHelper.tr('blood_type'),
              bloodTypes,
              bloodTypeKey,
              (val) => setState(() => bloodTypeKey = val),
            ),
            _buildFieldController(
              LocaleHelper.tr('height_cm'),
              heightController,
              numbersOnly: true,
            ),
            _buildFieldController(
              LocaleHelper.tr('weight_kg'),
              weightController,
              numbersOnly: true,
            ),
            _buildFieldController(
              LocaleHelper.tr('age'),
              ageController,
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

  Widget _buildField(String label, String value, {bool readOnly = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14),
      child: TextField(
        readOnly: readOnly,
        controller: TextEditingController(text: value),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildFieldController(
    String label,
    TextEditingController controller, {
    bool readOnly = false,
    bool numbersOnly = false,
    String? errorText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType:
            numbersOnly ? TextInputType.number : TextInputType.text,
        inputFormatters:
            numbersOnly ? [FilteringTextInputFormatter.digitsOnly] : null,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          errorText: errorText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String selected,
    Function(String) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: selected.isEmpty ? null : selected,
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(LocaleHelper.tr(e)),
                ))
            .toList(),
        onChanged: (val) {
          if (val != null) onChanged(val);
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildDateField(
    String label,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        readOnly: true,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          suffixIcon: const Icon(Icons.calendar_today),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onTap: () async {
          DateTime? picked = await showDatePicker(
            context: context,
            initialDate:
                DateTime.tryParse(controller.text) ?? DateTime(2000),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );

          if (picked != null) {
            setState(() {
              controller.text =
                  picked.toIso8601String().split('T')[0];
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

  const _PressableCard({
    required this.child,
    required this.onTap,
  });

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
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
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}









// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/models/patient_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   final String patientId;

//   const EditPatientProfilePage({
//     super.key,
//     required this.patientId,
//   });

//   @override
//   State<EditPatientProfilePage> createState() =>
//       _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
//   late PatientModel patientData;

//   String genderKey = '';
//   String bloodTypeKey = '';

//   final List<String> bloodTypes = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-',
//   ];

//   final List<String> genders = ['male', 'female'];

//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController addressController;
//   late TextEditingController heightController;
//   late TextEditingController weightController;
//   late TextEditingController ageController;
//   late TextEditingController birthDateController;

//   String? emailError;

//   @override
//   void initState() {
//     super.initState();

//     final data =
//         FakePatientsService.getPatientById(widget.patientId);

//     if (data == null) {
//       throw Exception("Patient not found");
//     }

//     patientData = data;

//     genderKey = patientData.gender;
//     bloodTypeKey = patientData.bloodType;

//     nameController = TextEditingController(text: patientData.name);
//     emailController = TextEditingController(text: patientData.email);
//     phoneController = TextEditingController(text: patientData.phone);
//     addressController = TextEditingController(text: patientData.address);
//     heightController = TextEditingController(text: patientData.height);
//     weightController = TextEditingController(text: patientData.weight);
//     ageController = TextEditingController(text: patientData.age);
//     birthDateController =
//         TextEditingController(text: patientData.birthDate);
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     addressController.dispose();
//     heightController.dispose();
//     weightController.dispose();
//     ageController.dispose();
//     birthDateController.dispose();
//     super.dispose();
//   }

//   bool isValidEmail(String email) {
//     return RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$')
//         .hasMatch(email);
//   }

//   void _save() {
//     final email = emailController.text.trim();

//     setState(() => emailError = null);

//     if (!isValidEmail(email)) {
//       setState(() {
//         emailError = LocaleHelper.tr('invalidEmail');
//       });
//       return;
//     }

//     final updatedPatient = PatientModel(
//       id: patientData.id,
//       name: nameController.text,
//       gender: genderKey,
//       age: ageController.text,
//       birthDate: birthDateController.text,
//       bloodType: bloodTypeKey,
//       email: emailController.text,
//       password: patientData.password,
//       phone: phoneController.text,
//       address: addressController.text,
//       height: heightController.text,
//       weight: weightController.text,
//       ssn: patientData.ssn,
//       image: patientData.image,
//     );

//     FakePatientsService.updatePatient(
//       patientData.id,
//       updatedPatient.toMap(),
//     );

//     Navigator.pop(context);
//   }

//   void _updateAgeFromBirthDate(DateTime picked) {
//     final today = DateTime.now();
//     int age = today.year - picked.year;

//     if (today.month < picked.month ||
//         (today.month == picked.month &&
//             today.day < picked.day)) {
//       age--;
//     }

//     setState(() {
//       ageController.text = age.toString();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(LocaleHelper.tr('edit_profile')),
//         ),
//         body: ListView(
//           padding: EdgeInsets.fromLTRB(
//               r.w(16), r.h(30), r.w(16), r.h(100)),
//           children: [
//             _buildField(
//               "patient_id",
//               patientData.id,
//               LocaleHelper.tr('patient_id'),
//               r,
//               readOnly: true,
//             ),
//             _buildField(
//               "ssn",
//               patientData.ssn,
//               LocaleHelper.tr('ssn'),
//               r,
//               readOnly: true,
//             ),
//             _buildFieldController(
//               "name",
//               nameController,
//               LocaleHelper.tr('full_name'),
//               r,
//             ),
//             _buildDropdown(
//               "gender",
//               LocaleHelper.tr('gender'),
//               genders,
//               genderKey,
//               (val) => setState(() {
//                 genderKey = val;
//               }),
//               r,
//             ),
//             _buildDateField(
//               "birth_date",
//               LocaleHelper.tr('date_of_birth'),
//               birthDateController,
//               r,
//             ),
//             _buildFieldController(
//               "email",
//               emailController,
//               LocaleHelper.tr('email'),
//               r,
//               errorText: emailError,
//             ),
//             _buildFieldController(
//               "phone",
//               phoneController,
//               LocaleHelper.tr('phone'),
//               r,
//             ),
//             _buildFieldController(
//               "address",
//               addressController,
//               LocaleHelper.tr('address'),
//               r,
//             ),
//             _buildDropdown(
//               "bloodType",
//               LocaleHelper.tr('blood_type'),
//               bloodTypes,
//               bloodTypeKey,
//               (val) => setState(() {
//                 bloodTypeKey = val;
//               }),
//               r,
//             ),
//             _buildFieldController(
//               "height",
//               heightController,
//               LocaleHelper.tr('height_cm'),
//               r,
//               numbersOnly: true,
//             ),
//             _buildFieldController(
//               "weight",
//               weightController,
//               LocaleHelper.tr('weight_kg'),
//               r,
//               numbersOnly: true,
//             ),
//             _buildFieldController(
//               "age",
//               ageController,
//               LocaleHelper.tr('age'),
//               r,
//               readOnly: true,
//             ),
//             SizedBox(height: r.h(24)),
//             ElevatedButton(
//               onPressed: _save,
//               child: Text(LocaleHelper.tr('save')),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildField(
//     String key,
//     String value,
//     String label,
//     Responsive r, {
//     bool readOnly = false,
//   }) {
//     return TextField(
//       controller: TextEditingController(text: value),
//       readOnly: readOnly,
//       decoration: InputDecoration(labelText: label),
//     );
//   }

//   Widget _buildFieldController(
//     String key,
//     TextEditingController controller,
//     String label,
//     Responsive r, {
//     bool readOnly = false,
//     bool numbersOnly = false,
//     String? errorText,
//   }) {
//     return TextField(
//       controller: controller,
//       readOnly: readOnly,
//       keyboardType: numbersOnly
//           ? TextInputType.number
//           : TextInputType.text,
//       inputFormatters: numbersOnly
//           ? [FilteringTextInputFormatter.digitsOnly]
//           : null,
//       decoration: InputDecoration(
//         labelText: label,
//         errorText: errorText,
//       ),
//     );
//   }

//   Widget _buildDropdown(
//     String key,
//     String label,
//     List<String> items,
//     String selected,
//     Function(String) onChanged,
//     Responsive r,
//   ) {
//     return DropdownButtonFormField<String>(
//       value: selected.isEmpty ? null : selected,
//       items: items
//           .map((e) => DropdownMenuItem(
//                 value: e,
//                 child: Text(e),
//               ))
//           .toList(),
//       onChanged: (val) {
//         if (val != null) onChanged(val);
//       },
//       decoration: InputDecoration(labelText: label),
//     );
//   }

//   Widget _buildDateField(
//     String key,
//     String label,
//     TextEditingController controller,
//     Responsive r,
//   ) {
//     return TextField(
//       controller: controller,
//       readOnly: true,
//       decoration: InputDecoration(
//         labelText: label,
//         suffixIcon: const Icon(Icons.calendar_today),
//       ),
//       onTap: () async {
//         DateTime? picked = await showDatePicker(
//           context: context,
//           initialDate: DateTime.tryParse(controller.text) ??
//               DateTime(2000),
//           firstDate: DateTime(1900),
//           lastDate: DateTime.now(),
//         );

//         if (picked != null) {
//           setState(() {
//             controller.text =
//                 picked.toIso8601String().split('T')[0];
//             _updateAgeFromBirthDate(picked);
//           });
//         }
//       },
//     );
//   }
// }











// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:flutter/services.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   final String patientId;
//   const EditPatientProfilePage({super.key, required this.patientId});

//   @override
//   State<EditPatientProfilePage> createState() => _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
//   late Map<String, dynamic> patientData;

//   String genderKey = '';
//   String bloodTypeKey = '';

//   final List<String> bloodTypes = [
//     'A+',
//     'A-',
//     'B+',
//     'B-',
//     'AB+',
//     'AB-',
//     'O+',
//     'O-',
//   ];
//   final List<String> genders = ['male', 'female'];

//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController addressController;
//   late TextEditingController heightController;
//   late TextEditingController weightController;
//   late TextEditingController ageController;
//   late TextEditingController birthDateController;

//   String? emailError;

//   @override
//   void initState() {
//     super.initState();
//     patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};

//     genderKey = patientData['gender'] ?? '';
//     bloodTypeKey = patientData['bloodType'] ?? '';

//     nameController = TextEditingController(text: patientData['name']);
//     emailController = TextEditingController(text: patientData['email']);
//     phoneController = TextEditingController(text: patientData['phone']);
//     addressController = TextEditingController(text: patientData['address']);
//     heightController = TextEditingController(text: patientData['height'] ?? '');
//     weightController = TextEditingController(text: patientData['weight'] ?? '');
//     ageController = TextEditingController(text: patientData['age'] ?? '');
//     birthDateController = TextEditingController(
//       text: patientData['birth_date'] ?? '',
//     );
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     addressController.dispose();
//     heightController.dispose();
//     weightController.dispose();
//     ageController.dispose();
//     birthDateController.dispose();
//     super.dispose();
//   }

//   bool isValidEmail(String email) {
//     final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
//     return regex.hasMatch(email);
//   }

//   void _save() {
//     final email = emailController.text.trim();

//     setState(() {
//       emailError = null;
//     });

//     if (!isValidEmail(email)) {
//       setState(() {
//         emailError = LocaleHelper.tr('invalidEmail');
//       });
//       return;
//     }

//     patientData['name'] = nameController.text;
//     patientData['email'] = email;
//     patientData['phone'] = phoneController.text;
//     patientData['address'] = addressController.text;
//     patientData['height'] = heightController.text;
//     patientData['weight'] = weightController.text;
//     patientData['age'] = ageController.text;
//     patientData['gender'] = genderKey;
//     patientData['bloodType'] = bloodTypeKey;
//     patientData['birth_date'] = birthDateController.text;

//     FakePatientsService.updatePatient(widget.patientId, patientData);

//     Navigator.pop(context);
//   }

//   void _updateAgeFromBirthDate(DateTime picked) {
//     final today = DateTime.now();
//     int calculatedAge = today.year - picked.year;
//     if (today.month < picked.month ||
//         (today.month == picked.month && today.day < picked.day)) {
//       calculatedAge--;
//     }
//     setState(() {
//       ageController.text = calculatedAge.toString();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         appBar: AppBar(
//           elevation: 0,
//           centerTitle: true,
//           title: Text(
//             LocaleHelper.tr('edit_profile'),
//             style: TextStyle(fontSize: r.sp(20)),
//           ),
//         ),
//         body: ListView(
//           padding: EdgeInsets.fromLTRB(r.w(16), r.h(30), r.w(16), r.h(100)),
//           children: [
//             _buildField(
//               "patient_id",
//               patientData['id'],
//               LocaleHelper.tr('patient_id'),
//               r,
//               readOnly: true,
//             ),
//             _buildField(
//               "ssn",
//               patientData['ssn'] ?? '',
//               LocaleHelper.tr('ssn'),
//               r,
//               readOnly: true,
//             ),
//             _buildFieldController(
//               "name",
//               nameController,
//               LocaleHelper.tr('full_name'),
//               r,
//             ),
//             _buildDropdown(
//               "gender",
//               LocaleHelper.tr('gender'),
//               genders,
//               genderKey,
//               (val) {
//                 setState(() {
//                   genderKey = val;
//                   patientData['gender'] = val;
//                 });
//               },
//               r,
//             ),
//             _buildDateField(
//               "birth_date",
//               LocaleHelper.tr('date_of_birth'),
//               birthDateController,
//               r,
//             ),
//             _buildFieldController(
//               "email",
//               emailController,
//               LocaleHelper.tr('email'),
//               r,
//               errorText: emailError,
//             ),
//             _buildFieldController(
//               "phone",
//               phoneController,
//               LocaleHelper.tr('phone'),
//               r,
//             ),
//             _buildFieldController(
//               "address",
//               addressController,
//               LocaleHelper.tr('address'),
//               r,
//             ),
//             _buildDropdown(
//               "bloodType",
//               LocaleHelper.tr('blood_type'),
//               bloodTypes,
//               bloodTypeKey,
//               (val) {
//                 setState(() {
//                   bloodTypeKey = val;
//                   patientData['bloodType'] = val;
//                 });
//               },
//               r,
//             ),
//             _buildFieldController(
//               "height",
//               heightController,
//               LocaleHelper.tr('height_cm'),
//               r,
//               numbersOnly: true,
//             ),
//             _buildFieldController(
//               "weight",
//               weightController,
//               LocaleHelper.tr('weight_kg'),
//               r,
//               numbersOnly: true,
//             ),
//             _buildFieldController(
//               "age",
//               ageController,
//               LocaleHelper.tr('age'),
//               r,
//               readOnly: true,
//             ),
//             SizedBox(height: r.h(24)),
//             _PressableCard(
//               onTap: _save,
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   borderRadius: BorderRadius.circular(r.w(12)),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('save'),
//                     style: TextStyle(
//                       fontSize: r.sp(18),
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildField(
//     String key,
//     String value,
//     String labelText,
//     Responsive r, {
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         readOnly: readOnly,
//         controller: TextEditingController(text: value),
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: labelText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//         style: TextStyle(
//           color: readOnly ? Colors.grey : Colors.black87,
//           fontSize: r.sp(14),
//         ),
//       ),
//     );
//   }

//   Widget _buildFieldController(
//     String key,
//     TextEditingController controller,
//     String labelText,
//     Responsive r, {
//     bool readOnly = false,
//     bool numbersOnly = false,
//     String? errorText,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         controller: controller,
//         readOnly: readOnly,
//         keyboardType:
//             numbersOnly ? TextInputType.number : TextInputType.text,
//         inputFormatters: numbersOnly
//             ? [FilteringTextInputFormatter.digitsOnly]
//             : null,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: labelText,
//           errorText: errorText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//         style: TextStyle(fontSize: r.sp(16)),
//       ),
//     );
//   }

//   Widget _buildDropdown(
//     String key,
//     String label,
//     List<String> items,
//     String selected,
//     Function(String) onChanged,
//     Responsive r,
//   ) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: DropdownButtonFormField<String>(
//         value: selected.isNotEmpty ? selected : null,
//         items: items
//             .map(
//               (e) => DropdownMenuItem(
//                 value: e,
//                 child: Text(
//                   key == "gender" ? LocaleHelper.tr(e) : e,
//                   style: TextStyle(fontSize: r.sp(14)),
//                 ),
//               ),
//             )
//             .toList(),
//         onChanged: (val) {
//           if (val != null) onChanged(val);
//         },
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDateField(
//     String key,
//     String label,
//     TextEditingController controller,
//     Responsive r,
//   ) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         controller: controller,
//         readOnly: true,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//           suffixIcon: Icon(Icons.calendar_today, size: r.w(20)),
//         ),
//         style: TextStyle(fontSize: r.sp(14)),
//         onTap: () async {
//           DateTime? picked = await showDatePicker(
//             context: context,
//             initialDate: controller.text.isNotEmpty
//                 ? DateTime.parse(controller.text)
//                 : DateTime(2000, 1, 1),
//             firstDate: DateTime(1900),
//             lastDate: DateTime.now(),
//           );
//           if (picked != null) {
//             setState(() {
//               controller.text = picked.toIso8601String().split('T')[0];
//               _updateAgeFromBirthDate(picked);
//             });
//           }
//         },
//       ),
//     );
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 60));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 60),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }



























// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   final String patientId;
//   const EditPatientProfilePage({super.key, required this.patientId});

//   @override
//   State<EditPatientProfilePage> createState() => _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
//   late Map<String, dynamic> patientData;

//   String genderKey = '';
//   String bloodTypeKey = '';

//   final List<String> bloodTypes = [
//     'A+',
//     'A-',
//     'B+',
//     'B-',
//     'AB+',
//     'AB-',
//     'O+',
//     'O-',
//   ];
//   final List<String> genders = ['male', 'female'];

//   late TextEditingController nameController;
//   late TextEditingController emailController;
//   late TextEditingController phoneController;
//   late TextEditingController addressController;
//   late TextEditingController heightController;
//   late TextEditingController weightController;
//   late TextEditingController ageController;
//   late TextEditingController birthDateController;

//   @override
//   void initState() {
//     super.initState();
//     patientData = FakePatientsService.getPatientById(widget.patientId) ?? {};

//     genderKey = patientData['gender'] ?? '';
//     bloodTypeKey = patientData['bloodType'] ?? '';

//     nameController = TextEditingController(text: patientData['name']);
//     emailController = TextEditingController(text: patientData['email']);
//     phoneController = TextEditingController(text: patientData['phone']);
//     addressController = TextEditingController(text: patientData['address']);
//     heightController = TextEditingController(text: patientData['height'] ?? '');
//     weightController = TextEditingController(text: patientData['weight'] ?? '');
//     ageController = TextEditingController(text: patientData['age'] ?? '');
//     birthDateController = TextEditingController(
//       text: patientData['birth_date'] ?? '',
//     );
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     addressController.dispose();
//     heightController.dispose();
//     weightController.dispose();
//     ageController.dispose();
//     birthDateController.dispose();
//     super.dispose();
//   }

//   void _save() {
//     patientData['name'] = nameController.text;
//     patientData['email'] = emailController.text;
//     patientData['phone'] = phoneController.text;
//     patientData['address'] = addressController.text;
//     patientData['height'] = heightController.text;
//     patientData['weight'] = weightController.text;
//     patientData['age'] = ageController.text;
//     patientData['gender'] = genderKey;
//     patientData['bloodType'] = bloodTypeKey;
//     patientData['birth_date'] = birthDateController.text;

//     FakePatientsService.updatePatient(widget.patientId, patientData);

//     Navigator.pop(context);
//   }

//   void _updateAgeFromBirthDate(DateTime picked) {
//     final today = DateTime.now();
//     int calculatedAge = today.year - picked.year;
//     if (today.month < picked.month ||
//         (today.month == picked.month && today.day < picked.day)) {
//       calculatedAge--;
//     }
//     setState(() {
//       ageController.text = calculatedAge.toString();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.isRTL()
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: Scaffold(
//         // backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           centerTitle: true,
//           title: Text(
//             LocaleHelper.tr('edit_profile'),
//             style: TextStyle(fontSize: r.sp(20)),
//           ),
//           // backgroundColor: Colors.white,
//         ),
//         body: ListView(
//           padding: EdgeInsets.fromLTRB(r.w(16), r.h(30), r.w(16), r.h(100)),
//           children: [
//             _buildField(
//               "patient_id",
//               patientData['id'],
//               LocaleHelper.tr('patient_id'),
//               r,
//               readOnly: true,
//             ),
//             _buildField(
//               "ssn",
//               patientData['ssn'] ?? '',
//               LocaleHelper.tr('ssn'),
//               r,
//               readOnly: true,
//             ),
//             _buildFieldController(
//               "name",
//               nameController,
//               LocaleHelper.tr('full_name'),
//               r,
//             ),
//             _buildDropdown(
//               "gender",
//               LocaleHelper.tr('gender'),
//               genders,
//               genderKey,
//               (val) {
//                 setState(() {
//                   genderKey = val;
//                   patientData['gender'] = val;
//                 });
//               },
//               r,
//             ),
//             _buildDateField(
//               "birth_date",
//               LocaleHelper.tr('date_of_birth'),
//               birthDateController,
//               r,
//             ),
//             _buildFieldController(
//               "email",
//               emailController,
//               LocaleHelper.tr('email'),
//               r,
//             ),
//             _buildFieldController(
//               "phone",
//               phoneController,
//               LocaleHelper.tr('phone'),
//               r,
//             ),
//             _buildFieldController(
//               "address",
//               addressController,
//               LocaleHelper.tr('address'),
//               r,
//             ),
//             _buildDropdown(
//               "bloodType",
//               LocaleHelper.tr('blood_type'),
//               bloodTypes,
//               bloodTypeKey,
//               (val) {
//                 setState(() {
//                   bloodTypeKey = val;
//                   patientData['bloodType'] = val;
//                 });
//               },
//               r,
//             ),
//             _buildFieldController(
//               "height",
//               heightController,
//               LocaleHelper.tr('height_cm'),
//               r,
//             ),
//             _buildFieldController(
//               "weight",
//               weightController,
//               LocaleHelper.tr('weight_kg'),
//               r,
//             ),
//             _buildFieldController(
//               "age",
//               ageController,
//               LocaleHelper.tr('age'),
//               r,
//               readOnly: true,
//             ),
//             SizedBox(height: r.h(24)),
//             _PressableCard(
//               onTap: _save,
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: r.h(14)),
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   borderRadius: BorderRadius.circular(r.w(12)),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('save'),
//                     style: TextStyle(
//                       fontSize: r.sp(18),
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildField(
//     String key,
//     String value,
//     String labelText,
//     Responsive r, {
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         readOnly: readOnly,
//         controller: TextEditingController(text: value),
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: labelText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//         style: TextStyle(
//           color: readOnly ? Colors.grey : Colors.black87,
//           fontSize: r.sp(14),
//         ),
//       ),
//     );
//   }

//   Widget _buildFieldController(
//     String key,
//     TextEditingController controller,
//     String labelText,
//     Responsive r, {
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         controller: controller,
//         readOnly: readOnly,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: labelText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//         style: TextStyle(fontSize: r.sp(16)),
//       ),
//     );
//   }

//   Widget _buildDropdown(
//     String key,
//     String label,
//     List<String> items,
//     String selected,
//     Function(String) onChanged,
//     Responsive r,
//   ) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: DropdownButtonFormField<String>(
//         value: selected.isNotEmpty ? selected : null,
//         items: items
//             .map(
//               (e) => DropdownMenuItem(
//                 value: e,
//                 child: Text(
//                   key == "gender" ? LocaleHelper.tr(e) : e,
//                   style: TextStyle(fontSize: r.sp(14)),
//                 ),
//               ),
//             )
//             .toList(),
//         onChanged: (val) {
//           if (val != null) onChanged(val);
//         },
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDateField(
//     String key,
//     String label,
//     TextEditingController controller,
//     Responsive r,
//   ) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: r.h(14)),
//       child: TextField(
//         controller: controller,
//         readOnly: true,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: r.w(16),
//             vertical: r.h(14),
//           ),
//           suffixIcon: Icon(Icons.calendar_today, size: r.w(20)),
//         ),
//         style: TextStyle(fontSize: r.sp(14)),
//         onTap: () async {
//           DateTime? picked = await showDatePicker(
//             context: context,
//             initialDate: controller.text.isNotEmpty
//                 ? DateTime.parse(controller.text)
//                 : DateTime(2000, 1, 1),
//             firstDate: DateTime(1900),
//             lastDate: DateTime.now(),
//           );
//           if (picked != null) {
//             setState(() {
//               controller.text = picked.toIso8601String().split('T')[0];
//               _updateAgeFromBirthDate(picked);
//             });
//           }
//         },
//       ),
//     );
//   }
// }

// class _PressableCard extends StatefulWidget {
//   final Widget child;
//   final VoidCallback onTap;

//   const _PressableCard({required this.child, required this.onTap});

//   @override
//   State<_PressableCard> createState() => _PressableCardState();
// }

// class _PressableCardState extends State<_PressableCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 60));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 60),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.97))
//             : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }
