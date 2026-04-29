
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/network/api_client.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:dio/dio.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class PrescriptionImageViewerPage extends StatefulWidget {
  final String imageUrl;
  final String downloadUrl;
  final String date;
  final String? chiefComplaint;
  final String? diagnosis;
  final String? treatment;

  const PrescriptionImageViewerPage({
    super.key,
    required this.imageUrl,
    required this.downloadUrl,
    required this.date,
    this.chiefComplaint,
    this.diagnosis,
    this.treatment,
  });

  @override
  State<PrescriptionImageViewerPage> createState() =>
      _PrescriptionImageViewerPageState();
}

class _PrescriptionImageViewerPageState
    extends State<PrescriptionImageViewerPage> {
  bool _isDownloading = false;
  double _progress = 0;

  Future<void> _download() async {
    if (widget.downloadUrl.isEmpty || _isDownloading) return;

    setState(() {
      _isDownloading = true;
      _progress = 0;
    });

    try {
      Directory? dir;
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
        if (!await dir.exists()) {
          dir = await getApplicationDocumentsDirectory();
        }
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      final uri = Uri.tryParse(widget.downloadUrl);
      final fileName = (uri?.pathSegments.isNotEmpty == true &&
              uri!.pathSegments.last.contains('.'))
          ? uri.pathSegments.last
          : 'prescription_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final savePath = '${dir.path}/$fileName';

      final dio = ApiClient.instance;

      await dio.download(
        widget.downloadUrl,
        savePath,
        onReceiveProgress: (received, total) {
          if (total > 0 && mounted) {
            setState(() => _progress = received / total);
          }
        },
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );

      if (!mounted) return;
      setState(() => _isDownloading = false);

      debugPrint('✅ File saved at: $savePath');

      final result = await OpenFilex.open(savePath);
      debugPrint('📂 OpenFilex result: ${result.type} - ${result.message}');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.type == ResultType.done
                  ? LocaleHelper.tr('downloadSuccess')
                  : '${LocaleHelper.tr('fileSavedAt')}: $savePath',
            ),
            backgroundColor: result.type == ResultType.done
                ? Colors.green
                : Colors.orange,
          ),
        );
      }
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() => _isDownloading = false);
      debugPrint('❌ Download error: ${e.response?.statusCode} - ${e.message}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocaleHelper.tr('downloadFailed')),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isDownloading = false);
      debugPrint('❌ Unexpected error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final ImageProvider imageProvider =
        widget.imageUrl.isNotEmpty && widget.imageUrl.startsWith('http')
            ? NetworkImage(widget.imageUrl)
            : const AssetImage('images/doctor_avatar.png') as ImageProvider;

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          iconTheme:
              IconThemeData(color: Colors.white, size: r.sp(20)),
          title: Text(
            LocaleHelper.tr('prescriptionImages'),
            style: TextStyle(
              color: Colors.white,
              fontSize: r.sp(16),
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            if (widget.downloadUrl.isNotEmpty)
              _isDownloading
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: r.w(14)),
                      child: SizedBox(
                        width: r.sp(22),
                        height: r.sp(22),
                        child: CircularProgressIndicator(
                          value: _progress > 0 ? _progress : null,
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : IconButton(
                      icon: Icon(Icons.download,
                          color: Colors.white, size: r.sp(22)),
                      onPressed: _download,
                    ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: PhotoView(
                imageProvider: imageProvider,
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.broken_image,
                      color: Colors.white54, size: 64),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: r.w(12), vertical: r.h(6)),
              child: Text(
                widget.date,
                style: TextStyle(
                    color: Colors.white70, fontSize: r.sp(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

