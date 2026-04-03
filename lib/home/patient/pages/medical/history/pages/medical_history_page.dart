
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/patient_surgery_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MedicalHistoryPage extends StatefulWidget {
  const MedicalHistoryPage({super.key});

  @override
  State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}

class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
  String? chronicDisease;
  String? allergy;
  String? userId;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    userId = await AuthSession.getCurrentUserId();

    if (userId != null) {
      chronicDisease =
          FakeMedicalHistoryService.getChronicDiseases(userId!);
      allergy =
          FakeMedicalHistoryService.getAllergies(userId!);
    }

    await SurgeriesNotifier.loadAll();

    setState(() {
      _loaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    if (!_loaded) {
      return Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(res.w(16)),
      child: Column(
        children: [
          ChronicDiseasesSection(
            disease: chronicDisease?.isNotEmpty == true ? chronicDisease : null,
            onEdit: (v) async {
              if (userId != null) {
                FakeMedicalHistoryService.setChronicDiseases(userId!, v);
                setState(() => chronicDisease = v);
              }
            },
          ),

          SizedBox(height: res.h(12)),

          AllergiesSection(
            allergy: allergy?.isNotEmpty == true ? allergy : null,
            onEdit: (v) async {
              if (userId != null) {
                FakeMedicalHistoryService.setAllergies(userId!, v);
                setState(() => allergy = v);
              }
            },
          ),

          SizedBox(height: res.h(12)),

          ValueListenableBuilder<List<SurgeryModel>>(
            valueListenable: SurgeriesNotifier.surgeries,
            builder: (_, allSurgeries, __) {
              final patientSurgeries = allSurgeries
                  .where((s) => s.patientId == userId)
                  .toList();

              return Container(
                width: double.infinity,
                padding: EdgeInsets.all(res.w(16)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(res.w(16)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocaleHelper.tr('surgery_history'),
                      style: TextStyle(
                        fontSize: res.sp(16),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: res.h(12)),
                    if (patientSurgeries.isEmpty)
                      Text(
                        LocaleHelper.tr('no_surgeries'),
                        style: TextStyle(
                          fontSize: res.sp(13),
                          color: Colors.grey,
                        ),
                      )
                    else
                      Column(
                        children: patientSurgeries
                            .map((s) => PatientSurgeryCardWidget(
                                  surgery: s,
                                  resp: res,
                                ))
                            .toList(),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}







