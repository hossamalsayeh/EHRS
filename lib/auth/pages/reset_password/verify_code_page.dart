
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/cubits/auth/auth_cubit.dart';
import 'package:ehr_app/cubits/auth/auth_state.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'reset_password_page.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 
class VerifyCodePage extends StatefulWidget {
  final String email;
 
  const VerifyCodePage({super.key, required this.email});
 
  @override
  State<VerifyCodePage> createState() => _VerifyCodePageState();
}
 
class _VerifyCodePageState extends State<VerifyCodePage> {
  late TextEditingController codeController;
 
  OverlayEntry? _errorOverlay;
 
  @override
  void initState() {
    super.initState();
    codeController = TextEditingController();
    if (widget.email.isEmpty) {
      Future.microtask(() => Navigator.pop(context));
    }
  }
 
  @override
  void dispose() {
    codeController.dispose();
    _removeError();
    super.dispose();
  }
 
  void _removeError() {
    _errorOverlay?.remove();
    _errorOverlay = null;
  }
 
  void _showTopError(String text) {
    _removeError();
 
    final overlay = Overlay.of(context);
 
    _errorOverlay = OverlayEntry(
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
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1C1C1E),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: Row(
                  textDirection: textDirection,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Color(0xffFF4D4F),
                      size: 22,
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
 
    Future.delayed(const Duration(seconds: 3), () {
      _removeError();
    });
  }
 
  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
 
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthVerifySuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<AuthCubit>(),
                child: ResetPasswordPage(
                  email: widget.email,
                  token: state.token,
                ),
              ),
            ),
          );
        }
 
        if (state is AuthError) {
          _showTopError(state.message);
        }
      },
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();
 
        return Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(responsive.w(25)),
              child: Directionality(
                textDirection: LocaleHelper.currentLanguage == 'ar'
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
                      LocaleHelper.tr('verifyCode'),
                      style: TextStyle(
                        fontSize: responsive.sp(18),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
 
                    SizedBox(height: responsive.h(20)),
 
                    TextField(
                      controller: codeController,
                      keyboardType: TextInputType.number,
                      textAlign: LocaleHelper.currentLanguage == 'ar'
                          ? TextAlign.right
                          : TextAlign.left,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: LocaleHelper.tr('verifyCode'),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: responsive.w(14),
                          vertical: responsive.h(18),
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(responsive.w(15)),
                        ),
                      ),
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
                                final code = codeController.text.trim();
 
                                if (code.isEmpty) {
                                  _showTopError(
                                      LocaleHelper.tr('enterCode'));
                                  return;
                                }
 
                                cubit.verifyCode(widget.email, code);
                              },
                        child: state is AuthLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : Text(
                                LocaleHelper.tr('verify'),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: responsive.sp(18),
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




