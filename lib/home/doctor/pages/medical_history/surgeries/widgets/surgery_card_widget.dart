import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_patient_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class SurgeryCardWidget extends StatelessWidget {
  final SurgeryModel surgery;
  final Responsive resp;
  final VoidCallback onUpdated;

  const SurgeryCardWidget({
    super.key,
    required this.surgery,
    required this.resp,
    required this.onUpdated,
  });

  void _openPatientProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecordPatientProfilePage(
          patient: surgery.toPatientSummary(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = resp;
    final primaryColor = Theme.of(context).primaryColor;

    final bool hasPatientImage = surgery.patientImage != null &&
        surgery.patientImage!.isNotEmpty &&
        surgery.patientImage!.startsWith('http');

    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => _openPatientProfile(context),
                      child: CircleAvatar(
                        radius: r.sp(22),
                        backgroundColor: primaryColor.withOpacity(0.1),
                        backgroundImage: hasPatientImage
                            ? NetworkImage(surgery.patientImage!)
                                as ImageProvider
                            : const AssetImage('images/patient.avif'),
                        onBackgroundImageError:
                            hasPatientImage ? (_, __) {} : null,
                      ),
                    ),
                    SizedBox(width: r.w(12)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => _openPatientProfile(context),
                            child: Text(
                              surgery.patientName ??
                                  LocaleHelper.tr("unknownPatient"),
                              style: TextStyle(
                                fontSize: r.sp(15),
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1A1A2E),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: r.h(6)),
                          Wrap(
                            spacing: r.w(6),
                            runSpacing: r.h(4),
                            children: [
                              _badge(r,
                                  icon: Icons.badge_outlined,
                                  label: LocaleHelper.tr("patient_id"),
                                  value: surgery.patientIdInt.toString(),
                                  primaryColor: primaryColor),
                              _dateBadge(r,
                                  date: surgery.date,
                                  primaryColor: primaryColor),
                            ],
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        final cubit = context.read<SurgeriesCubit>();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: cubit,
                              child: AddSurgeryPage(
                                doctorId: surgery.doctorId.toString(),
                                surgeryToEdit: surgery,
                              ),
                            ),
                          ),
                        ).then((_) => onUpdated());
                      },
                      child: Container(
                        padding: EdgeInsets.all(r.w(8)),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.07),
                          borderRadius: BorderRadius.circular(r.w(10)),
                        ),
                        child: Icon(Icons.edit_outlined,
                            size: r.sp(16), color: primaryColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: r.h(14)),
                Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
                SizedBox(height: r.h(14)),
                _sectionTitle(r, surgery.surgeryType, primaryColor),
                if (surgery.notes.isNotEmpty) ...[
                  SizedBox(height: r.h(10)),
                  _contentBox(r, surgery.notes, primaryColor),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _badge(
    Responsive r, {
    required IconData icon,
    required String label,
    required String value,
    required Color primaryColor,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.w(8), vertical: r.h(4)),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.07),
        border: Border.all(color: primaryColor.withOpacity(0.18)),
        borderRadius: BorderRadius.circular(r.w(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: r.sp(11), color: primaryColor),
          SizedBox(width: r.w(4)),
          Text("$label: ",
              style: TextStyle(fontSize: r.sp(10), color: primaryColor)),
          Text(value,
              style: TextStyle(
                  fontSize: r.sp(10),
                  fontWeight: FontWeight.w700,
                  color: primaryColor)),
        ],
      ),
    );
  }

  Widget _dateBadge(Responsive r,
      {required DateTime date, required Color primaryColor}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.w(8), vertical: r.h(4)),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.07),
        border: Border.all(color: primaryColor.withOpacity(0.18)),
        borderRadius: BorderRadius.circular(r.w(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.calendar_today_outlined,
              size: r.sp(11), color: primaryColor),
          SizedBox(width: r.w(4)),
          Text(
            DateFormat('dd/MM/yyyy').format(date),
            style: TextStyle(
                fontSize: r.sp(10),
                fontWeight: FontWeight.w600,
                color: primaryColor),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(Responsive r, String title, Color primaryColor) {
    return Row(
      children: [
        Container(
          width: r.w(3),
          height: r.h(16),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(r.w(2)),
          ),
        ),
        SizedBox(width: r.w(8)),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: r.sp(13),
              fontWeight: FontWeight.w700,
              color: primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _contentBox(Responsive r, String text, Color primaryColor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(12)),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.04),
        borderRadius: BorderRadius.circular(r.w(12)),
        border: Border.all(color: primaryColor.withOpacity(0.08)),
      ),
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: r.sp(13), color: const Color(0xFF333333)),
      ),
    );
  }
}
