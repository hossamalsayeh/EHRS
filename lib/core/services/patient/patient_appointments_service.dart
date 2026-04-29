
import 'package:dio/dio.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/network/api_client.dart';

class PatientAppointmentsService {
  final Dio _dio = ApiClient.instance;

  List _extractList(dynamic body) {
    if (body is List) return body;
    if (body is Map && body['items'] is List) return body['items'];
    return [];
  }

  Future<List<AppointmentModel>> getAppointmentsByPatientId(
      String patientId) async {
    final response = await _dio.get('/PatientAppointments');
    final items = _extractList(response.data);
    return items.map((e) => AppointmentModel.fromPatientDto(e)).toList();
  }

  Future<void> cancelAppointment(String appointmentId) async {
    await _dio.post('/PatientAppointments/$appointmentId/cancel');
  }

  Future<Map<String, List<AppointmentModel>>> getAppointmentsByDoctorId(
      String doctorId) async {
    final upcomingRes = await _dio.get('/Appointments/upcoming');
    final pastRes = await _dio.get('/Appointments/past');

    final upcoming = _extractList(upcomingRes.data)
        .map((e) => AppointmentModel.fromDoctorDto(e))
        .toList();

    final past = _extractList(pastRes.data)
        .map((e) => AppointmentModel.fromDoctorDto(e))
        .toList();

    return {
      'upcoming': upcoming,
      'past': past,
    };
  }

  Future<Map<String, dynamic>> getDashboardToday() async {
    final response = await _dio.get('/Dashboard/today');
    final body = response.data;
    final items = _extractList(body);

    return {
      'waitingCount': body['waitingCount'] ?? 0,
      'completedCount': body['completedCount'] ?? 0,
      'cancelledCount': body['cancelledCount'] ?? 0,
      'appointments': items
          .map((e) => AppointmentModel.fromDashboardDto(e))
          .toList(),
    };
  }

  Future<void> addAppointment({
    required String patientId,
    required String doctorId,
    required DateTime appointmentDate,
    required String reasonForVisit,
  }) async {
    await _dio.post('/PatientAppointments', data: {
      'patientId': patientId,
      'doctorId': doctorId,
      'appointmentDateTime': appointmentDate.toIso8601String(),
      'reason': reasonForVisit,
    });
  }
}

