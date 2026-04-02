
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/appointment_model.dart';

class PatientAppointmentsNotifier {
  static final ValueNotifier<List<AppointmentModel>> appointments =
      ValueNotifier<List<AppointmentModel>>([]);
}







// import 'package:flutter/material.dart';

// class PatientAppointmentsNotifier {
//   static ValueNotifier<List<Map<String, dynamic>>> appointments = ValueNotifier([]);
// }
