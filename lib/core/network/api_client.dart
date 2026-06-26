import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/navigation/navigator_key.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/first_screen.dart';

class ApiClient {
  static const String baseUrl = AppConfig.baseUrl;
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static bool _initialized = false;
  static bool _isHandling401 = false;

  static void init() {
    if (_initialized) return;
    _initialized = true;

    _dio.interceptors.clear();

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        logPrint: (o) => print('DIO: $o'),
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('jwt_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          print('🚀 REQUEST: ${options.method} ${options.uri}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print('✅ RESPONSE: ${response.statusCode}');
          handler.next(response);
        },
        onError: (error, handler) async {
          print('❌ ERROR TYPE: ${error.type}');
          print('❌ ERROR MESSAGE: ${error.message}');
          print('❌ ERROR RESPONSE: ${error.response}');

          if (error.response?.statusCode == 401) {
            await _handleUnauthorized();
          }

          handler.next(error);
        },
      ),
    );
  }

  static Future<void> _handleUnauthorized() async {
    if (_isHandling401) return;
    _isHandling401 = true;

    await AuthSession.logout();

    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const FirstScreen()),
      (route) => false,
    );

    _isHandling401 = false;
  }

  static Dio get instance {
    init();
    return _dio;
  }
}
















// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:ehr_app/core/config/app_config.dart';

// class ApiClient {
// static const String baseUrl = AppConfig.baseUrl;
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: baseUrl,
//       connectTimeout: const Duration(seconds: 15),
//       receiveTimeout: const Duration(seconds: 15),
//       sendTimeout: const Duration(seconds: 15),
//       headers: {'Content-Type': 'application/json'},
//     ),
//   );

//   static bool _initialized = false;

//   static void init() {
//     if (_initialized) return;
//     _initialized = true;

//     _dio.interceptors.clear();

//     _dio.interceptors.add(
//       LogInterceptor(
//         requestBody: true,
//         responseBody: true,
//         responseHeader: false,
//         error: true,
//         logPrint: (o) => print('DIO: $o'),
//       ),
//     );

//     _dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final prefs = await SharedPreferences.getInstance();
//           final token = prefs.getString('jwt_token');

//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }

//           print('🚀 REQUEST: ${options.method} ${options.uri}');
//           handler.next(options);
//         },
//         onResponse: (response, handler) {
//           print('✅ RESPONSE: ${response.statusCode}');
//           handler.next(response);
//         },
//         onError: (error, handler) {
//           print('❌ ERROR TYPE: ${error.type}');
//           print('❌ ERROR MESSAGE: ${error.message}');
//           print('❌ ERROR RESPONSE: ${error.response}');
//           handler.next(error);
//         },
//       ),
//     );
//   }

//   static Dio get instance {
//     init();
//     return _dio;
//   }
// }

















// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ApiClient {
// static const String baseUrl = 'http://192.168.1.9:5175/api';
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: baseUrl,
//       connectTimeout: const Duration(seconds: 15),
//       receiveTimeout: const Duration(seconds: 15),
//       sendTimeout: const Duration(seconds: 15),
//       headers: {'Content-Type': 'application/json'},
//     ),
//   );

//   static bool _initialized = false;

//   static void init() {
//     if (_initialized) return;
//     _initialized = true;

//     _dio.interceptors.clear();

//     _dio.interceptors.add(
//       LogInterceptor(
//         requestBody: true,
//         responseBody: true,
//         responseHeader: false,
//         error: true,
//         logPrint: (o) => print('DIO: $o'),
//       ),
//     );

//     _dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final prefs = await SharedPreferences.getInstance();
//           final token = prefs.getString('jwt_token');

//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }

//           print('🚀 REQUEST: ${options.method} ${options.uri}');
//           handler.next(options);
//         },
//         onResponse: (response, handler) {
//           print('✅ RESPONSE: ${response.statusCode}');
//           handler.next(response);
//         },
//         onError: (error, handler) {
//           print('❌ ERROR TYPE: ${error.type}');
//           print('❌ ERROR MESSAGE: ${error.message}');
//           print('❌ ERROR RESPONSE: ${error.response}');
//           handler.next(error);
//         },
//       ),
//     );
//   }

//   static Dio get instance {
//     init();
//     return _dio;
//   }
// }

