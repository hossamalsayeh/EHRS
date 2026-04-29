
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/cubits/medical_history/medical_history_cubit.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/patient_surgery_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
class MedicalHistoryPage extends StatefulWidget {
  const MedicalHistoryPage({super.key});
 
  @override
  State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}
 
class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
  @override
  void initState() {
    super.initState();
    context.read<MedicalHistoryCubit>().load();
    context.read<SurgeriesCubit>().loadForPatient();
  }
 
  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return BlocConsumer<MedicalHistoryCubit, MedicalHistoryState>(
          listener: (context, state) {
            if (state is MedicalHistoryError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(LocaleHelper.tr(state.message))),
              );
            }
          },
          builder: (context, state) {
            if (state is MedicalHistoryLoading ||
                state is MedicalHistoryInitial) {
              return const Center(child: CircularProgressIndicator());
            }
 
            if (state is MedicalHistoryError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(LocaleHelper.tr(state.message)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<MedicalHistoryCubit>().load(),
                      child: Text(LocaleHelper.tr('tryAgain')),
                    ),
                  ],
                ),
              );
            }
 
            if (state is! MedicalHistoryLoaded) return const SizedBox();
 
            final chronicStr = state.chronicDiseases.join('\n');
            final allergyStr = state.allergies.join('\n');
 
            return Directionality(
              textDirection: LocaleHelper.getTextDirection(),
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: res.w(16),
                  vertical: res.h(12),
                ),
                child: Column(
                  children: [
                    _MedicalInfoCard(
                      responsive: res,
                      titleKey: 'chronic_diseases',
                      icon: Icons.monitor_heart_outlined,
                      items: state.chronicDiseases,
                      emptyKey: 'no_chronic_diseases',
                      onEdit: () => _openEditSheet(
                        context,
                        res,
                        titleKey: 'edit_chronic_diseases',
                        items: state.chronicDiseases,
                        onSave: (list) => context
                            .read<MedicalHistoryCubit>()
                            .updateChronicDiseases(list),
                        sectionWidget: ChronicDiseasesSection(
                          disease: chronicStr.isNotEmpty
                              ? chronicStr
                              : null,
                          onEdit: (v) {
                            final list = v
                                .split('\n')
                                .map((e) => e.trim())
                                .where((e) => e.isNotEmpty)
                                .toList();
                            context
                                .read<MedicalHistoryCubit>()
                                .updateChronicDiseases(list);
                          },
                        ),
                      ),
                    ),
 
                    SizedBox(height: res.h(12)),
 
                    _MedicalInfoCard(
                      responsive: res,
                      titleKey: 'allergies',
                      icon: Icons.health_and_safety_outlined,
                      items: state.allergies,
                      emptyKey: 'no_allergies',
                      onEdit: () => _openEditSheet(
                        context,
                        res,
                        titleKey: 'edit_allergies',
                        items: state.allergies,
                        onSave: (list) => context
                            .read<MedicalHistoryCubit>()
                            .updateAllergies(list),
                        sectionWidget: AllergiesSection(
                          allergy:
                              allergyStr.isNotEmpty ? allergyStr : null,
                          onEdit: (v) {
                            final list = v
                                .split('\n')
                                .map((e) => e.trim())
                                .where((e) => e.isNotEmpty)
                                .toList();
                            context
                                .read<MedicalHistoryCubit>()
                                .updateAllergies(list);
                          },
                        ),
                      ),
                    ),
 
                    SizedBox(height: res.h(12)),
 
                    BlocBuilder<SurgeriesCubit, SurgeriesState>(
                      builder: (context, surgeriesState) {
                        final surgeries = surgeriesState is SurgeriesLoaded
                            ? surgeriesState.surgeries
                            : <SurgeryModel>[];
 
                        return _SurgeriesCard(
                          responsive: res,
                          surgeries: surgeries,
                          isLoading: surgeriesState is SurgeriesLoading,
                        );
                      },
                    ),
 
                    SizedBox(height: res.h(20)),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
 
  void _openEditSheet(
    BuildContext context,
    Responsive res, {
    required String titleKey,
    required List<String> items,
    required Function(List<String>) onSave,
    required Widget sectionWidget,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(res.w(24))),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: sectionWidget,
      ),
    );
  }
}
 
