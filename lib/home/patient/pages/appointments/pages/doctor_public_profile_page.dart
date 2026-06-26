import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';

class DoctorPublicProfilePage extends StatelessWidget {
  final Map<String, dynamic> doctor;

  const DoctorPublicProfilePage({super.key, required this.doctor});

  static const String _baseUrl = AppConfig.serverUrl;

  String? _buildImageUrl(dynamic raw) {
    if (raw == null) return null;
    final str = raw.toString().trim();
    if (str.isEmpty) return null;
    if (str.startsWith('http')) return str;
    return '$_baseUrl$str';
  }

  String _translateSpecialty(String raw) =>
      LocaleHelper.translateLookup(raw, AppLookupTables.specialties);

  String _translateArea(String raw) {
    final entry = AppLookupTables.areas.entries.firstWhere(
      (e) =>
          e.value['en']?.toLowerCase() == raw.toLowerCase() ||
          e.value['ar'] == raw,
      orElse: () => MapEntry('', {'en': raw, 'ar': raw}),
    );
    return LocaleHelper.isRTL() ? entry.value['ar']! : entry.value['en']!;
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final fullName = doctor['fullName']?.toString() ?? '';
    final specialization = doctor['specialization']?.toString() ?? '';
    final area = doctor['area']?.toString() ?? '';
    final about = doctor['about']?.toString() ?? '';
    final phone = doctor['contactNumber']?.toString() ?? '';
    final affiliatedHospital = doctor['affiliatedHospital']?.toString() ?? '';
    final profilePicUrl = _buildImageUrl(doctor['profilePicture']);

    final ageRaw = doctor['age'];
    final int? age =
        ageRaw is int ? ageRaw : int.tryParse(ageRaw?.toString() ?? '');

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = screenWidth > screenHeight;
    final minScreenDim =
        screenHeight < screenWidth ? screenHeight : screenWidth;
    final avatarRadius = minScreenDim * (isLandscape ? 0.22 : 0.16);
    final containerMarginTop = avatarRadius * 1.3;
    final imageOffsetTop = minScreenDim * 0.01;

    ImageProvider buildImage() {
      if (profilePicUrl != null) return NetworkImage(profilePicUrl);
      return const AssetImage('images/doctor_avatar.png');
    }

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color.fromARGB(155, 216, 216, 216),
          title: const SizedBox(),
        ),
        body: SingleChildScrollView(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: minScreenDim * 0.3,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(155, 216, 216, 216),
                      Color.fromARGB(255, 232, 235, 241),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: containerMarginTop),
                padding: EdgeInsets.only(
                  top: avatarRadius * 0.3,
                  bottom: r.sp(350),
                ),
                decoration: const BoxDecoration(
                  color: Color(0xffFAFAFA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    SizedBox(height: avatarRadius * 0.5),
                    Text(
                      fullName,
                      style: TextStyle(
                        fontSize: r.sp(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: r.h(6)),
                    if (specialization.isNotEmpty)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: r.w(14),
                          vertical: r.h(6),
                        ),
                        decoration: BoxDecoration(
                          color:
                              Theme.of(context).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(r.w(20)),
                        ),
                        child: Text(
                          _translateSpecialty(specialization),
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: r.sp(12),
                          ),
                        ),
                      ),
                    SizedBox(height: r.h(8)),
                    if (area.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on,
                              size: r.sp(16), color: Colors.grey),
                          SizedBox(width: r.w(4)),
                          Text(
                            _translateArea(area),
                            style: TextStyle(
                                color: Colors.grey, fontSize: r.sp(14)),
                          ),
                        ],
                      ),
                    SizedBox(height: r.h(16)),
                    if (phone.isNotEmpty)
                      _infoItem(
                        Icons.phone,
                        LocaleHelper.tr('phone'),
                        phone,
                        r,
                        context,
                      ),
                    if (age != null)
                      _infoItem(
                        Icons.cake,
                        LocaleHelper.tr('age'),
                        age.toString(),
                        r,
                        context,
                      ),
                    if (affiliatedHospital.isNotEmpty)
                      _infoItem(
                        Icons.local_hospital_outlined,
                        LocaleHelper.tr('affiliatedhospital'),
                        affiliatedHospital,
                        r,
                        context,
                      ),
                    if (about.isNotEmpty)
                      _infoItem(
                        Icons.info_outline,
                        LocaleHelper.tr('about'),
                        about,
                        r,
                        context,
                        multiline: true,
                      ),
                    SizedBox(height: r.h(30)),
                  ],
                ),
              ),
              Positioned(
                top: imageOffsetTop,
                left: 0,
                right: 0,
                child: Center(
                  child: CircleAvatar(
                    radius: avatarRadius,
                    backgroundColor: const Color(0xffFAFAFA),
                    child: CircleAvatar(
                      radius: avatarRadius * 0.93,
                      backgroundImage: buildImage(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(
    IconData icon,
    String title,
    String value,
    Responsive r,
    BuildContext context, {
    bool multiline = false,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(6)),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(14)),
      ),
      child: Row(
        crossAxisAlignment:
            multiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
            radius: r.w(20),
            child: Icon(icon,
                color: Theme.of(context).primaryColor, size: r.sp(20)),
          ),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: r.sp(14))),
                SizedBox(height: r.h(4)),
                Text(value,
                    style: TextStyle(color: Colors.grey, fontSize: r.sp(12))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
