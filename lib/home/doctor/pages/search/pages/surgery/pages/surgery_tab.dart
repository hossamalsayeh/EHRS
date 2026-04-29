
import 'package:ehr_app/cubits/search/surgery_search_cubit.dart';
import 'package:ehr_app/cubits/search/surgery_search_state.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/search/widgets/patient_search_bar.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
 
import '../widgets/surgery_patient_card.dart';
import '../widgets/surgery_history_section.dart';
 
class SurgeryTab extends StatelessWidget {
  const SurgeryTab({super.key});
 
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
                child: BlocBuilder<SurgerySearchCubit, SurgerySearchState>(
                  builder: (context, state) {
                    if (state is SurgerySearchInitial) {
                      return Center(
                        child: Text(
                          LocaleHelper.tr("search_patient"),
                          style: TextStyle(fontSize: r.sp(14)),
                        ),
                      );
                    }
                    if (state is SurgerySearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is SurgerySearchNotFound) {
                      return Center(
                        child: Text(
                          LocaleHelper.tr("patient_not_found"),
                          style: TextStyle(fontSize: r.sp(14)),
                        ),
                      );
                    }
                    if (state is SurgerySearchError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: TextStyle(fontSize: r.sp(14), color: Colors.red),
                        ),
                      );
                    }
                    if (state is SurgerySearchSuccess) {
                      return ListView(
                        children: [
                          SurgeryPatientCard(
                            patient: state.patient,
                            responsive: r,
                            chronicDiseases: state.chronicDiseases,
                            allergies: state.allergies,
                          ),
                          SurgeryHistorySection(surgeries: state.surgeries),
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

