
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/cubits/auth/auth_cubit.dart';
import 'package:ehr_app/cubits/auth/auth_state.dart';
 
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});
 
  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}
 
class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
 
  bool _hideCurrentPassword = true;
 
  String? _passwordError;
 
  OverlayEntry? _errorOverlay;
 
  @override
  void dispose() {
    currentPasswordController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    _removeError();
    super.dispose();
  }
 
  void _removeError() {
    _errorOverlay?.remove();
    _errorOverlay = null;
  }
 
  void _showTopMessage(String text, {bool isError = true}) {
    _removeError();
    final overlay = Overlay.of(context);
    _errorOverlay = OverlayEntry(
      builder: (ctx) {
        final isArabic = LocaleHelper.currentLanguage == 'ar';
        final dir = isArabic ? TextDirection.rtl : TextDirection.ltr;
        return Positioned(
          top: MediaQuery.of(ctx).padding.top + 12,
          left: 16,
          right: 16,
          child: Directionality(
            textDirection: dir,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1C1C1E),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  textDirection: dir,
                  children: [
                    Icon(
                      isError
                          ? Icons.error_outline
                          : Icons.check_circle_outline,
                      color:
                          isError ? const Color(0xffFF4D4F) : Colors.green,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        textAlign:
                            isArabic ? TextAlign.right : TextAlign.left,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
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
    overlay.insert(_errorOverlay!);
    Future.delayed(const Duration(seconds: 3), _removeError);
  }
 
  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    final bool isArabic = LocaleHelper.currentLanguage == 'ar';
 
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthChangePasswordSuccess) {
          _showTopMessage(LocaleHelper.tr('passwordChanged'), isError: false);
          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pop(context);
          });
        }
        if (state is AuthError) {
          _showTopMessage(state.message);
        }
      },
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();
 
        return Scaffold(
          appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
          backgroundColor: Colors.grey[50],
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(responsive.w(25)),
              child: Directionality(
                textDirection: LocaleHelper.isRTL()
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: Column(
                  children: [
                    SizedBox(height: responsive.h(5)),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(
                          horizontal: responsive.w(80)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(responsive.w(25)),
                          topRight: Radius.circular(responsive.w(25)),
                        ),
                        child: Image.asset(
                          'images/logo.jpeg',
                          fit: BoxFit.cover,
                          height: responsive.sp(90),
                        ),
                      ),
                    ),
                    SizedBox(height: responsive.sp(30)),
                    Text(
                      LocaleHelper.tr('changePassword'),
                      style: TextStyle(
                        fontSize: responsive.sp(18),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: responsive.h(20)),
 
                    TextField(
                      controller: currentPasswordController,
                      obscureText: _hideCurrentPassword,
                      textAlign: isArabic ? TextAlign.right : TextAlign.left,
                      style: TextStyle(fontSize: responsive.sp(14)),
                      decoration: InputDecoration(
                        hintText: LocaleHelper.tr('currentPassword'),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: responsive.w(14),
                          vertical: responsive.h(18),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(responsive.w(10)),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _hideCurrentPassword
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                            size: responsive.sp(20),
                          ),
                          onPressed: () => setState(() =>
                              _hideCurrentPassword = !_hideCurrentPassword),
                        ),
                      ),
                    ),
 
                    SizedBox(height: responsive.h(12)),
 
                    PasswordConfirmFields(
                      passwordController: passwordController,
                      confirmController: confirmController,
                      responsive: responsive,
                      passwordError: _passwordError,
                    ),
 
                    SizedBox(height: responsive.h(20)),
                    SizedBox(
                      width: double.infinity,
                      height: responsive.sp(45),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(responsive.w(25)),
                          ),
                        ),
                        onPressed: state is AuthLoading
                            ? null
                            : () {
                                final current =
                                    currentPasswordController.text.trim();
                                final password =
                                    passwordController.text.trim();
                                final confirm =
                                    confirmController.text.trim();
 
                                setState(() => _passwordError = null);
 
                                if (current.isEmpty ||
                                    password.isEmpty ||
                                    confirm.isEmpty) {
                                  _showTopMessage(
                                      LocaleHelper.tr('completeAllFields'));
                                  return;
                                }
 
                                if (!AuthCubit.isStrongPassword(password)) {
                                  setState(() => _passwordError =
                                      LocaleHelper.tr('weakPasswordHint'));
                                  return;
                                }
 
                                if (password != confirm) {
                                  _showTopMessage(
                                      LocaleHelper.tr('passwordMismatch'));
                                  return;
                                }
 
                                cubit.changePassword(
                                  currentPassword: current,
                                  newPassword: password,
                                );
                              },
                        child: state is AuthLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : Text(
                                LocaleHelper.tr('changePassword'),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: responsive.sp(14),
                                ),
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
  }
}


