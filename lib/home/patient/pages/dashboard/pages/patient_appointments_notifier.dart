
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/appointment_model.dart';

class PatientAppointmentsNotifier {
  static final ValueNotifier<List<AppointmentModel>> appointments =
      ValueNotifier<List<AppointmentModel>>([]);
}




