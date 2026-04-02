
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'appointment_status_button.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DoctorAppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final VoidCallback onStatusChanged;

  const DoctorAppointmentCard({
    super.key,
    required this.appointment,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    final PatientModel? patient =
        FakePatientsService.getPatientById(appointment.patientId);

    final patientName =
        patient?.name ?? LocaleHelper.tr("unknownPatient");

    final isCanceled = appointment.isCanceled;
    final date = appointment.date;

    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(vertical: responsive.h(8)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(responsive.w(16)),
      ),
      elevation: 3,
      shadowColor: Colors.grey.withOpacity(0.2),
      child: Padding(
        padding: EdgeInsets.all(responsive.w(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Name + Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    patientName,
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _statusChip(
                  responsive,
                  appointment.status,
                  isCanceled,
                ),
              ],
            ),

            SizedBox(height: responsive.h(8)),

            /// Date + ID
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${date.day}/${date.month}/${date.year}",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: responsive.sp(12),
                  ),
                ),
                Text(
                  "APT-${appointment.appointmentId}",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: responsive.sp(10),
                  ),
                ),
              ],
            ),

            SizedBox(height: responsive.h(8)),

            /// Reason (already localized ✔)
            Row(
              children: [
                Expanded(
                  child: Text(
                    appointment.reasonForVisit,
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            SizedBox(height: responsive.h(12)),

            /// Action Button
            if (!isCanceled &&
                appointment.status != AppointmentStatus.completed)
              AppointmentStatusButton(
                appointmentId: appointment.appointmentId,
                status: appointment.status,
                isCanceled: isCanceled,
                onStatusChanged: onStatusChanged,
              ),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(
    Responsive r,
    AppointmentStatus status,
    bool isCanceled,
  ) {
    if (isCanceled) {
      return Chip(
        label: Text(
          LocaleHelper.tr("canceledLabel"),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: r.sp(12),
          ),
        ),
        backgroundColor: Colors.red,
        visualDensity: VisualDensity.compact,
      );
    }

    if (status == AppointmentStatus.completed) {
      return Chip(
        label: Text(
          LocaleHelper.tr("completedLabel"),
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: r.sp(12),
          ),
        ),
        backgroundColor: Colors.green,
        visualDensity: VisualDensity.compact,
      );
    }

    return Chip(
      label: Text(
        LocaleHelper.tr("waitingLabel"),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: r.sp(12),
        ),
      ),
      backgroundColor: Colors.orange,
      visualDensity: VisualDensity.compact,
    );
  }
}















