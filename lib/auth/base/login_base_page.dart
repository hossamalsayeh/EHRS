
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/cubits/auth/auth_cubit.dart';
import 'package:ehr_app/cubits/auth/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/home/patient/patient_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/pages/reset_password/forgot_password_page.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
 
class LoginBasePage extends StatefulWidget {
  final String title;
  final IconData icon;
  final UserRole role;
  final Widget registernextpage;
  final bool hideAppBar;
 
  const LoginBasePage({
    super.key,
    required this.title,
    required this.icon,
    required this.role,
    required this.registernextpage,
    this.hideAppBar = false,
  });
 
  @override
  State<LoginBasePage> createState() => _LoginBasePageState();
}
 
class _LoginBasePageState extends State<LoginBasePage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
 
  bool isPasswordVisible = false;
 
  late final AuthCubit _authCubit;
 
  @override
  void initState() {
    super.initState();
    _authCubit = AuthCubit();
  }
 
  @override
  void dispose() {
    _authCubit.close();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
 
  


  void _navigateToMainPage(String userId, UserRole role) {
  Widget page;
  switch (role) {
    case UserRole.patient:
      page = PatientMainScreen(patientId: userId);
      break;
    case UserRole.doctor:
      page = DoctorMainScreen(doctorId: userId);
      break;
  }
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => page),
    (route) => false,
  );
}



 
  OverlayEntry? _overlay;
 
  void showMessage(String text) {
    _overlay?.remove();
 
    _overlay = OverlayEntry(
      builder: (context) {
        final isArabic = LocaleHelper.currentLanguage == 'ar';
        final textDirection =
            isArabic ? TextDirection.rtl : TextDirection.ltr;
 
        return Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          left: 16,
          right: 16,
          child: Directionality(
            textDirection: textDirection,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  textDirection: textDirection,
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Color(0xffFF4D4F),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        textAlign: isArabic
                            ? TextAlign.right
                            : TextAlign.left,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
 
    Overlay.of(context).insert(_overlay!);
 
    Future.delayed(const Duration(seconds: 3), () {
      _overlay?.remove();
      _overlay = null;
    });
  }
 
  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';
    final responsive = Responsive(context);
 
    return BlocProvider.value(
      value: _authCubit,
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoginSuccess) {
            _navigateToMainPage(state.userId, widget.role);
          }
          if (state is AuthError) {
            showMessage(state.message);
          }
        },
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();
 
          return Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: responsive.h(16)),
 
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
                  child: _buildField(
                    controller: emailController,
                    hint: LocaleHelper.tr('email'),
                    icon: Icons.email_outlined,
                    responsive: responsive,
                  ),
                ),
 
                SizedBox(height: responsive.h(20)),
 
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
                  child: _buildField(
                    controller: passwordController,
                    hint: LocaleHelper.tr('password'),
                    icon: Icons.lock_outline,
                    isPassword: true,
                    responsive: responsive,
                  ),
                ),
 
                SizedBox(height: responsive.h(10)),
 
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
                  child: Row(
                    children: [
                      Checkbox(
                        value: cubit.rememberMe,
                        onChanged: (v) => cubit.toggleRememberMe(v ?? false),
                      ),
                      Text(
                        LocaleHelper.tr('rememberMe'),
                        style: TextStyle(fontSize: responsive.sp(12)),
                      ),
                    ],
                  ),
                ),
 
                SizedBox(height: responsive.h(20)),
 
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
                  child: SizedBox(
                    width: double.infinity,
                    height: responsive.sp(45),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(responsive.w(30)),
                        ),
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        backgroundColor: Colors.transparent,
                      ),
                      onPressed: state is AuthLoading
                          ? null
                          : () {
                              if (emailController.text.isEmpty ||
                                  passwordController.text.isEmpty) {
                                showMessage(
                                    LocaleHelper.tr('completeFields'));
                                return;
                              }
                              cubit.login(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                                role: widget.role,
                              );
                            },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppTheme.primaryColor, AppTheme.primaryColor],
                          ),
                          borderRadius:
                              BorderRadius.circular(responsive.w(30)),
                        ),
                        child: Center(
                          child: state is AuthLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : Text(
                                  LocaleHelper.tr('login'),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: responsive.sp(16),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
 
                SizedBox(height: responsive.h(15)),
 
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider.value(
                          value: _authCubit,
                          child: const ForgotPasswordPage(),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    LocaleHelper.tr('forgotPassword'),
                    style: TextStyle(
                      fontSize: responsive.sp(12),
                      color: Colors.black54,
                    ),
                  ),
                ),
 
                SizedBox(height: responsive.h(50)),
 
                Padding(
                  padding: const EdgeInsets.only(bottom: 50),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: responsive.w(25)),
                    child: SizedBox(
                      width: double.infinity,
                      height: responsive.sp(45),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppTheme.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(responsive.w(30)),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => widget.registernextpage,
                          ),
                        ),
                        child: Text(
                          LocaleHelper.tr('createNewAccount'),
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: responsive.sp(14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
 
  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    required Responsive responsive,
  }) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';
 
    return TextField(
      controller: controller,
      obscureText: isPassword ? !isPasswordVisible : false,
      textAlign: isArabic ? TextAlign.right : TextAlign.left,
      style: TextStyle(fontSize: responsive.sp(16)),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(
          vertical: responsive.h(16),
          horizontal: responsive.w(15),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(responsive.w(20)),
        ),
        prefixIcon: Icon(icon, size: responsive.sp(24)),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isPasswordVisible
                      ? CupertinoIcons.eye
                      : CupertinoIcons.eye_slash,
                  size: responsive.sp(24),
                ),
                onPressed: () =>
                    setState(() => isPasswordVisible = !isPasswordVisible),
              )
            : null,
      ),
    );
  }
}



