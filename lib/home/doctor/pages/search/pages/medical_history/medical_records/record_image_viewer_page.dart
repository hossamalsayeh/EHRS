import 'dart:io';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecordImageViewerSearchPage extends StatelessWidget {
  final String imagePath;
  final String heroTag;
  final String title;

  const RecordImageViewerSearchPage({
    super.key,
    required this.imagePath,
    required this.heroTag,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final ImageProvider imageProvider =
        imagePath.startsWith('assets/')
            ? AssetImage(imagePath)
            : FileImage(File(imagePath)) as ImageProvider;

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: r.sp(16),
            ),
          ),
        ),
        body: Center(
          child: Hero(
            tag: heroTag,
            child: PhotoView(
              imageProvider: imageProvider,
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered * 3,
            ),
          ),
        ),
      ),
    );
  }
}