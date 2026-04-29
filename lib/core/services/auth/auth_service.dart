
import 'package:dio/dio.dart';
import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/session/auth_session.dart';
 
class AuthService {
  final Dio _dio;
 
  AuthService()
      : _dio = Dio(BaseOptions(
          baseUrl: AppConfig.baseUrl,
          connectTimeout: AppConfig.connectTimeout,
          receiveTimeout: AppConfig.receiveTimeout,
          headers: {'Content-Type': 'application/json'},
        )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await AuthSession.getToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
 
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      logPrint: (o) {
        assert(() {
          // ignore: avoid_print
          print('AUTH DIO: $o');
          return true;
        }());
      },
    ));
  }
 
  Dio get dio => _dio;
 
  Future<Map<String, dynamic>?> loginPatient({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final res = await _dio.post('/PatientAuth/login', data: {
        'email': email,
        'password': password,
        'rememberMe': rememberMe,
      });
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return null;
      rethrow;
    }
  }
 
  Future<Map<String, dynamic>?> loginDoctor({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final res = await _dio.post('/DoctorAuth/login', data: {
        'email': email,
        'password': password,
        'rememberMe': rememberMe,
      });
      return res.data as Map<String, dynamic>;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) return null;
      if (e.response?.statusCode == 403) {
        final msg = e.response?.data['message'] ?? '';
        throw Exception(msg);
      }
      rethrow;
    }
  }
 
  Future<Map<String, dynamic>?> registerPatient({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required String nationalId,
    String gender = 'Male',
    String? birthDate,
  }) async {
    final res = await _dio.post('/PatientAuth/register', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'nationalId': nationalId,
      'gender': gender,
      if (birthDate != null) 'birthDate': birthDate,
    });
    return res.data as Map<String, dynamic>;
  }
 
  Future<void> registerDoctor({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required String medicalLicense,
    String specialization = '',
  }) async {
    await _dio.post('/DoctorAuth/register', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'medicalLicense': medicalLicense,
      'specialization': specialization,
    });
  }
 
  Future<bool> sendResetCode({required String email}) async {
    try {
      final res =
          await _dio.post('/Auth/forgot-password', data: {'email': email});
      final data = res.data;
      if (data == true || data.toString().toLowerCase() == 'true') {
        return true;
      }
      return false;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 400) {
        return false;
      }
      rethrow;
    }
  }
 
  Future<String?> verifyResetCode({
    required String email,
    required String token,
  }) async {
    try {
      final res = await _dio.post('/Auth/verify-reset-code', data: {
        'email': email,
        'token': token,
      });
      final data = res.data;
      if (data == true || data.toString().toLowerCase() == 'true') {
        return token;
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) return null;
      rethrow;
    }
  }
 
  Future<bool> resetPassword({
    required String email,
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final res = await _dio.post('/Auth/reset-password', data: {
        'email': email,
        'token': token,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      });
      // ✅ بعض الـ APIs بترجع 200 بدون body — نعتبرها success
      return res.statusCode != null &&
          res.statusCode! >= 200 &&
          res.statusCode! < 300;
    } on DioException catch (e) {
      // ✅ بنرمي الـ error مش بنابلعه عشان الـ cubit يعالجه
      if (e.response?.statusCode == 400) return false;
      rethrow;
    }
  }
 
  // ✅ الـ fix الرئيسي: إضافة try/catch صح + rethrow عشان الـ cubit يشوف الـ error
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final res = await _dio.post('/Auth/change-password', data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      });
      if (res.statusCode == null ||
          res.statusCode! < 200 ||
          res.statusCode! >= 300) {
        throw Exception('Change password failed: status ${res.statusCode}');
      }
    } on DioException {
      rethrow; 
    }
  }
}
 
