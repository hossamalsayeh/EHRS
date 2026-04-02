
// add_surgery_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/patient/surgeries_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AddSurgeryPage extends StatefulWidget {
  final String doctorId;
  final SurgeryModel? surgeryToEdit;

  const AddSurgeryPage({super.key, required this.doctorId, this.surgeryToEdit});

  @override
  State<AddSurgeryPage> createState() => _AddSurgeryPageState();
}

class _AddSurgeryPageState extends State<AddSurgeryPage> {
  final _patientId = TextEditingController();
  final _surgeryType = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _surgeryDate;

final SurgeryService _service = SurgeryService();  late Responsive resp;

  @override
  void initState() {
    super.initState();
    if (widget.surgeryToEdit != null) {
      _patientId.text = widget.surgeryToEdit!.patientId;
      _surgeryType.text = widget.surgeryToEdit!.surgeryType;
      _notes.text = widget.surgeryToEdit!.notes;
      _surgeryDate = widget.surgeryToEdit!.date;
    }
  }

  Future<void> _submitSurgery() async {
    if (_patientId.text.isEmpty || _surgeryType.text.isEmpty || _surgeryDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('complete_all_fields') ?? "Complete all fields")),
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

    // if (widget.surgeryToEdit != null) {
    //   final updatedSurgery = SurgeryModel(
    //     id: widget.surgeryToEdit!.id,
    //     patientId: _patientId.text,
    //     doctorId: widget.doctorId,
    //     surgeryType: _surgeryType.text,
    //     notes: _notes.text,
    //     date: _surgeryDate!,
    //   );
    //   await _service.updateSurgery(updatedSurgery);
    // } else {
    //   await _service.addSurgery(
    //     patientId: _patientId.text,
    //     doctorId: widget.doctorId,
    //     surgeryType: _surgeryType.text,
    //     notes: _notes.text,
    //     date: _surgeryDate!,
    //   );
    // }

if (widget.surgeryToEdit != null) {
  final updatedSurgery = SurgeryModel(
    id: widget.surgeryToEdit!.id,
    patientId: _patientId.text,
    doctorId: widget.doctorId,
    surgeryType: _surgeryType.text,
    notes: _notes.text,
    date: _surgeryDate!,
  );

  await _service.update(updatedSurgery);
} else {
  final newSurgery = SurgeryModel(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    patientId: _patientId.text,
    doctorId: widget.doctorId,
    surgeryType: _surgeryType.text,
    notes: _notes.text,
    date: _surgeryDate!,
  );

  await _service.add(newSurgery);
}


    Navigator.pop(context);
  }

  Widget _buildInput(String label, TextEditingController controller,
      {int maxLines = 1}) {
    return Container(
      margin: EdgeInsets.only(bottom: resp.h(16)),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(fontSize: resp.sp(14)),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: resp.w(12), vertical: resp.h(14)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(14)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return Container(
      margin: EdgeInsets.only(bottom: resp.h(16)),
      child: InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: _surgeryDate ?? DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            locale: LocaleHelper.currentLocale,
          );
          if (date != null) setState(() => _surgeryDate = date);
        },
        child: Container(
          padding: EdgeInsets.all(resp.w(12)),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(resp.w(14)),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              const Icon(Icons.calendar_today),
              SizedBox(width: resp.w(8)),
              Text(
                _surgeryDate == null
                    ? LocaleHelper.tr('select_surgery_date') ?? 'Select surgery date'
                    : DateFormat('dd/MM/yyyy', LocaleHelper.currentLanguage).format(_surgeryDate!),
                style: TextStyle(fontSize: resp.sp(14)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);
    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.surgeryToEdit != null
                ? LocaleHelper.tr('edit_surgery') ?? 'Edit Surgery'
                : LocaleHelper.tr('add_surgery') ?? 'Add Surgery',
            style: TextStyle(fontSize: resp.sp(20)),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(resp.w(16)),
          child: Column(
            children: [
              _buildInput(LocaleHelper.tr('patient_id') ?? 'Patient ID', _patientId),
              _buildInput(LocaleHelper.tr('surgery_type') ?? 'Surgery Type', _surgeryType),
              _buildInput(LocaleHelper.tr('notes') ?? 'Notes', _notes, maxLines: 3),
              _buildDatePicker(),
              SizedBox(height: resp.h(16)),
              ElevatedButton(
                onPressed: _submitSurgery,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: resp.h(12), horizontal: resp.w(24)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(resp.w(12))),
                ),
                child: Text(LocaleHelper.tr('addSurgeryButton')),             
                 ),
            ],
          ),
        ),
      ),
    );
  }
}










// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'dart:ui' as ui;

// class AddSurgeryPage extends StatefulWidget {
//   final String doctorId;
//   final SurgeryModel? surgeryToEdit;

//   const AddSurgeryPage({super.key, required this.doctorId, this.surgeryToEdit});

//   @override
//   State<AddSurgeryPage> createState() => _AddSurgeryPageState();
// }

