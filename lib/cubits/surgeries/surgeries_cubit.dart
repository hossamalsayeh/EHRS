
import 'package:ehr_app/core/services/patient/surgery_api_service.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:ehr_app/core/models/surgery_model.dart';

part 'surgeries_state.dart';

class SurgeriesCubit extends Cubit<SurgeriesState> {
  final SurgeryApiService _api = SurgeryApiService();

  SurgeriesCubit() : super(SurgeriesInitial());

  Future<void> loadForDoctor({String? search}) async {
    try {
      emit(SurgeriesLoading());
      final raw = await _api.getDoctorSurgeries(search: search);
      final surgeries = raw
          .map((e) => SurgeryModel.fromMap(e as Map<String, dynamic>))
          .toList();
      emit(SurgeriesLoaded(
        surgeries: surgeries,
        filtered: surgeries.reversed.toList(),
      ));
    } catch (e) {
      emit(SurgeriesError(_handleError(e)));
    }
  }

  Future<void> loadForPatient() async {
    try {
      emit(SurgeriesLoading());
      final raw = await _api.getPatientSurgeries();
      final surgeries = raw
          .map((e) => SurgeryModel.fromMap(e as Map<String, dynamic>))
          .toList();
      emit(SurgeriesLoaded(
        surgeries: surgeries,
        filtered: surgeries.reversed.toList(),
      ));
    } catch (e) {
      emit(SurgeriesError(_handleError(e)));
    }
  }

  Future<void> addSurgery({
    required int patientId,
    required String surgeryType,
    required DateTime date,
    required String notes,
  }) async {
    try {
      await _api.addSurgery(
        patientId: patientId,
        surgeryType: surgeryType,
        date: date,
        notes: notes,
      );
      emit(SurgeryActionSuccess(message: "added"));
      await loadForDoctor();
    } catch (e) {
      emit(SurgeriesError(_handleError(e)));
    }
  }

  Future<void> updateSurgery({
    required int surgeryId,
    required int patientId,
    required String surgeryType,
    required DateTime date,
    required String notes,
  }) async {
    try {
      await _api.updateSurgery(
        surgeryId: surgeryId,
        patientId: patientId,
        surgeryType: surgeryType,
        date: date,
        notes: notes,
      );
      emit(SurgeryActionSuccess(message: "updated"));
      await loadForDoctor();
    } catch (e) {
      emit(SurgeriesError(_handleError(e)));
    }
  }

  Future<void> deleteSurgery({
    required int surgeryId,
    required int patientId,
  }) async {
    try {
      await _api.deleteSurgery(
        surgeryId: surgeryId,
        patientId: patientId,
      );
      emit(SurgeryActionSuccess(message: "deleted"));
      await loadForDoctor();
    } catch (e) {
      emit(SurgeriesError(_handleError(e)));
    }
  }

  void search(String query) {
    final current = state;
    if (current is! SurgeriesLoaded) return;

    if (query.isEmpty) {
      emit(current.copyWith(
        filtered: current.surgeries.reversed.toList(),
        searchQuery: '',
      ));
      return;
    }

    final filtered = current.surgeries.where((s) {
      final name = (s.patientName ?? '').toLowerCase();
      final type = s.surgeryType.toLowerCase();
      return name.contains(query.toLowerCase()) ||
          type.contains(query.toLowerCase());
    }).toList();

    emit(current.copyWith(
      filtered: filtered.reversed.toList(),
      searchQuery: query,
    ));
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      final status = e.response?.statusCode;
      final data = e.response?.data;

      if (status == 404) {
        return LocaleHelper.tr('patientNotRegistered');
      }

      if (status == 400) {
        return LocaleHelper.tr('patientNotRegistered');
      }

      if (data is Map) {
        return data['message']?.toString() ??
            data['title']?.toString() ??
            LocaleHelper.tr('unknown_error');
      }

      return e.message ?? LocaleHelper.tr('unknown_error');
    }
    return LocaleHelper.tr('unknown_error');
  }
}

