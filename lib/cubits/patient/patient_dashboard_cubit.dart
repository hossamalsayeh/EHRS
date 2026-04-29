import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_vitals_model.dart';
import 'package:ehr_app/core/services/patient/patient_dashboard_service.dart';
import 'package:ehr_app/core/services/patient/patient_profile_service.dart';
import 'patient_dashboard_state.dart';

class PatientDashboardCubit extends Cubit<PatientDashboardState> {
  final PatientDashboardService _dashboardService;
  final PatientProfileService _profileService;

  PatientDashboardCubit({
    required PatientDashboardService dashboardService,
    required PatientProfileService profileService,
  })  : _dashboardService = dashboardService,
        _profileService = profileService,
        super(PatientDashboardInitial());

  Future<void> load() async {
    emit(PatientDashboardLoading());
    try {
      final results = await Future.wait([
        _dashboardService.getDashboard(),
        _profileService.getProfile(),
      ]);

      final dashData = results[0] as Map<String, dynamic>;
      final patient = results[1] as PatientModel;

      PatientVitalsModel? vitals;
      if (dashData['vitalSigns'] != null) {
        vitals = PatientVitalsModel.fromMap(
            dashData['vitalSigns'] as Map<String, dynamic>);
      }

      AppointmentModel? upcomingAppointment;
      if (dashData['upcomingAppointment'] != null) {
        upcomingAppointment = AppointmentModel.fromPatientDto(
            dashData['upcomingAppointment'] as Map<String, dynamic>);
      }

      final List<Map<String, dynamic>> recentVisits = [];
      if (dashData['recentVisits'] != null) {
        for (final v in dashData['recentVisits'] as List) {
          final map = v as Map<String, dynamic>;
          final dt = DateTime.tryParse(map['recordDateTime'] ?? '');
          recentVisits.add({
            'date': dt != null
                ? '${dt.day}/${dt.month}/${dt.year}'
                : '',
            'diagnosis': map['diagnosis'] ?? '',
            'notes': map['notes'] ?? '',
          });
        }
      }

      emit(PatientDashboardLoaded(
        patient: patient,
        vitals: vitals,
        upcomingAppointment: upcomingAppointment,
        recentVisits: recentVisits,
      ));
    } catch (e) {
      emit(PatientDashboardError(e.toString()));
    }
  }
}