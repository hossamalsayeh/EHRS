
abstract class AuthState {}
 
class AuthInitial extends AuthState {}
 
class AuthLoading extends AuthState {}
 
class AuthRememberMeChanged extends AuthState {
  final bool rememberMe;
  AuthRememberMeChanged(this.rememberMe);
}
 
class AuthLoginSuccess extends AuthState {
  final String userId;
  AuthLoginSuccess(this.userId);
}
 
class AuthRegisterSuccess extends AuthState {
  final String userId;
  AuthRegisterSuccess(this.userId);
}
 
class AuthDoctorPendingApproval extends AuthState {}
 
class AuthCodeSentSuccess extends AuthState {}
 
class AuthVerifySuccess extends AuthState {
  final String token;
  AuthVerifySuccess({required this.token});
}
 
class AuthResetPasswordSuccess extends AuthState {}
 
class AuthChangePasswordSuccess extends AuthState {}
 
class AuthLogout extends AuthState {}
 
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

