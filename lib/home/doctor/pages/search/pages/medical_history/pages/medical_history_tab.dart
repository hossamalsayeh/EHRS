
import 'package:ehr_app/cubits/search/medical_history_search_cubit.dart';
import 'package:ehr_app/cubits/search/medical_history_search_state.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
import '../widgets/patient_info_card.dart';
import '../widgets/patient_records_section.dart';
 
class MedicalHistoryTab extends StatelessWidget {
  const MedicalHistoryTab({super.key});
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: r.w(16)),
                child: const PatientSearchBar(),
              ),
              SizedBox(height: r.h(12)),
              Expanded(
                child: BlocBuilder<MedicalHistorySearchCubit, MedicalHistorySearchState>(
                  builder: (context, state) {
                    if (state is MedicalHistorySearchInitial) {
                      return Center(
                        child: Text(
                          LocaleHelper.tr("search_patient"),
                          style: TextStyle(fontSize: r.sp(14)),
                        ),
                      );
                    }
                    if (state is MedicalHistorySearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is MedicalHistorySearchNotFound) {
                      return Center(
                        child: Text(
                          LocaleHelper.tr("patient_not_found"),
                          style: TextStyle(fontSize: r.sp(14)),
                        ),
                      );
                    }
                    if (state is MedicalHistorySearchError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: TextStyle(fontSize: r.sp(14), color: Colors.red),
                        ),
                      );
                    }
                    if (state is MedicalHistorySearchSuccess) {
                      return ListView(
                        children: [
                          PatientInfoCard(
                            patient: state.patient,
                            chronicDiseases: state.chronicDiseases,
                            allergies: state.allergies,
                            responsive: r,
                          ),
                          PatientRecordsSection(records: state.records),
                        ],
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

