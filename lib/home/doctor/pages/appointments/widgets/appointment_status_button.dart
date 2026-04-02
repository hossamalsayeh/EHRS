
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/patient_appointments_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';

import 'package:ehr_app/core/models/appointment_model.dart';

class AppointmentStatusButton extends StatelessWidget {
  final String appointmentId;
  final AppointmentStatus status;
  final bool isCanceled;
  final VoidCallback onStatusChanged;

  const AppointmentStatusButton({
    super.key,
    required this.appointmentId,
    required this.status,
    required this.isCanceled,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (status == AppointmentStatus.completed || isCanceled) {
      return const SizedBox();
    }

    final responsive = Responsive(context);
    final service = PatientAppointmentsService();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(
          Icons.check_circle_outline,
          size: responsive.sp(20),
        ),
        label: Text(
          LocaleHelper.tr("markAsCompleted"),
          style: TextStyle(
            fontSize: responsive.sp(14),
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            vertical: responsive.h(10),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              responsive.w(12),
            ),
          ),
          elevation: 3,
        ),
        onPressed: () async {
          await service.updateStatus(
            appointmentId,
            AppointmentStatus.completed,
          );

          onStatusChanged();
        },
      ),
    );
  }
}




















