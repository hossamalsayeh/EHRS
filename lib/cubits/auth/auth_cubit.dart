import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';
import 'package:ehr_app/core/services/auth/auth_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit({AuthService? authService})
      : _authService = authService ?? AuthService(),
        super(AuthInitial());

  bool rememberMe = false;

  bool _containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  String _formatDoctorName(String name) {
    final trimmed = name.trim();
    final prefix = _containsArabic(trimmed) ? 'د.' : 'DR';
    return '$prefix $trimmed';
  }

  void toggleRememberMe(bool value) {
    rememberMe = value;
    emit(AuthRememberMeChanged(rememberMe));
  }

  static bool isStrongPassword(String password) {
    final regex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&#/-_^]).{8,}$');
    return regex.hasMatch(password);
  }

  static String weakPasswordMessage() {
    return LocaleHelper.tr('weakPassword');
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) return LocaleHelper.tr('error');

    if (data is Map) {
      final error = (data['error'] ?? '').toString().toLowerCase();
      final message = (data['message'] ?? '').toString().toLowerCase();

      if (error.contains('too many') ||
          message.contains('rate limit') ||
          message.contains('too many')) {
        return LocaleHelper.tr('tooManyAttempts');
      }

      if (data['retryAfter'] != null) {
        return LocaleHelper.tr('tooManyAttempts');
      }

      if (message.contains('invalid')) {
        return LocaleHelper.tr('invalidCredentials');
      }

      if (message.contains('not found')) {
        return LocaleHelper.tr('emailNotFoundlogin');
      }

      if (message.contains('incorrect') || message.contains('wrong')) {
        return LocaleHelper.tr('incorrectCurrentPassword');
      }

      // if (message.contains('already') || message.contains('exists')) {
      if (message.contains('already') ||
          message.contains('exists') ||
          message.contains('duplicate') ||
          message.contains('taken')) {
        if (message.contains('license')) {
          return LocaleHelper.tr('licenseAlreadyExists');
        }
        if (message.contains('national') || message.contains('ssn')) {
          return LocaleHelper.tr('ssnAlreadyExists');
        }
        if (message.contains('email')) {
          return LocaleHelper.tr('emailAlreadyExists');
        }
        if (message.contains('account')) {
          return LocaleHelper.tr('accountAlreadyExists');
        }
      }

      if (data['message'] != null) {
        return data['message'].toString();
      }

      if (data['error'] != null) {
        return data['error'].toString();
      }
    }

    return LocaleHelper.tr('error');
  }

  Future<void> login({
    required String email,
    required String password,
    required UserRole role,
  }) async {
    emit(AuthLoading());
    try {
      Map<String, dynamic>? result;

      if (role == UserRole.patient) {
        result = await _authService.loginPatient(
          email: email.trim(),
          password: password.trim(),
          rememberMe: rememberMe,
        );
      } else if (role == UserRole.doctor) {
        result = await _authService.loginDoctor(
          email: email.trim(),
          password: password.trim(),
          rememberMe: rememberMe,
        );
      } else {
        emit(AuthError(LocaleHelper.tr('loginError')));
        return;
      }

      if (result == null) {
        emit(AuthError(LocaleHelper.tr('invalidCredentials')));
        return;
      }

      final token = result['accessToken'] as String;
      final userId = result['user']['userId'].toString();

      await AuthSession.login(
        userId: userId,
        role: role,
        token: token,
        rememberMe: rememberMe,
      );

      emit(AuthLoginSuccess(userId));
    } on DioException catch (e) {
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('LOGIN ERROR: $e');
        return true;
      }());
      emit(AuthError(LocaleHelper.tr('error')));
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? ssn,
    String? medicalLicense,
    String? gender,
    DateTime? birthDate,
    String? specialization,
  }) async {
    emit(AuthLoading());
    try {
      if (role == UserRole.patient) {
        final result = await _authService.registerPatient(
          fullName: name.trim(),
          email: email.trim(),
          password: password.trim(),
          confirmPassword: password.trim(),
          nationalId: ssn!.trim(),
          gender: gender ?? 'Male',
          birthDate: birthDate?.toIso8601String().split('T')[0],
        );

        final token = result!['accessToken'] as String;
        final userId = result['user']['userId'].toString();

        await AuthSession.login(
          userId: userId,
          role: role,
          token: token,
          rememberMe: rememberMe,
        );

        emit(AuthRegisterSuccess(userId));
      } else if (role == UserRole.doctor) {
        await _authService.registerDoctor(
          fullName: _formatDoctorName(name),
          email: email.trim(),
          password: password.trim(),
          confirmPassword: password.trim(),
          medicalLicense: medicalLicense!.trim(),
          specialization: specialization ?? '',
        );

        emit(AuthDoctorPendingApproval());
      }
    } on DioException catch (e) {
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('REGISTER ERROR: $e');
        return true;
      }());
      emit(AuthError(LocaleHelper.tr('error')));
    }
  }

  Future<void> forgotPassword(String email) async {
    emit(AuthLoading());
    try {
      final sent = await _authService.sendResetCode(email: email.trim());

      if (sent) {
        emit(AuthCodeSentSuccess());
      } else {
        emit(AuthError(LocaleHelper.tr('emailNotFound')));
      }
    } on DioException catch (e) {
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('FORGOT PASSWORD ERROR: $e');
        return true;
      }());
      emit(AuthError(LocaleHelper.tr('error')));
    }
  }

  Future<void> verifyCode(String email, String token) async {
    emit(AuthLoading());
    try {
      final verifiedToken = await _authService.verifyResetCode(
        email: email.trim(),
        token: token.trim(),
      );

      if (verifiedToken != null) {
        emit(AuthVerifySuccess(token: verifiedToken));
      } else {
        emit(AuthError(LocaleHelper.tr('invalidCode')));
      }
    } on DioException catch (e) {
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('VERIFY CODE ERROR: $e');
        return true;
      }());
      emit(AuthError(LocaleHelper.tr('error')));
    }
  }

  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    emit(AuthLoading());
    try {
      final success = await _authService.resetPassword(
        email: email.trim(),
        token: token.trim(),
        newPassword: newPassword.trim(),
        confirmPassword: newPassword.trim(),
      );

      if (success) {
        emit(AuthResetPasswordSuccess());
      } else {
        emit(AuthError(LocaleHelper.tr('resetFailed')));
      }
    } on DioException catch (e) {
      assert(() {
        print('RESET PASSWORD DIO ERROR: ${e.response?.statusCode}');
        print('RESET PASSWORD DIO DATA: ${e.response?.data}');
        return true;
      }());
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('RESET PASSWORD ERROR: $e');
        return true;
      }());
      emit(AuthError(LocaleHelper.tr('error')));
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(AuthLoading());
    try {
      await _authService.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmPassword: newPassword,
      );

      emit(AuthChangePasswordSuccess());
    } on DioException catch (e) {
      assert(() {
        // ignore: avoid_print
        print('CHANGE PASSWORD DIO ERROR: ${e.response?.statusCode}');
        // ignore: avoid_print
        print('CHANGE PASSWORD DIO DATA: ${e.response?.data}');
        // ignore: avoid_print
        print('CHANGE PASSWORD DIO TYPE: ${e.type}');
        return true;
      }());
      emit(AuthError(_extractErrorMessage(e.response?.data)));
    } catch (e) {
      assert(() {
        print('CHANGE PASSWORD ERROR: $e');
        return true;
      }());
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    await AuthSession.logout();
    emit(AuthLogout());
  }
}
