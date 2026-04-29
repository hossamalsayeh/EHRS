
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
class PatientInfoCard extends StatelessWidget {
  final PatientModel patient;
  final List<String> chronicDiseases;
  final List<String> allergies;
  final Responsive responsive;
 
  const PatientInfoCard({
    super.key,
    required this.patient,
    required this.chronicDiseases,
    required this.allergies,
    required this.responsive,
  });
 
  double _bmi() {
    try {
      final h = patient.heightCm ?? 0;
      final w = patient.weightKg ?? 0;
      if (h == 0) return 0;
      return w / ((h / 100) * (h / 100));
    } catch (_) {
      return 0;
    }
  }
 
  @override
  Widget build(BuildContext context) {
    final r = responsive;
    final bmi = _bmi();
    final primaryColor = Theme.of(context).primaryColor;
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(10)),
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
                Text(
                  patient.fullName.isNotEmpty
                      ? patient.fullName
                      : LocaleHelper.tr("unknownPatient"),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: r.sp(18),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A1A2E),
                  ),
                ),
 
                SizedBox(height: r.h(12)),
 
                Wrap(
                  spacing: r.w(8),
                  runSpacing: r.h(8),
                  children: [
                    _chip(r, primaryColor,
                        icon: Icons.badge_outlined,
                        label: LocaleHelper.tr("patient_id"),
                        value: patient.id.toString()),
                    _chip(r, primaryColor,
                        icon: Icons.cake_outlined,
                        label: LocaleHelper.tr("age"),
                        value: patient.age),
                    _chip(r, primaryColor,
                        icon: Icons.bloodtype_outlined,
                        label: LocaleHelper.tr("blood_type"),
                        value: patient.bloodType ?? '—'),
                  ],
                ),
 
                SizedBox(height: r.h(14)),
                _divider(),
                SizedBox(height: r.h(14)),
 
                Row(
                  children: [
                    Expanded(
                      child: _vitalItem(
                        r,
                        label: LocaleHelper.tr("height"),
                        value: patient.heightCm != null
                            ? "${patient.heightCm!.toStringAsFixed(0)} cm"
                            : "—",
                        isLast: false,
                      ),
                    ),
                    Expanded(
                      child: _vitalItem(
                        r,
                        label: LocaleHelper.tr("weight"),
                        value: patient.weightKg != null
                            ? "${patient.weightKg!.toStringAsFixed(0)} kg"
                            : "—",
                        isLast: false,
                      ),
                    ),
                    Expanded(
                      child: _vitalItem(
                        r,
                        label: "BMI",
                        value: bmi == 0 ? "—" : bmi.toStringAsFixed(1),
                        isLast: true,
                      ),
                    ),
                  ],
                ),
 
                SizedBox(height: r.h(14)),
                _divider(),
                SizedBox(height: r.h(14)),
 
                _sectionTitle(r, LocaleHelper.tr("chronic_diseases"), primaryColor),
                SizedBox(height: r.h(8)),
                if (chronicDiseases.isEmpty)
                  _emptyRow(r, LocaleHelper.tr("no_chronic_diseases"))
                else
                  ...chronicDiseases.map((d) => _listItem(r, d)),
 
                SizedBox(height: r.h(14)),
 
                _sectionTitle(r, LocaleHelper.tr("allergies"), primaryColor),
                SizedBox(height: r.h(8)),
                if (allergies.isEmpty)
                  _emptyRow(r, LocaleHelper.tr("no_allergies"))
                else
                  ...allergies.map((a) => _listItem(r, a)),
              ],
            ),
          ),
        );
      },
    );
  }
 
  Widget _chip(
    Responsive r,
    Color primaryColor, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.w(10), vertical: r.h(7)),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.07),
        border: Border.all(color: primaryColor.withOpacity(0.18)),
        borderRadius: BorderRadius.circular(r.w(10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: r.sp(13), color: primaryColor),
          SizedBox(width: r.w(5)),
          Text(
            "$label: ",
            style: TextStyle(
              fontSize: r.sp(11),
              color: primaryColor,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: r.sp(12),
              fontWeight: FontWeight.w700,
              color: primaryColor,
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _vitalItem(
    Responsive r, {
    required String label,
    required String value,
    required bool isLast,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                left: BorderSide(
                  color: Colors.grey.shade200,
                  width: 1,
                ),
              ),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: r.sp(11), color: Colors.grey.shade500),
          ),
          SizedBox(height: r.h(5)),
          Text(
            value,
            style: TextStyle(
              fontSize: r.sp(15),
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }
 
  /// عنوان القسم بخط ملون وشريط جانبي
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
        Text(
          title,
          style: TextStyle(
            fontSize: r.sp(13),
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
        ),
      ],
    );
  }
 
  Widget _listItem(Responsive r, String text) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: r.h(6)),
      padding: EdgeInsets.symmetric(
        horizontal: r.w(12),
        vertical: r.h(9),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(r.w(10)),
        border: Border(
          right: BorderSide(
            color: Colors.blue.withOpacity(0.3),
            width: r.w(3),
          ),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: r.sp(13),
          color: const Color(0xFF333333),
        ),
      ),
    );
  }
 
  Widget _emptyRow(Responsive r, String message) {
    return Padding(
      padding: EdgeInsets.only(right: r.w(8), bottom: r.h(4)),
      child: Text(
        message,
        style: TextStyle(
          fontSize: r.sp(12),
          color: Colors.grey.shade400,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
 
  Widget _divider() =>
      Divider(height: 1, thickness: 1, color: Colors.grey.shade100);
}
