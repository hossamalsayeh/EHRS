
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DashboardDoctorCard extends StatefulWidget {
  final String doctorId;
  final VoidCallback? onDataChanged;
  final Responsive responsive;

  const DashboardDoctorCard({
    super.key,
    required this.doctorId,
    this.onDataChanged,
    required this.responsive,
  });

  @override
  State<DashboardDoctorCard> createState() => _DashboardDoctorCardState();
}

class _DashboardDoctorCardState extends State<DashboardDoctorCard> {
  late Map<String, dynamic> _doctorData;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _doctorData = FakeDoctorsService.getDoctorById(widget.doctorId)!;
    widget.onDataChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;

    final imageProvider = _doctorData['image'] != null && _doctorData['image'].isNotEmpty
        ? (_doctorData['image'].startsWith("http")
            ? NetworkImage(_doctorData['image'])
            : FileImage(File(_doctorData['image']))) as ImageProvider
        : const AssetImage("images/patient.avif");

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(Duration(milliseconds: (100 * r.scaleWidth).toInt()));
        if (!mounted) return;
        setState(() => _pressed = false);
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DoctorProfilePage(doctorId: widget.doctorId),
          ),
        );
        _loadData();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: r.w(10),
              offset: Offset(0, r.h(5)),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(radius: r.w(20), backgroundImage: imageProvider),
            SizedBox(width: r.w(18)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _doctorData['name'] ?? "",
                    style: TextStyle(fontSize: r.sp(13), fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: r.h(4)),
                  Text(
                    _doctorData['medicalLicense'] ?? LocaleHelper.tr("noSpecialization"),
                    style: TextStyle(color: Colors.grey, fontSize: r.sp(13)),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (_doctorData['licenses'] != null)
                    Padding(
                      padding: EdgeInsets.only(top: r.h(2)),
                      child: Text(
                        (_doctorData['licenses'] as List<dynamic>).join(", "),
                        style: TextStyle(color: Colors.grey, fontSize: r.sp(12)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: r.sp(16)),
          ],
        ),
      ),
    );
  }
}






