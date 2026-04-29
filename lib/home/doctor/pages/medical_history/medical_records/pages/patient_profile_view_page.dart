import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:intl/intl.dart';
 
class PatientProfileViewPage extends StatelessWidget {
  final PatientModel profile;
 
  const PatientProfileViewPage({super.key, required this.profile});
 
  double get _bmi {
    final h = profile.heightCm ?? 0;
    final w = profile.weightKg ?? 0;
    if (h == 0) return 0;
    return w / ((h / 100) * (h / 100));
  }
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bmi = _bmi;
 
    String? formattedBirth;
    if (profile.birthDate != null && profile.birthDate!.isNotEmpty) {
      final parsed = DateTime.tryParse(profile.birthDate!);
      if (parsed != null) {
        formattedBirth = DateFormat('dd/MM/yyyy').format(parsed);
      }
    }
 
    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            LocaleHelper.tr("patientProfile"),
            style: TextStyle(fontSize: r.sp(18)),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(r.w(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: r.sp(44),
                      backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                      backgroundImage: (profile.profilePicture != null &&
                              profile.profilePicture!.isNotEmpty)
                          ? NetworkImage(profile.profilePicture!)
                          : null,
                      child: (profile.profilePicture == null ||
                              profile.profilePicture!.isEmpty)
                          ? Icon(Icons.person,
                              size: r.sp(44), color: AppTheme.primaryColor)
                          : null,
                    ),
                    SizedBox(height: r.h(12)),
                    Text(
                      profile.fullName,
                      style: TextStyle(
                        fontSize: r.sp(18),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: r.h(4)),
                    Text(
                      "${LocaleHelper.tr("patient_id")}: ${profile.id}",
                      style: TextStyle(
                        fontSize: r.sp(12),
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
 
              SizedBox(height: r.h(24)),
 
              _SectionCard(
                r: r,
                child: Row(
                  children: [
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: LocaleHelper.tr("age"),
                        value: profile.age.isNotEmpty ? profile.age : '—',
                        icon: Icons.cake_outlined,
                      ),
                    ),
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: LocaleHelper.tr("blood_type"),
                        value: profile.bloodType ?? '—',
                        icon: Icons.bloodtype_outlined,
                      ),
                    ),
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: LocaleHelper.tr("gender"),
                        value: profile.gender,
                        icon: Icons.person_outline,
                      ),
                    ),
                  ],
                ),
              ),
 
              SizedBox(height: r.h(12)),
 
              _SectionCard(
                r: r,
                child: Row(
                  children: [
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: LocaleHelper.tr("height"),
                        value: profile.heightCm != null
                            ? "${profile.heightCm!.toStringAsFixed(0)} cm"
                            : "—",
                        icon: Icons.height,
                      ),
                    ),
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: LocaleHelper.tr("weight"),
                        value: profile.weightKg != null
                            ? "${profile.weightKg!.toStringAsFixed(0)} kg"
                            : "—",
                        icon: Icons.monitor_weight_outlined,
                      ),
                    ),
                    Expanded(
                      child: _VitalTile(
                        r: r,
                        label: "BMI",
                        value: bmi == 0 ? "—" : bmi.toStringAsFixed(1),
                        icon: Icons.calculate_outlined,
                      ),
                    ),
                  ],
                ),
              ),
 
              SizedBox(height: r.h(12)),
 
              _SectionCard(
                r: r,
                child: Column(
                  children: [
                    if (profile.contactNumber != null &&
                        profile.contactNumber!.isNotEmpty)
                      _InfoRow(
                        r: r,
                        icon: Icons.phone_outlined,
                        label: LocaleHelper.tr("phone"),
                        value: profile.contactNumber!,
                      ),
                    if (profile.email.isNotEmpty)
                      _InfoRow(
                        r: r,
                        icon: Icons.email_outlined,
                        label: LocaleHelper.tr("email"),
                        value: profile.email,
                      ),
                    if (profile.address != null &&
                        profile.address!.isNotEmpty)
                      _InfoRow(
                        r: r,
                        icon: Icons.location_on_outlined,
                        label: LocaleHelper.tr("address"),
                        value: profile.address!,
                      ),
                    if (formattedBirth != null)
                      _InfoRow(
                        r: r,
                        icon: Icons.calendar_today_outlined,
                        label: LocaleHelper.tr("birthDate"),
                        value: formattedBirth,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 
 
class _SectionCard extends StatelessWidget {
  final Widget child;
  final Responsive r;
 
  const _SectionCard({required this.child, required this.r});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(16)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: child,
    );
  }
}
 
 
class _VitalTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Responsive r;
 
  const _VitalTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.r,
  });
 
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: r.sp(20), color: AppTheme.primaryColor),
        SizedBox(height: r.h(4)),
        Text(
          value,
          style: TextStyle(
            fontSize: r.sp(14),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: r.h(2)),
        Text(
          label,
          style: TextStyle(
            fontSize: r.sp(11),
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
 
 
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Responsive r;
 
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.r,
  });
 
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: r.sp(18), color: AppTheme.primaryColor),
          SizedBox(width: r.w(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: r.sp(11),
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: r.h(2)),
                Text(
                  value,
                  style: TextStyle(fontSize: r.sp(13)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}