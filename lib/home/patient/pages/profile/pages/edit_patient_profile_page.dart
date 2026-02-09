
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class EditPatientProfilePage extends StatefulWidget {
  const EditPatientProfilePage({super.key});

  @override
  State<EditPatientProfilePage> createState() => _EditPatientProfilePageState();
}

class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
  String genderKey = PatientSession.genderNotifier.value;
  String bloodTypeKey = PatientSession.bloodTypeNotifier.value;

  final List<String> bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
  final List<String> genders = ['male', 'female'];

  // TextEditingControllers ثابتة لكل حقل
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController heightController;
  late TextEditingController weightController;
  late TextEditingController ageController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: PatientSession.nameNotifier.value);
    emailController = TextEditingController(text: PatientSession.emailNotifier.value);
    phoneController = TextEditingController(text: PatientSession.phoneNotifier.value);
    addressController = TextEditingController(text: PatientSession.addressNotifier.value);
    heightController = TextEditingController(text: PatientSession.heightNotifier.value);
    weightController = TextEditingController(text: PatientSession.weightNotifier.value);
    ageController = TextEditingController(text: PatientSession.ageNotifier.value);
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xffF7F8FA),
        appBar: AppBar(
          elevation: 0,
          title: Text(
            LocaleHelper.tr('edit_profile'),
            style: const TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 30, 16, 100),
          children: [
            _buildField("patient_id", PatientSession.patientIdNotifier, "Patient ID", readOnly: true),
            _buildField("ssn", PatientSession.nationalIdNotifier, "SSN", readOnly: true),
            _buildFieldController("name", nameController, "Full Name"),
            _buildDropdown("gender", "Gender", genders, genderKey, (val) => setState(() => genderKey = val)),
            _buildField("birth_date", PatientSession.birthDateNotifier, "Date of Birth", readOnly: true, onTap: _pickBirthDate),
            _buildFieldController("email", emailController, "Email"),
            _buildFieldController("phone", phoneController, "Phone"),
            _buildFieldController("address", addressController, "Address"),
            _buildDropdown("blood_type", "Blood Type", bloodTypes, bloodTypeKey, (val) => setState(() => bloodTypeKey = val)),
            _buildFieldController("height", heightController, "Height (cm)"),
            _buildFieldController("weight", weightController, "Weight (kg)"),
            _buildFieldController("age", ageController, "Age"),
            const SizedBox(height: 24),
            _PressableCard(
              onTap: _save,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    LocaleHelper.tr('save'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// للـ TextFields العادية المرتبطة بالـ ValueNotifier
  Widget _buildField(String key, ValueNotifier<String> notifier, String labelText, {bool readOnly = false, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        readOnly: readOnly || onTap != null,
        controller: TextEditingController(text: notifier.value),
        onTap: onTap,
        onChanged: (val) => notifier.value = val,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: labelText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        style: TextStyle(color: readOnly ? Colors.grey : Colors.black87),
      ),
    );
  }

  /// للـ TextFields اللي عندهم Controller ثابت
  Widget _buildFieldController(String key, TextEditingController controller, String labelText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        onChanged: (val) {
          switch (key) {
            case "name":
              PatientSession.nameNotifier.value = val;
              break;
            case "email":
              PatientSession.emailNotifier.value = val;
              break;
            case "phone":
              PatientSession.phoneNotifier.value = val;
              break;
            case "address":
              PatientSession.addressNotifier.value = val;
              break;
            case "height":
              PatientSession.heightNotifier.value = val;
              break;
            case "weight":
              PatientSession.weightNotifier.value = val;
              break;
            case "age":
              PatientSession.ageNotifier.value = val;
              break;
          }
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: labelText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }

  Widget _buildDropdown(String key, String label, List<String> items, String selected, Function(String) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: selected.isNotEmpty ? selected : null,
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(key == "gender" ? LocaleHelper.tr(e) : e),
                ))
            .toList(),
        onChanged: (val) {
          if (val != null) onChanged(val);
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
      PatientSession.birthDateNotifier.value = "${picked.day} / ${picked.month} / ${picked.year}";
    }
  }

  void _save() {
    PatientSession.genderNotifier.value = genderKey;
    PatientSession.bloodTypeNotifier.value = bloodTypeKey;
    // باقي القيم اللي متربطة بالـ controllers تم تحديثها مباشرة في onChanged
    Navigator.pop(context);
  }
}

/// Pressable Card Animation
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
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}

















// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   const EditPatientProfilePage({super.key});

//   @override
//   State<EditPatientProfilePage> createState() =>
//       _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
//   String genderKey = PatientSession.genderNotifier.value;
//   String bloodTypeKey = PatientSession.bloodTypeNotifier.value;

//   final List<String> bloodTypes = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           title: Text(
//             LocaleHelper.tr('edit_profile'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//         ),
//         body: ListView(
//           padding: const EdgeInsets.fromLTRB(16, 30, 16, 100),
//           children: [
//             _buildField("patient_id", PatientSession.patientIdNotifier,
//                 LocaleHelper.tr('patient_id'),
//                 readOnly: true),
//             _buildField("ssn", PatientSession.nationalIdNotifier,
//                 LocaleHelper.tr('ssn'),
//                 readOnly: true),
//             _buildField("name", PatientSession.nameNotifier,
//                 LocaleHelper.tr('full_name')),
//             _buildDropdown(
//                 "gender",
//                 LocaleHelper.tr('gender'),
//                 ['male', 'female'],
//                 genderKey, (val) => setState(() => genderKey = val)),
//             _buildField("birth_date", PatientSession.birthDateNotifier,
//                 LocaleHelper.tr('date_of_birth'), readOnly: true,
//                 onTap: _pickBirthDate),
//             _buildField("email", PatientSession.emailNotifier,
//                 LocaleHelper.tr('email')),
//             _buildField("phone", PatientSession.phoneNotifier,
//                 LocaleHelper.tr('phone')),
//             _buildField("address", PatientSession.addressNotifier,
//                 LocaleHelper.tr('address')),
//             _buildDropdown(
//                 "blood_type",
//                 LocaleHelper.tr('blood_type'),
//                 bloodTypes,
//                 bloodTypeKey, (val) => setState(() => bloodTypeKey = val)),
//             _buildField("height", PatientSession.heightNotifier,
//                 LocaleHelper.tr('height_cm')),
//             _buildField("weight", PatientSession.weightNotifier,
//                 LocaleHelper.tr('weight_kg')),
//             _buildField("age", PatientSession.ageNotifier,
//                 LocaleHelper.tr('age')),
//             const SizedBox(height: 24),
//             _PressableCard(
//               onTap: _save,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('save'),
//                     style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildField(String key, ValueNotifier<String> notifier,
//       String labelText,
//       {bool readOnly = false, VoidCallback? onTap}) {
//     return ValueListenableBuilder<String>(
//       valueListenable: notifier,
//       builder: (context, value, _) {
//         return Padding(
//           padding: const EdgeInsets.only(bottom: 14),
//           child: TextField(
//             controller: TextEditingController(text: value),
//             readOnly: readOnly || onTap != null,
//             onTap: onTap,
//             onChanged: (val) => notifier.value = val,
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Colors.white,
//               labelText: labelText,
//               border:
//                   OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             ),
//             style: TextStyle(
//                 color: readOnly ? Colors.grey : Colors.black87),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildDropdown(String key, String label, List<String> items,
//       String selected, Function(String) onChanged) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: DropdownButtonFormField<String>(
//         value: selected.isNotEmpty ? selected : null,
//         items: items
//             .map((e) => DropdownMenuItem(
//                   value: e,
//                   child: Text(key == "gender" ? LocaleHelper.tr(e) : e),
//                 ))
//             .toList(),
//         onChanged: (val) {
//           if (val != null) onChanged(val);
//         },
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }

//   void _pickBirthDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2000),
//       firstDate: DateTime(1900),
//       lastDate: DateTime.now(),
//     );
//     if (picked != null) {
//       PatientSession.birthDateNotifier.value =
//           "${picked.day} / ${picked.month} / ${picked.year}";
//     }
//   }

