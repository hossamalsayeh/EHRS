import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';

class AppointmentCard extends StatelessWidget {
  final String doctorId;
  final String doctorName;
  final String? doctorProfilePicture;
  final String? hospital;
  final String? specialty;
  final DateTime date;
  final String reason;
  final bool canCancel;
  final VoidCallback? onCancel;
  final VoidCallback? onDoctorTap;

  const AppointmentCard({
    super.key,
    required this.doctorId,
    required this.doctorName,
    this.doctorProfilePicture,
    this.hospital,
    this.specialty,
    required this.date,
    required this.reason,
    this.canCancel = true,
    this.onCancel,
    this.onDoctorTap,
  });

  String _formatDate() {
    return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
  }

  Color _lighten(Color color, [double amount = 0.25]) {
    final hsl = HSLColor.fromColor(color);
    final lighter = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return lighter.toColor();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final imageUrl = doctorProfilePicture ?? '';
    const primaryColor = Color(0xFF18537F);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Container(
            margin: EdgeInsets.only(bottom: r.h(14)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(r.w(18)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: r.w(14),
                  offset: Offset(0, r.h(6)),
                ),
              ],
            ),
            child: Column(
              children: [
                // هيدر التاريخ
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: r.h(10)),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        primaryColor,
                        _lighten(primaryColor, 0.25),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(r.w(18)),
                      topRight: Radius.circular(r.w(18)),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      _formatDate(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: r.sp(14),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(r.w(14)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: onDoctorTap,
                        child: CircleAvatar(
                          radius: r.w(26),
                          backgroundImage: imageUrl.isNotEmpty
                              ? NetworkImage(imageUrl)
                              : const AssetImage('images/doctor_avatar.png')
                                  as ImageProvider,
                        ),
                      ),
                      SizedBox(width: r.w(12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: onDoctorTap,
                              child: Text(
                                doctorName,
                                style: TextStyle(
                                  fontSize: r.sp(15),
                                  fontWeight: FontWeight.w700,
                                  color: onDoctorTap != null
                                      ? primaryColor
                                      : Colors.black87,
                                  decoration: onDoctorTap != null
                                      ? TextDecoration.underline
                                      : TextDecoration.none,
                                  decorationColor: primaryColor,
                                ),
                              ),
                            ),
                            SizedBox(height: r.h(6)),
                            Text(
                              reason,
                              style: TextStyle(
                                fontSize: r.sp(13),
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (canCancel)
                        InkWell(
                          onTap: onCancel,
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: r.w(12),
                              vertical: r.h(8),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              LocaleHelper.tr('cancel'),
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: r.sp(13),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
