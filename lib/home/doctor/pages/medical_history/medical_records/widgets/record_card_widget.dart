import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_details_page.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/medical_records/pages/record_patient_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecordCardWidget extends StatefulWidget {
  final MedicalRecordModel record;
  final Responsive responsive;

  const RecordCardWidget({
    super.key,
    required this.record,
    required this.responsive,
  });

  @override
  State<RecordCardWidget> createState() => _RecordCardWidgetState();
}

class _RecordCardWidgetState extends State<RecordCardWidget> {
  bool _pressed = false;

  String _toFullUrl(String? path) {
    if (path == null) return '';
    final cleanPath = path.trim();
    if (cleanPath.isEmpty) return '';
    if (cleanPath.startsWith('http')) return cleanPath;
    if (cleanPath.startsWith('file://')) {
      return cleanPath.replaceFirst('file://', '');
    }
    const baseUrl = AppConfig.serverUrl;
    return cleanPath.startsWith('/')
        ? '$baseUrl$cleanPath'
        : '$baseUrl/$cleanPath';
  }

  void _onTapDown(TapDownDetails details) => setState(() => _pressed = true);

  void _onTapUp(TapUpDetails details) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (!mounted) return;
    setState(() => _pressed = false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecordDetailsPage(record: widget.record),
      ),
    );
  }

  void _onTapCancel() => setState(() => _pressed = false);

  // ← الجديد: فتح بروفايل المريض
  void _openPatientProfile() {
    final patient = widget.record.patient;
    if (patient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecordPatientProfilePage(patient: patient),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;
    final primaryColor = Theme.of(context).primaryColor;
    final patient = widget.record.patient;

    final patientName = patient?.fullName.isNotEmpty == true
        ? patient!.fullName
        : widget.record.patientName;

    final patientId = patient?.id ?? widget.record.patientId;
    final profilePicUrl = _toFullUrl(patient?.profilePicture);

    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: GestureDetector(
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              transform: _pressed
                  ? (Matrix4.identity()..scale(0.97))
                  : Matrix4.identity(),
              margin:
                  EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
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
                        onTap: patient != null ? _openPatientProfile : null,
                        child: CircleAvatar(
                          radius: r.sp(22),
                          backgroundColor: primaryColor.withOpacity(0.1),
                          backgroundImage: profilePicUrl.isNotEmpty
                              ? NetworkImage(profilePicUrl)
                              : const AssetImage('images/patient.avif'),
                        ),
                      ),
                      SizedBox(width: r.w(12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap:
                                  patient != null ? _openPatientProfile : null,
                              child: Text(
                                patientName,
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
                                    value: patientId.toString(),
                                    primaryColor: primaryColor),
                                _dateBadge(r,
                                    date: widget.record.date,
                                    primaryColor: primaryColor),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: r.sp(14),
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                  if (widget.record.diagnosis != null &&
                      widget.record.diagnosis!.isNotEmpty) ...[
                    SizedBox(height: r.h(14)),
                    Divider(
                        height: 1, thickness: 1, color: Colors.grey.shade100),
                    SizedBox(height: r.h(14)),
                    _sectionTitle(
                        r, LocaleHelper.tr("diagnosis"), primaryColor),
                    SizedBox(height: r.h(8)),
                    _contentBox(r, widget.record.diagnosis!, primaryColor),
                  ],
                  if (widget.record.treatment != null &&
                      widget.record.treatment!.isNotEmpty) ...[
                    SizedBox(height: r.h(12)),
                    _sectionTitle(
                        r, LocaleHelper.tr("treatment"), primaryColor),
                    SizedBox(height: r.h(8)),
                    _contentBox(r, widget.record.treatment!, primaryColor),
                  ],
                ],
              ),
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
        style: TextStyle(fontSize: r.sp(13), color: const Color(0xFF333333)),
      ),
    );
  }
}
