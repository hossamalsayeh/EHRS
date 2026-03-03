
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PrescriptionImageViewerPage extends StatelessWidget {
  final String imagePath;
  final String date;
  final String? chiefComplaint;
  final String? diagnosis;
  final String? treatment;

  const PrescriptionImageViewerPage({
    super.key,
    required this.imagePath,
    required this.date,
    this.chiefComplaint,
    this.diagnosis,
    this.treatment,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final ImageProvider imageProvider = imagePath.startsWith('assets/')
        ? AssetImage(imagePath)
        : FileImage(File(imagePath)) as ImageProvider;

    final bool hasDetails =
        (chiefComplaint != null && chiefComplaint!.isNotEmpty) ||
        (diagnosis != null && diagnosis!.isNotEmpty) ||
        (treatment != null && treatment!.isNotEmpty);

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: IconThemeData(
            color: Colors.white,
            size: r.sp(20),
          ),
          title: Text(
            LocaleHelper.tr('prescriptionImages'),
            style: TextStyle(
              color: Colors.white,
              fontSize: r.sp(16),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: PhotoView(
                imageProvider: imageProvider,
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: r.w(12),
                vertical: r.h(6),
              ),
              child: Text(
                date,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: r.sp(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}








