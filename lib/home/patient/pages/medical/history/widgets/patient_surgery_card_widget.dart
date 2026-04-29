
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
class PatientSurgeryCardWidget extends StatelessWidget {
  final SurgeryModel surgery;
  final Responsive resp;
 
  const PatientSurgeryCardWidget({
    super.key,
    required this.surgery,
    required this.resp,
  });
 
  static const String _baseUrl = 'http://192.168.1.17:5175';
 
  String? _fixImageUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return '$_baseUrl$path';
  }
 
  @override
  Widget build(BuildContext context) {
    final r = resp;
    final primaryColor = Theme.of(context).primaryColor;
 
    final String? imageUrl = _fixImageUrl(surgery.doctorImage);
    final bool hasImage = imageUrl != null;
    final String doctorName = surgery.doctorName ?? 'Unknown Doctor';
    final String doctorSpecialty = surgery.doctorSpecialization ?? '';
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Container(
            margin: EdgeInsets.only(bottom: r.h(10)),
            padding: EdgeInsets.all(r.w(14)),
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
                    CircleAvatar(
                      radius: r.sp(20),
                      backgroundColor: primaryColor.withOpacity(0.1),
                      backgroundImage: hasImage
                          ? NetworkImage(imageUrl!) as ImageProvider
                          : const AssetImage('images/doctor_avatar.png'),
                      onBackgroundImageError:
                          hasImage ? (_, __) {} : null,
                    ),
                    SizedBox(width: r.w(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctorName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: r.sp(14),
                            color: const Color(0xFF1A1A2E),
                          ),
                        ),
                        if (doctorSpecialty.isNotEmpty)
                          Text(
                            LocaleHelper.translateLookup(
                              doctorSpecialty,
                              AppLookupTables.specialties,
                            ),
                            style: TextStyle(
                              fontSize: r.sp(11),
                              color: Colors.grey.shade500,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
 
                SizedBox(height: r.h(12)),
                Divider(
                    height: 1,
                    thickness: 1,
                    color: Colors.grey.shade100),
                SizedBox(height: r.h(12)),
 
                _sectionTitle(r, surgery.surgeryType, primaryColor),
                SizedBox(height: r.h(6)),
 
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: r.w(8), vertical: r.h(4)),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.07),
                    border: Border.all(
                        color: primaryColor.withOpacity(0.18)),
                    borderRadius: BorderRadius.circular(r.w(8)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: r.sp(11), color: primaryColor),
                      SizedBox(width: r.w(4)),
                      Text(
                        DateFormat('dd/MM/yyyy').format(surgery.date),
                        style: TextStyle(
                            fontSize: r.sp(11),
                            fontWeight: FontWeight.w600,
                            color: primaryColor),
                      ),
                    ],
                  ),
                ),
 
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
        style: TextStyle(
            fontSize: r.sp(12), color: const Color(0xFF333333)),
      ),
    );
  }
}

