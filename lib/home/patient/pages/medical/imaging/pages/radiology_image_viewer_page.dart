
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RadiologyImageViewerPage extends StatelessWidget {
  final String imagePath;
  final String scanDate;

  const RadiologyImageViewerPage({
    super.key,
    required this.imagePath,
    required this.scanDate,
  });

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context); 

    final ImageProvider imageProvider = imagePath.startsWith('assets/')
        ? AssetImage(imagePath)
        : FileImage(File(imagePath)) as ImageProvider;

    return Directionality(
      textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            LocaleHelper.tr('radiologyImages'),
            style: TextStyle(color: Colors.white, fontSize: res.sp(18)),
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
              padding: EdgeInsets.all(res.w(12)),
              child: Text(
                scanDate,
                style: TextStyle(color: Colors.white70, fontSize: res.sp(14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}












