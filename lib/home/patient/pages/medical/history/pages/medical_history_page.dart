
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgeries_section.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';

class MedicalHistoryPage extends StatefulWidget {
  const MedicalHistoryPage({super.key});

  @override
  State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}

class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
  String? chronicDisease; 
  String? allergy; 
  List<SurgeryModel> surgeries = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      final fetchedChronic = FakePatientsService.getChronicDiseases(userId);
      final fetchedAllergies = FakePatientsService.getAllergies(userId);
      final fetchedSurgeries = FakePatientsService.getSurgeries(userId);

      setState(() {
        chronicDisease = fetchedChronic.isNotEmpty ? fetchedChronic.first : null;
        allergy = fetchedAllergies.isNotEmpty ? fetchedAllergies.first : null;
        surgeries = List<SurgeryModel>.from(fetchedSurgeries);
      });
    }
  }

  Future<void> _editChronic(String v) async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      if (chronicDisease == null) {
        FakePatientsService.addChronicDisease(userId, v);
      } else {
        FakePatientsService.updateChronicDisease(userId, 0, v);
      }
      setState(() => chronicDisease = v);
    }
  }

  Future<void> _editAllergy(String v) async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      if (allergy == null) {
        FakePatientsService.addAllergy(userId, v);
      } else {
        FakePatientsService.updateAllergy(userId, 0, v);
      }
      setState(() => allergy = v);
    }
  }

  Future<void> _addSurgery(SurgeryModel s) async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      FakePatientsService.addSurgery(userId, s);
      setState(() => surgeries.add(s));
    }
  }

  Future<void> _editSurgery(int i, SurgeryModel s) async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      FakePatientsService.updateSurgery(userId, i, s);
      setState(() => surgeries[i] = s);
    }
  }

  Future<void> _removeSurgery(int i) async {
    final userId = await AuthSession.getCurrentUserId();
    if (userId != null) {
      FakePatientsService.removeSurgery(userId, i);
      setState(() => surgeries.removeAt(i));
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(res.w(16)),
      child: Column(
        children: [
          ChronicDiseasesSection(
            disease: chronicDisease,
            onEdit: _editChronic,
          ),
          SizedBox(height: res.h(12)),

          AllergiesSection(
            allergy: allergy,
            onEdit: _editAllergy,
          ),
          SizedBox(height: res.h(12)),

          SurgeriesSection(
            surgeries: surgeries,
            onAdd: _addSurgery,
            onEdit: _editSurgery,
            onRemove: _removeSurgery,
          ),
        ],
      ),
    );
  }
}








