import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class FileDownloader {
  static const String _baseUrl = 'http://192.168.1.17:5175';

  static Future<String?> downloadFile({
    required String url,
    required String fileName,
    void Function(int received, int total)? onProgress,
  }) async {
    try {
      final dio = Dio();

      final dir = await getApplicationDocumentsDirectory();
      final savePath = '${dir.path}/$fileName';

      final fullUrl = url.startsWith('http')
          ? url
          : '$_baseUrl$url';

      await dio.download(
        fullUrl,
        savePath,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
        ),
        onReceiveProgress: onProgress,
      );

      print("✅ File saved at: $savePath");
      return savePath;
    } catch (e) {
      print("❌ Download error: $e");
      return null;
    }
  }
}