class _MedicalInfoCard extends StatelessWidget {
  final Responsive responsive;
  final String titleKey;
  final IconData icon;
  final List<String> items;
  final String emptyKey;
  final VoidCallback onEdit;
 
  const _MedicalInfoCard({
    required this.responsive,
    required this.titleKey,
    required this.icon,
    required this.items,
    required this.emptyKey,
    required this.onEdit,
  });
 
  @override
  Widget build(BuildContext context) {
    final r = responsive;
    final primaryColor = Theme.of(context).primaryColor;
 
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(r.w(8)),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(r.w(10)),
                ),
                child:
                    Icon(icon, size: r.sp(18), color: primaryColor),
              ),
              SizedBox(width: r.w(10)),
              Expanded(
                child: Text(
                  LocaleHelper.tr(titleKey),
                  style: TextStyle(
                    fontSize: r.sp(15),
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: r.w(10), vertical: r.h(6)),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.07),
                    border: Border.all(
                        color: primaryColor.withOpacity(0.18)),
                    borderRadius: BorderRadius.circular(r.w(10)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.edit_outlined,
                          size: r.sp(13), color: primaryColor),
                      SizedBox(width: r.w(4)),
                      Text(
                        LocaleHelper.tr('edit'),
                        style: TextStyle(
                          fontSize: r.sp(12),
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
 
          SizedBox(height: r.h(14)),
          Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
          SizedBox(height: r.h(14)),
 
          if (items.isEmpty)
            Padding(
              padding: EdgeInsets.only(right: r.w(4), bottom: r.h(4)),
              child: Text(
                LocaleHelper.tr(emptyKey),
                style: TextStyle(
                  fontSize: r.sp(13),
                  color: Colors.grey.shade400,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            Column(
              children: items.map((item) {
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: r.h(6)),
                  padding: EdgeInsets.symmetric(
                      horizontal: r.w(12), vertical: r.h(9)),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9FC),
                    borderRadius: BorderRadius.circular(r.w(10)),
                    border: Border(
                      right: BorderSide(
                        color: primaryColor.withOpacity(0.35),
                        width: r.w(3),
                      ),
                    ),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: r.sp(13),
                      color: const Color(0xFF333333),
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
 
class _SurgeriesCard extends StatelessWidget {
  final Responsive responsive;
  final List<SurgeryModel> surgeries;
  final bool isLoading;
 
  const _SurgeriesCard({
    required this.responsive,
    required this.surgeries,
    required this.isLoading,
  });
 
  @override
  Widget build(BuildContext context) {
    final r = responsive;
    final primaryColor = Theme.of(context).primaryColor;
 
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(r.w(8)),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(r.w(10)),
                ),
                child: Icon(Icons.medical_services_outlined,
                    size: r.sp(18), color: primaryColor),
              ),
              SizedBox(width: r.w(10)),
              Text(
                LocaleHelper.tr('surgery_history'),
                style: TextStyle(
                  fontSize: r.sp(15),
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
 
          SizedBox(height: r.h(14)),
          Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
          SizedBox(height: r.h(14)),
 
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (surgeries.isEmpty)
            Padding(
              padding: EdgeInsets.only(right: r.w(4), bottom: r.h(4)),
              child: Text(
                LocaleHelper.tr('no_surgeries'),
                style: TextStyle(
                  fontSize: r.sp(13),
                  color: Colors.grey.shade400,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            Column(
              children: surgeries
                  .map((s) => PatientSurgeryCardWidget(
                        surgery: s,
                        resp: r,
                      ))
                  .toList(),
            ),
        ],
      ),
    );
  }
}

