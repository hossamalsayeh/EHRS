
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DashboardTodayList extends StatelessWidget {
  final List<AppointmentModel> appointments;
  final Responsive responsive;
  final VoidCallback? onAppointmentChanged;

  const DashboardTodayList({
    super.key,
    required this.appointments,
    required this.responsive,
    this.onAppointmentChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (appointments.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: responsive.h(16),
        ),
        child: Center(
          child: Text(
            LocaleHelper.tr("noAppointmentsToday"),
            style: TextStyle(
              color: Colors.grey,
              fontSize: responsive.sp(12),
            ),
          ),
        ),
      );
    }

    return Column(
      children: List.generate(appointments.length, (index) {
        final appt = appointments[index];

        final PatientModel? patient =
            FakePatientsService.getPatientById(appt.patientId);

        final patientName =
            patient?.name ?? "Unknown";

        final isCanceled = appt.isCanceled;

        final status = appt.status;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(
            milliseconds: 300 + index * 80,
          ),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(
                  0,
                  responsive.h(20) * (1 - value),
                ),
                child: child,
              ),
            );
          },
          child: Container(
            margin: EdgeInsets.only(
              bottom: responsive.h(12),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: responsive.w(14),
              vertical: responsive.h(12),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                responsive.w(12),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade100,
                  blurRadius: responsive.w(6),
                  offset: Offset(
                    0,
                    responsive.h(3),
                  ),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    patientName,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: responsive.sp(11),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: responsive.w(12),
                    vertical: responsive.h(6),
                  ),
                  decoration: BoxDecoration(
                    color: isCanceled
                        ? Colors.red
                        : status ==
                                AppointmentStatus.completed
                            ? Colors.green
                            : Colors.orange,
                    borderRadius:
                        BorderRadius.circular(
                      responsive.w(12),
                    ),
                  ),
                  child: Text(
                    isCanceled
                        ? LocaleHelper.tr("canceledLabel")
                        : status ==
                                AppointmentStatus.completed
                            ? LocaleHelper.tr("completedLabel")
                            : LocaleHelper.tr("waitingLabel"),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: responsive.sp(10),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}