//   void _save() {
//     PatientSession.genderNotifier.value = genderKey;
//     PatientSession.bloodTypeNotifier.value = bloodTypeKey;
//     Navigator.pop(context);
//   }
// }

// /// Pressable Card Animation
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
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }




















// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   const EditPatientProfilePage({super.key});

//   @override
//   State<EditPatientProfilePage> createState() =>
//       _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
//   late TextEditingController patientIdCtrl;
//   late TextEditingController ssnCtrl;
//   late TextEditingController nameCtrl;
//   late TextEditingController addressCtrl;
//   late TextEditingController phoneCtrl;
//   late TextEditingController emailCtrl;
//   late TextEditingController ageCtrl;
//   late TextEditingController birthDateCtrl;
//   late TextEditingController heightCtrl;
//   late TextEditingController weightCtrl;

//   String genderKey = PatientSession.genderKey;
//   String bloodTypeKey = PatientSession.bloodType;

//   final List<String> bloodTypes = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     patientIdCtrl =
//         TextEditingController(text: PatientSession.patientId);
//     ssnCtrl =
//         TextEditingController(text: PatientSession.nationalId);

//     nameCtrl = TextEditingController(text: PatientSession.name);
//     addressCtrl =
//         TextEditingController(text: PatientSession.address);
//     phoneCtrl = TextEditingController(text: PatientSession.phone);
//     emailCtrl = TextEditingController(text: PatientSession.email);
//     ageCtrl = TextEditingController(text: PatientSession.age);
//     birthDateCtrl =
//         TextEditingController(text: PatientSession.birthDate);

//     heightCtrl =
//         TextEditingController(text: PatientSession.height);
//     weightCtrl =
//         TextEditingController(text: PatientSession.weight);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           title: Text(
//             LocaleHelper.tr('edit'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//         ),
//         body: ListView(
//           padding: const EdgeInsets.fromLTRB(16, 30, 16, 100),
//           children: [
//             _field(LocaleHelper.tr('patient_id'), patientIdCtrl, enabled: false),
//             _field(LocaleHelper.tr('ssn'), ssnCtrl, enabled: false),
//             _field(LocaleHelper.tr('full_name'), nameCtrl),
//             _PressableDropdown(child: _dropdownGender()),
//             _PressableDropdown(child: _birthDateField()),
//             _field(LocaleHelper.tr('email'), emailCtrl),
//             _field(LocaleHelper.tr('phone'), phoneCtrl),
//             _field(LocaleHelper.tr('address'), addressCtrl),
//             _PressableDropdown(child: _dropdownBloodType()),
//             _field(LocaleHelper.tr('height_cm'), heightCtrl),
//             _field(LocaleHelper.tr('weight_kg'), weightCtrl),
//             _field(LocaleHelper.tr('age'), ageCtrl),
//             const SizedBox(height: 24),
//             _PressableCard(
//               onTap: _save,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlue,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('save'),
//                     style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _field(String label, TextEditingController controller,
//       {bool enabled = true}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: TextField(
//         controller: controller,
//         enabled: enabled,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//       ),
//     );
//   }

//   Widget _dropdownGender() {
//     final genderKeys = ['male', 'female'];

//     return DropdownButtonFormField<String>(
//       value: genderKey,
//       items: genderKeys
//           .map(
//             (key) => DropdownMenuItem(
//               value: key,
//               child: Text(LocaleHelper.tr(key)),
//             ),
//           )
//           .toList(),
//       onChanged: (val) => setState(() => genderKey = val ?? genderKey),
//       decoration: InputDecoration(
//         labelText: LocaleHelper.tr('gender'),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }

//   Widget _dropdownBloodType() {
//     return DropdownButtonFormField<String>(
//       value: bloodTypeKey.isNotEmpty ? bloodTypeKey : null,
//       items: bloodTypes
//           .map(
//             (bt) => DropdownMenuItem(
//               value: bt,
//               child: Text(bt),
//             ),
//           )
//           .toList(),
//       onChanged: (val) => setState(() => bloodTypeKey = val ?? bloodTypeKey),
//       decoration: InputDecoration(
//         labelText: LocaleHelper.tr('blood_type'),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }

//   Widget _birthDateField() {
//     return TextField(
//       controller: birthDateCtrl,
//       readOnly: true,
//       onTap: _pickBirthDate,
//       decoration: InputDecoration(
//         labelText: LocaleHelper.tr('date_of_birth'),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         filled: true,
//         fillColor: Colors.white,
//         suffixIcon: const Icon(Icons.calendar_today),
//       ),
//     );
//   }

//   void _pickBirthDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2000),
//       firstDate: DateTime(1900),
//       lastDate: DateTime.now(),
//     );

//     if (picked != null) {
//       birthDateCtrl.text =
//           "${picked.day} / ${picked.month} / ${picked.year}";
//     }
//   }

//   void _save() {
//     PatientSession.name = nameCtrl.text;
//     PatientSession.address = addressCtrl.text;
//     PatientSession.phone = phoneCtrl.text;
//     PatientSession.email = emailCtrl.text;
//     PatientSession.age = ageCtrl.text;
//     PatientSession.genderKey = genderKey;
//     PatientSession.birthDate = birthDateCtrl.text;
//     PatientSession.bloodType = bloodTypeKey;
//     PatientSession.height = heightCtrl.text;
//     PatientSession.weight = weightCtrl.text;

//     Navigator.pop(context);
//   }
// }

// /// Pressable Card Animation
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
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform:
//             _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         child: widget.child,
//       ),
//     );
//   }
// }

// /// Pressable Dropdown / Field Animation
// class _PressableDropdown extends StatefulWidget {
//   final Widget child;

//   const _PressableDropdown({required this.child});

//   @override
//   State<_PressableDropdown> createState() => _PressableDropdownState();
// }

// class _PressableDropdownState extends State<_PressableDropdown> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) async {
//         await Future.delayed(const Duration(milliseconds: 120));
//         if (mounted) setState(() => _pressed = false);
//         // trigger tap of child if needed automatically handled
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 120),
//         curve: Curves.easeOut,
//         transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
//         margin: const EdgeInsets.only(bottom: 14),
//         child: widget.child,
//       ),
//     );
//   }
// }













// import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';

// class EditPatientProfilePage extends StatefulWidget {
//   const EditPatientProfilePage({super.key});

//   @override
//   State<EditPatientProfilePage> createState() =>
//       _EditPatientProfilePageState();
// }

// class _EditPatientProfilePageState
//     extends State<EditPatientProfilePage> {
//   late TextEditingController patientIdCtrl;
//   late TextEditingController ssnCtrl;
//   late TextEditingController nameCtrl;
//   late TextEditingController addressCtrl;
//   late TextEditingController phoneCtrl;
//   late TextEditingController emailCtrl;
//   late TextEditingController ageCtrl;
//   late TextEditingController birthDateCtrl;
//   late TextEditingController heightCtrl;
//   late TextEditingController weightCtrl;

//   String genderKey = PatientSession.genderKey;
//   String bloodTypeKey = PatientSession.bloodType;

//   final List<String> bloodTypes = [
//     'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
//   ];

//   @override
//   void initState() {
//     super.initState();

//     patientIdCtrl =
//         TextEditingController(text: PatientSession.patientId);
//     ssnCtrl =
//         TextEditingController(text: PatientSession.nationalId);

//     nameCtrl = TextEditingController(text: PatientSession.name);
//     addressCtrl =
//         TextEditingController(text: PatientSession.address);
//     phoneCtrl = TextEditingController(text: PatientSession.phone);
//     emailCtrl = TextEditingController(text: PatientSession.email);
//     ageCtrl = TextEditingController(text: PatientSession.age);
//     birthDateCtrl =
//         TextEditingController(text: PatientSession.birthDate);

