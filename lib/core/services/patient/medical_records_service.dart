
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/models/prescription_model.dart';
import 'package:ehr_app/core/models/radiology_model.dart';

class MedicalRecordsService {
  Future<List<MedicalRecordModel>> getRecords() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return [
      /// ===== إشاعة 1 =====
      MedicalRecordModel(
        id: '1',
        date: DateTime(2024, 4, 23),
        doctor: DoctorModel(
          id: 'D1',
          name: 'Dr Ahmed Hassan',
          specialty: 'Radiologist',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Hypertension',
        notes: 'Blood pressure slightly elevated, monitoring advised.',
        radiology: RadiologyModel(
          image: 'images/radiology1.jpg',
          report: 'Mild cardiomegaly with clear lung fields.',
          date: '23 / 4 / 2024',
        ),
      ),

      /// ===== إشاعة 2 =====
      MedicalRecordModel(
        id: '2',
        date: DateTime(2024, 5, 2),
        doctor: DoctorModel(
          id: 'D2',
          name: 'Dr Mohamed Ali',
          specialty: 'Radiologist',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Chest Pain',
        notes: 'No acute findings, patient reassured.',
        radiology: RadiologyModel(
          image: 'images/radiology2.jfif',
          report: 'No acute pulmonary abnormalities detected.',
          date: '2 / 5 / 2024',
        ),
      ),

      /// ===== إشاعة 3 =====
      MedicalRecordModel(
        id: '3',
        date: DateTime(2024, 5, 10),
        doctor: DoctorModel(
          id: 'D3',
          name: 'Dr Sara Youssef',
          specialty: 'Radiologist',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Routine Check',
        notes: 'Normal imaging, no intervention needed.',
        radiology: RadiologyModel(
          image: 'images/radiology3.jpg',
          report: 'Normal chest X-ray with no active lesions.',
          date: '10 / 5 / 2024',
        ),
      ),

      /// ===== روشتة 1 =====
      MedicalRecordModel(
        id: '4',
        date: DateTime(2024, 4, 25),
        doctor: DoctorModel(
          id: 'D4',
          name: 'Dr Khaled Samir',
          specialty: 'Internal Medicine',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Type 2 Diabetes',
        notes: 'Blood sugar levels are high, medication prescribed.',
        prescription: PrescriptionModel(
          image: 'images/prescription1.jpg',
          date: DateTime(2024, 4, 25),
        ),
      ),

      /// ===== روشتة 2 =====
      MedicalRecordModel(
        id: '5',
        date: DateTime(2024, 5, 1),
        doctor: DoctorModel(
          id: 'D5',
          name: 'Dr Mona Adel',
          specialty: 'Family Medicine',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Flu',
        notes: 'Rest and hydration advised.',
        prescription: PrescriptionModel(
          image: 'images/prescription2.jpg',
          date: DateTime(2024, 5, 1),
        ),
      ),

      /// ===== روشتة 3 =====
      MedicalRecordModel(
        id: '6',
        date: DateTime(2024, 5, 6),
        doctor: DoctorModel(
          id: 'D6',
          name: 'Dr Youssef Magdy',
          specialty: 'Cardiology',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Arrhythmia',
        notes: 'ECG abnormal, follow-up required.',
        prescription: PrescriptionModel(
          image: 'images/prescription3.jpg',
          date: DateTime(2024, 5, 6),
        ),
      ),

      /// ===== روشتة 4 =====
      MedicalRecordModel(
        id: '7',
        date: DateTime(2024, 5, 12),
        doctor: DoctorModel(
          id: 'D7',
          name: 'Dr Hany Fathy',
          specialty: 'Neurology',
          image: 'images/patient.avif',
        ),
        diagnosis: 'Migraine',
        notes: 'Avoid triggers, prescribed pain management.',
        prescription: PrescriptionModel(
          image: 'images/prescription4.jpg',
          date: DateTime(2024, 5, 12),
        ),
      ),





      /// ===== زيارة 1 =====
MedicalRecordModel(
  id: '8',
  date: DateTime(2024, 5, 15),
  doctor: DoctorModel(
    id: 'D8',
    name: 'Dr Omar Adel',
    specialty: 'Internal Medicine',
    image: 'images/patient.avif',
  ),
  diagnosis: 'type 2 diabetes ',
  notes: ' Blood sugar high',
),

/// ===== زيارة 2 =====
// MedicalRecordModel(
//   id: '9',
//   date: DateTime(2024, 5, 18),
//   doctor: DoctorModel(
//     id: 'D9',
//     name: 'Dr Salma Nabil',
//     specialty: 'Cardiology',
//     image: 'images/patient.avif',
//   ),
//   diagnosis: 'Mild hypertension',
//   notes: 'Advised lifestyle changes and blood pressure monitoring.',
// ),

    ];
  }
}



 

















// import 'package:ehr_app/core/models/doctor_model.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/prescription_model.dart';
// import 'package:ehr_app/core/models/radiology_model.dart';

// class MedicalRecordsService {
//   Future<List<MedicalRecordModel>> getRecords() async {
//     await Future.delayed(const Duration(milliseconds: 500));

//     return [
//       /// ===== إشاعة 1 =====
//       MedicalRecordModel(
//         id: '1',
//         date: DateTime(2024, 4, 23),
//         doctor: DoctorModel(
//           id: 'D1',
//           name: 'Dr Ahmed Hassan',
//           specialty: 'Radiologist',
//           image: 'images/patient.avif',
//         ),
//         radiology: RadiologyModel(
//           image: 'images/radiology1.jpg',
//           report: 'Mild cardiomegaly with clear lung fields.',
//           date: '23 / 4 / 2024',
//         ),
//       ),

//       /// ===== إشاعة 2 =====
//       MedicalRecordModel(
//         id: '2',
//         date: DateTime(2024, 5, 2),
//         doctor: DoctorModel(
//           id: 'D2',
//           name: 'Dr Mohamed Ali',
//           specialty: 'Radiologist',
//           image: 'images/patient.avif',
//         ),
//         radiology: RadiologyModel(
//           image: 'images/radiology2.jfif',
//           report: 'No acute pulmonary abnormalities detected.',
//           date: '2 / 5 / 2024',
//         ),
//       ),

//       /// ===== إشاعة 3 =====
//       MedicalRecordModel(
//         id: '3',
//         date: DateTime(2024, 5, 10),
//         doctor: DoctorModel(
//           id: 'D3',
//           name: 'Dr Sara Youssef',
//           specialty: 'Radiologist',
//           image: 'images/patient.avif',
//         ),
//         radiology: RadiologyModel(
//           image: 'images/radiology3.jpg',
//           report: 'Normal chest X-ray with no active lesions.',
//           date: '10 / 5 / 2024',
//         ),
//       ),

//       /// ===== روشتة 1 =====
//       MedicalRecordModel(
//         id: '4',
//         date: DateTime(2024, 4, 25),
//         doctor: DoctorModel(
//           id: 'D4',
//           name: 'Dr Khaled Samir',
//           specialty: 'Internal Medicine',
//           image: 'images/patient.avif',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/prescription1.jpg',
//           date: DateTime(2024, 4, 25),
//         ),
//       ),

//       /// ===== روشتة 2 =====
//       MedicalRecordModel(
//         id: '5',
//         date: DateTime(2024, 5, 1),
//         doctor: DoctorModel(
//           id: 'D5',
//           name: 'Dr Mona Adel',
//           specialty: 'Family Medicine',
//           image: 'images/patient.avif',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/prescription2.jpg',
//           date: DateTime(2024, 5, 1),
//         ),
//       ),

//       /// ===== روشتة 3 =====
//       MedicalRecordModel(
//         id: '6',
//         date: DateTime(2024, 5, 6),
//         doctor: DoctorModel(
//           id: 'D6',
//           name: 'Dr Youssef Magdy',
//           specialty: 'Cardiology',
//           image: 'images/patient.avif',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/prescription3.jpg',
//           date: DateTime(2024, 5, 6),
//         ),
//       ),

//       /// ===== روشتة 4 =====
//       MedicalRecordModel(
//         id: '7',
//         date: DateTime(2024, 5, 12),
//         doctor: DoctorModel(
//           id: 'D7',
//           name: 'Dr Hany Fathy',
//           specialty: 'Neurology',
//           image: 'images/patient.avif',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/prescription4.jpg',
//           date: DateTime(2024, 5, 12),
//         ),
//       ),
//     ];
//   }
// }











// import 'package:ehr_app/core/models/doctor_model.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/prescription_model.dart';
// import 'package:ehr_app/core/models/radiology_model.dart';

// class MedicalRecordsService {
//   Future<List<MedicalRecordModel>> getRecords() async {
//     await Future.delayed(const Duration(milliseconds: 500));

//     return [
//       /// Record فيه إشاعة
//       MedicalRecordModel(
//         id: '1',
//         date: DateTime(2024, 4, 23),
//         doctor: DoctorModel(
//           id: 'D1',
//           name: 'Dr Ahmed Hassan',
//           specialty: 'Radiologist',
//           image: 'images/patient.avif',
//         ),
//         radiology: RadiologyModel(
//           image: 'images/radiology1.jpg',
//           report: 'Mild cardiomegaly with clear lung fields.',
//           date: '23 / 4 / 2024',
//         ),
//       ),

//       /// Record فيه روشتة بس
//       MedicalRecordModel(
//         id: '2',
//         date: DateTime(2024, 4, 25),
//         doctor: DoctorModel(
//           id: 'D1',
//           name: 'Dr Ahmed Hassan',
//           specialty: 'Radiologist',
//           image: 'images/patient.avif',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/radiology3.jpg',
//           date: DateTime(2024, 4, 25),
//         ),
//       ),
//     ];
//   }
// }









// import 'package:ehr_app/core/models/doctor_model.dart';
// import 'package:ehr_app/core/models/medical_record_model.dart';
// import 'package:ehr_app/core/models/prescription_model.dart';
// import 'package:ehr_app/core/models/radiology_model.dart';



// class MedicalRecordsService {
//   Future<List<MedicalRecordModel>> getRecords() async {
//     await Future.delayed(const Duration(milliseconds: 500));

//     return [
//       MedicalRecordModel(
//         id: '1',
//         date: DateTime(2024, 4, 23),
//         doctor: DoctorModel(
//           id: 'D1',
//           name: 'Dr Ahmed Hassan',
//           specialty: 'Radiologist',
//           image: 'images/doctor.jpg',
//         ),
//         radiology: RadiologyModel(
//           image: 'images/radiology1.jpg',
//           report: 'Mild cardiomegaly with clear lung fields.',
//         ),
//       ),
//       MedicalRecordModel(
//         id: '2',
//         date: DateTime(2024, 4, 25),
//         doctor: DoctorModel(
//           id: 'D1',
//           name: 'Dr Ahmed Hassan',
//           specialty: 'Radiologist',
//           image: 'images/doctor.jpg',
//         ),
//         prescription: PrescriptionModel(
//           image: 'images/prescription1.jpg',
//         ),
//       ),
//     ];
//   }
// }
