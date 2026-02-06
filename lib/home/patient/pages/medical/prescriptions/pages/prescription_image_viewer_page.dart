import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PrescriptionImageViewerPage extends StatelessWidget {
  final String imagePath;
  final String date;

  const PrescriptionImageViewerPage({
    super.key,
    required this.imagePath,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            LocaleHelper.tr('prescriptionImages'),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: PhotoView(
                imageProvider: AssetImage(imagePath),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                date,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