//     heightCtrl =
//         TextEditingController(text: PatientSession.height);
//     weightCtrl =
//         TextEditingController(text: PatientSession.weight);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xffF7F8FA),
//         appBar: AppBar(
//           elevation: 0,
//           title: Text(
//             LocaleHelper.tr('edit'),
//             style: const TextStyle(color: Colors.black),
//           ),
//           backgroundColor: Colors.white,
//         ),
//         body: ListView(
//           padding: const EdgeInsets.fromLTRB(16, 30, 16, 100),
//           children: [
//             _field(LocaleHelper.tr('patient_id'), patientIdCtrl, enabled: false),
//             _field(LocaleHelper.tr('ssn'), ssnCtrl, enabled: false),

//             _field(LocaleHelper.tr('full_name'), nameCtrl),
//             _dropdownGender(),
//             _birthDateField(),
//             _field(LocaleHelper.tr('email'), emailCtrl),
//             _field(LocaleHelper.tr('phone'), phoneCtrl),
//             _field(LocaleHelper.tr('address'), addressCtrl),

//             _dropdownBloodType(),
//             _field(LocaleHelper.tr('height_cm'), heightCtrl),
//             _field(LocaleHelper.tr('weight_kg'), weightCtrl),

//             _field(LocaleHelper.tr('age'), ageCtrl),

//             const SizedBox(height: 24),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.lightBlue,
//                 foregroundColor: Colors.white,
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onPressed: _save,
//               child: Text(
//                 LocaleHelper.tr('save'),
//                 style: const TextStyle(
//                     fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _field(String label, TextEditingController controller,
//       {bool enabled = true}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: TextField(
//         controller: controller,
//         enabled: enabled,
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           labelText: label,
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//       ),
//     );
//   }

//   Widget _dropdownGender() {
//     final genderKeys = ['male', 'female'];

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: DropdownButtonFormField<String>(
//         value: genderKey,
//         items: genderKeys
//             .map(
//               (key) => DropdownMenuItem(
//                 value: key,
//                 child: Text(LocaleHelper.tr(key)),
//               ),
//             )
//             .toList(),
//         onChanged: (val) => setState(() => genderKey = val ?? genderKey),
//         decoration: InputDecoration(
//           labelText: LocaleHelper.tr('gender'),
//           filled: true,
//           fillColor: Colors.white,
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }

//   Widget _dropdownBloodType() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: DropdownButtonFormField<String>(
//         value: bloodTypeKey.isNotEmpty ? bloodTypeKey : null,
//         items: bloodTypes
//             .map(
//               (bt) => DropdownMenuItem(
//                 value: bt,
//                 child: Text(bt),
//               ),
//             )
//             .toList(),
//         onChanged: (val) => setState(() => bloodTypeKey = val ?? bloodTypeKey),
//         decoration: InputDecoration(
//           labelText: LocaleHelper.tr('blood_type'),
//           filled: true,
//           fillColor: Colors.white,
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }

//   Widget _birthDateField() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: TextField(
//         controller: birthDateCtrl,
//         readOnly: true,
//         onTap: _pickBirthDate,
//         decoration: InputDecoration(
//           labelText: LocaleHelper.tr('date_of_birth'),
//           border:
//               OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           filled: true,
//           fillColor: Colors.white,
//           suffixIcon: const Icon(Icons.calendar_today),
//         ),
//       ),
//     );
//   }

//   void _pickBirthDate() async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2000),
//       firstDate: DateTime(1900),
//       lastDate: DateTime.now(),
//     );

//     if (picked != null) {
//       birthDateCtrl.text =
//           "${picked.day} / ${picked.month} / ${picked.year}";
//     }
//   }

//   void _save() {
//     PatientSession.name = nameCtrl.text;
//     PatientSession.address = addressCtrl.text;
//     PatientSession.phone = phoneCtrl.text;
//     PatientSession.email = emailCtrl.text;
//     PatientSession.age = ageCtrl.text;
//     PatientSession.genderKey = genderKey;
//     PatientSession.birthDate = birthDateCtrl.text;
//     PatientSession.bloodType = bloodTypeKey;
//     PatientSession.height = heightCtrl.text;
//     PatientSession.weight = weightCtrl.text;

//     Navigator.pop(context);
//   }
// }












