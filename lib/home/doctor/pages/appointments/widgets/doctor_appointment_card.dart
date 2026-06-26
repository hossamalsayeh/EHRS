import 'package:flutter/material.dart';
import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_patient_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DoctorAppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final String doctorId;
  final VoidCallback? onAddRecord;

  const DoctorAppointmentCard({
    super.key,
    required this.appointment,
    required this.doctorId,
    this.onAddRecord,
  });

  Color _lighten(Color color, [double amount = 0.25]) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  void _openPatientProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecordPatientProfilePage(
          patient: appointment.toPatientSummary(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final patientName = appointment.patientName.isNotEmpty
        ? appointment.patientName
        : LocaleHelper.tr('unknownPatient');

    final date = appointment.date;
    const primaryColor = Color(0xFF18537F);

    final profilePicUrl = appointment.patientProfilePicture != null &&
            appointment.patientProfilePicture!.isNotEmpty
        ? (appointment.patientProfilePicture!.startsWith('http')
            ? appointment.patientProfilePicture!
            : '${AppConfig.serverUrl}${appointment.patientProfilePicture}')
        : null;

    return Container(
      margin: EdgeInsets.symmetric(vertical: r.h(8)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: r.w(14),
            offset: Offset(0, r.h(6)),
          ),
        ],
      ),
      child: Column(
        children: [
          // الهيدر
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: r.w(12),
              vertical: r.h(10),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryColor, _lighten(primaryColor, 0.25)],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(r.w(18)),
                topRight: Radius.circular(r.w(18)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'APT-${appointment.appointmentId}',
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  '${date.day}/${date.month}/${date.year}',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(r.w(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => _openPatientProfile(context),
                      child: CircleAvatar(
                        radius: r.sp(20),
                        backgroundColor: primaryColor.withOpacity(0.1),
                        backgroundImage: profilePicUrl != null
                            ? NetworkImage(profilePicUrl)
                            : const AssetImage('images/patient.avif')
                                as ImageProvider,
                      ),
                    ),
                    SizedBox(width: r.w(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => _openPatientProfile(context),
                            child: Text(
                              patientName,
                              style: TextStyle(
                                fontSize: r.sp(15),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (appointment.reasonForVisit.isNotEmpty)
                            Text(
                              appointment.reasonForVisit,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: r.sp(13),
                              ),
                            ),
                        ],
                      ),
                    ),
                    _statusChip(r),
                  ],
                ),
                if (onAddRecord != null) ...[
                  SizedBox(height: r.h(12)),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onAddRecord,
                      icon: Icon(Icons.note_add_outlined, size: r.sp(16)),
                      label: Text(
                        LocaleHelper.tr('addMedicalRecord'),
                        style: TextStyle(fontSize: r.sp(13)),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryColor,
                        side: const BorderSide(color: primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(r.w(10)),
                        ),
                        padding: EdgeInsets.symmetric(vertical: r.h(8)),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(Responsive r) {
    Color color;
    String text;

    if (appointment.isCanceled) {
      color = Colors.red;
      text = LocaleHelper.tr('canceledLabel');
    } else if (appointment.status == AppointmentStatus.completed) {
      color = Colors.green;
      text = LocaleHelper.tr('completedLabel');
    } else if (appointment.status == AppointmentStatus.missed) {
      color = Colors.deepOrange;
      text = LocaleHelper.tr('missedLabel');
    } else {
      color = Colors.orange;
      text = LocaleHelper.tr('waitingLabel');
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: r.w(12),
        vertical: r.h(6),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color),
      ),
    );
  }
}
