import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/models/appointment_model.dart';
import 'package:ehr_app/core/models/patient_vitals_model.dart';
import 'package:http/http.dart' as http;
import 'medibot_state.dart';

class MediBotCubit extends Cubit<MediBotState> {
  final PatientModel patient;
  final AppointmentModel? upcomingAppointment;
  final List<Map<String, dynamic>> recentVisits;
  final PatientVitalsModel? vitals;

  // غيّر الـ IP لو السيرفر اتغير
  static const String _baseUrl = 'http://100.31.206.9:8000';
  static const String _chatEndpoint = '$_baseUrl/api/chat';

  MediBotCubit({
    required this.patient,
    required this.upcomingAppointment,
    required this.recentVisits,
    required this.vitals,
  }) : super(MediBotInitial());

  List<MediBotMessage> get _currentMessages {
    final s = state;
    if (s is MediBotLoaded) return s.messages;
    if (s is MediBotLoading) return s.messages;
    if (s is MediBotError) return s.messages;
    return [];
  }

  /// بيبني الرسالة اللي تتبعت للـ API كنص واحد (سياق المريض + سؤاله)
  String _buildContextualMessage(String userText) {
    final p = patient;
    final appt = upcomingAppointment;
    final v = vitals;

    final buffer = StringBuffer();
    buffer.writeln('بيانات المريض: ${p.fullName}, ${p.gender}'
        '${p.age.isNotEmpty ? ', العمر: ${p.age}' : ''}'
        '${p.bloodType != null ? ', فصيلة الدم: ${p.bloodType}' : ''}');

    if (v != null) {
      buffer.writeln(
          'العلامات الحيوية: حرارة ${v.temperatureStr}°C، نبض ${v.heartRateStr}، '
          'ضغط ${v.bloodPressureStr}، أكسجين ${v.oxygenSaturationStr}%');
    }

    if (appt != null) {
      buffer.writeln(
          'موعد قادم مع د. ${appt.doctorName} يوم ${appt.date.day}/${appt.date.month}/${appt.date.year}'
          '${appt.reasonForVisit.isNotEmpty ? ' - السبب: ${appt.reasonForVisit}' : ''}');
    }

    if (recentVisits.isNotEmpty) {
      final last = recentVisits.first;
      if ((last['diagnosis'] as String?)?.isNotEmpty == true) {
        buffer.writeln('آخر تشخيص: ${last['diagnosis']}');
      }
    }

    buffer.writeln('---');
    buffer.writeln(userText);

    return buffer.toString();
  }

  Future<void> sendMessage(String text, {File? imageFile}) async {
    if (text.trim().isEmpty && imageFile == null) return;

    final userMsg = MediBotMessage(
      text: text.trim(),
      isUser: true,
      imageFile: imageFile,
    );

    final updated = [..._currentMessages, userMsg];
    emit(MediBotLoading(updated));

    try {
      final request = http.MultipartRequest('POST', Uri.parse(_chatEndpoint));
      request.headers['accept'] = 'application/json';

      final messageToSend = _buildContextualMessage(
        text.trim().isEmpty ? 'حلل هذه الصورة من فضلك.' : text.trim(),
      );
      request.fields['message'] = messageToSend;

      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', imageFile.path),
        );
      }

      debugPrint('🤖 MediBot REQUEST -> $_chatEndpoint');
      debugPrint('🤖 MediBot fields: ${request.fields}');
      debugPrint('🤖 MediBot hasFile: ${imageFile != null}');

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timed out after 30 seconds');
        },
      );
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint('🤖 MediBot STATUS: ${response.statusCode}');
      debugPrint('🤖 MediBot BODY: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        final reply = data['reply'] as String;
        final botMsg = MediBotMessage(text: reply, isUser: false);
        emit(MediBotLoaded([...updated, botMsg]));
      } else {
        emit(MediBotError(
          updated,
          'حدث خطأ ما (كود ${response.statusCode}). حاول مرة أخرى.',
        ));
      }
    } catch (e, st) {
      debugPrint('🤖 MediBot EXCEPTION: $e');
      debugPrint('🤖 MediBot STACK: $st');
      emit(MediBotError(updated, 'خطأ في الاتصال. تحقق من الإنترنت.'));
    }
  }

  void clearError() {
    final msgs = _currentMessages;
    emit(MediBotLoaded(msgs));
  }
}
