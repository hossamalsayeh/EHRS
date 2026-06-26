import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:dio/dio.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class RadiologyImageViewerPage extends StatefulWidget {
  final String imageUrl;
  final String downloadUrl;
  final String scanDate;

  const RadiologyImageViewerPage({
    super.key,
    required this.imageUrl,
    required this.downloadUrl,
    required this.scanDate,
  });

  @override
  State<RadiologyImageViewerPage> createState() =>
      _RadiologyImageViewerPageState();
}

class _RadiologyImageViewerPageState extends State<RadiologyImageViewerPage> {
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
        dir = await getExternalStorageDirectory();
        dir ??= await getApplicationDocumentsDirectory();
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      final uri = Uri.tryParse(widget.downloadUrl);
      final fileName = (uri?.pathSegments.isNotEmpty == true &&
              uri!.pathSegments.last.contains('.'))
          ? uri.pathSegments.last
          : 'radiology_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final savePath = '${dir.path}/$fileName';

      final dio = Dio();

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
            backgroundColor:
                result.type == ResultType.done ? Colors.green : Colors.orange,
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(LocaleHelper.tr('downloadFailed')),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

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
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            LocaleHelper.tr('radiologyImages'),
            style: TextStyle(color: Colors.white, fontSize: res.sp(18)),
          ),
          actions: [
            if (widget.downloadUrl.isNotEmpty)
              _isDownloading
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: res.w(14)),
                      child: SizedBox(
                        width: res.sp(22),
                        height: res.sp(22),
                        child: CircularProgressIndicator(
                          value: _progress > 0 ? _progress : null,
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : IconButton(
                      icon: Icon(Icons.download,
                          color: Colors.white, size: res.sp(22)),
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
                  child:
                      Icon(Icons.broken_image, color: Colors.white54, size: 64),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(res.w(12)),
              child: Text(
                widget.scanDate,
                style: TextStyle(color: Colors.white70, fontSize: res.sp(14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