// class _AddSurgeryPageState extends State<AddSurgeryPage> {
//   final _patientId = TextEditingController();
//   final _surgeryType = TextEditingController();
//   final _notes = TextEditingController();
//   DateTime? _surgeryDate;

//   final DoctorSurgeriesService _service = DoctorSurgeriesService();

//   @override
//   void initState() {
//     super.initState();
//     if (widget.surgeryToEdit != null) {
//       _patientId.text = widget.surgeryToEdit!.patientId;
//       _surgeryType.text = widget.surgeryToEdit!.surgeryType;
//       _notes.text = widget.surgeryToEdit!.notes;
//       _surgeryDate = widget.surgeryToEdit!.date;
//     }
//   }

//   Future<void> _submitSurgery() async {
//     if (_patientId.text.isEmpty || _surgeryType.text.isEmpty || _surgeryDate == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('complete_all_fields') ?? "Complete all fields")),
//       );
//       return;
//     }

//     final patient = FakePatientsService.getPatientById(_patientId.text);
//     if (patient == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Patient not registered")),
//       );
//       return;
//     }

//     if (widget.surgeryToEdit != null) {
//       final updatedSurgery = SurgeryModel(
//         id: widget.surgeryToEdit!.id,
//         patientId: _patientId.text,
//         doctorId: widget.doctorId,
//         surgeryType: _surgeryType.text,
//         notes: _notes.text,
//         date: _surgeryDate!,
//       );
//       await _service.updateSurgery(updatedSurgery);
//     } else {
//       await _service.addSurgery(
//         patientId: _patientId.text,
//         doctorId: widget.doctorId,
//         surgeryType: _surgeryType.text,
//         notes: _notes.text,
//         date: _surgeryDate!,
//       );
//     }

//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, _, child) {
//         final resp = Responsive(context);

//         Widget _buildInput(String label, TextEditingController controller, {int maxLines = 1}) {
//           return Container(
//             margin: EdgeInsets.only(bottom: resp.h(16)),
//             child: TextField(
//               controller: controller,
//               maxLines: maxLines,
//               style: TextStyle(fontSize: resp.sp(14)),
//               decoration: InputDecoration(
//                 labelText: label,
//                 filled: true,
//                 fillColor: Colors.white,
//                 contentPadding: EdgeInsets.symmetric(horizontal: resp.w(12), vertical: resp.h(14)),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(resp.w(14)),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//           );
//         }

//         Widget _buildDatePicker() {
//           return Container(
//             margin: EdgeInsets.only(bottom: resp.h(16)),
//             child: InkWell(
//               onTap: () async {
//                 final date = await showDatePicker(
//                   context: context,
//                   initialDate: _surgeryDate ?? DateTime.now(),
//                   firstDate: DateTime(1900),
//                   lastDate: DateTime.now(),
//                   locale: LocaleHelper.currentLocale,
//                 );
//                 if (date != null) setState(() => _surgeryDate = date);
//               },
//               child: Container(
//                 padding: EdgeInsets.all(resp.w(12)),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(resp.w(14)),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.calendar_today),
//                     SizedBox(width: resp.w(8)),
//                     Text(
//                       _surgeryDate == null
//                           ? LocaleHelper.tr('select_surgery_date') ?? 'Select surgery date'
//                           : DateFormat('dd/MM/yyyy', LocaleHelper.currentLanguage).format(_surgeryDate!),
//                       style: TextStyle(fontSize: resp.sp(14)),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         }

//         return Directionality(
//           textDirection: LocaleHelper.isRTL() ? ui.TextDirection.rtl : ui.TextDirection.ltr,
//           child: Scaffold(
//             appBar: AppBar(
//               title: Text(
//                 widget.surgeryToEdit != null
//                     ? LocaleHelper.tr('edit_surgery') ?? 'Edit Surgery'
//                     : LocaleHelper.tr('add_surgery') ?? 'Add Surgery',
//                 style: TextStyle(fontSize: resp.sp(20)),
//               ),
//             ),
//             body: SingleChildScrollView(
//               padding: EdgeInsets.all(resp.w(16)),
//               child: Column(
//                 children: [
//                   _buildInput(LocaleHelper.tr('patient_id') ?? 'Patient ID', _patientId),
//                   _buildInput(LocaleHelper.tr('surgery_type') ?? 'Surgery Type', _surgeryType),
//                   _buildInput(LocaleHelper.tr('notes') ?? 'Notes', _notes, maxLines: 3),
//                   _buildDatePicker(),
//                   SizedBox(height: resp.h(16)),
//                   ElevatedButton(
//                     onPressed: _submitSurgery,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       foregroundColor: Colors.white,
//                       padding: EdgeInsets.symmetric(vertical: resp.h(12), horizontal: resp.w(24)),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(resp.w(12))),
//                     ),
//                     child: Text(LocaleHelper.tr('save') ?? 'Save'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }












