import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/cubits/auth/auth_cubit.dart';
import 'package:ehr_app/cubits/auth/auth_state.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/home/patient/patient_main_screen.dart';

class RegisterBasePage extends StatefulWidget {
  final String title;
  final String extraFieldHint;
  final TextEditingController extraController;
  final Widget? extraSection;
  final int extraLength;
  final String extraErrorKey;
  final UserRole role;

  final String Function()? getGender;
  final DateTime? Function()? getBirthDate;
  final String Function()? getSpecialization;

  const RegisterBasePage({
    super.key,
    required this.title,
    required this.extraFieldHint,
    required this.extraController,
    required this.extraLength,
    required this.extraErrorKey,
    required this.role,
    this.extraSection,
    this.getGender,
    this.getBirthDate,
    this.getSpecialization,
  });

  @override
  State<RegisterBasePage> createState() => _RegisterBasePageState();
}

class _RegisterBasePageState extends State<RegisterBasePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  String? emailError;
  String? extraError;
  String? passwordError;

  OverlayEntry? _errorOverlay;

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
        final textDirection = isArabic ? TextDirection.rtl : TextDirection.ltr;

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
                  horizontal: 14,
                  vertical: 12,
                ),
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
                        textAlign: isArabic ? TextAlign.right : TextAlign.left,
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

  InputDecoration fieldDecoration(String hint, Responsive responsive) {
    return InputDecoration(
      hintText: hint,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: responsive.w(14),
        vertical: responsive.h(18),
      ),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(responsive.w(10)),
      ),
    );
  }

  Widget buildField(
    TextEditingController controller,
    String hint, {
    bool isPassword = false,
    String? errorText,
    bool numbersOnly = false,
    required Responsive responsive,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      textAlign: LocaleHelper.getTextAlign(),
      keyboardType: numbersOnly ? TextInputType.number : TextInputType.text,
      inputFormatters: numbersOnly
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(widget.extraLength),
            ]
          : null,
      style: TextStyle(fontSize: responsive.sp(14)),
      decoration: fieldDecoration(
        hint,
        responsive,
      ).copyWith(errorText: errorText),
    );
  }

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  bool isValidPassword(String password) {
    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );
    return regex.hasMatch(password);
  }

  void submit(BuildContext context) async {
    final cubit = context.read<AuthCubit>();

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();
    final extra = widget.extraController.text.trim();

    setState(() {
      emailError = null;
      extraError = null;
      passwordError = null;
    });

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirm.isEmpty ||
        extra.isEmpty) {
      _showTopError(LocaleHelper.tr('completeAllFields'));
      return;
    }

    if (!isValidEmail(email)) {
      setState(() => emailError = LocaleHelper.tr('invalidEmail'));
      return;
    }

    if (extra.length != widget.extraLength) {
      setState(() => extraError = LocaleHelper.tr(widget.extraErrorKey));
      return;
    }

    if (!isValidPassword(password)) {
      setState(() => passwordError = LocaleHelper.tr('weakPassword'));
      return;
    }

    if (password != confirm) {
      _showTopError(LocaleHelper.tr('passwordMismatch'));
      return;
    }

    cubit.rememberMe = true;

    final gender = widget.getGender?.call() ?? 'Male';
    final birthDate = widget.getBirthDate?.call();
    final specialization = widget.getSpecialization?.call() ?? '';

    await cubit.register(
      name: name,
      email: email,
      password: password,
      role: widget.role,
      ssn: widget.role == UserRole.patient ? extra : null,
      medicalLicense: widget.role == UserRole.doctor ? extra : null,
      gender: gender,
      birthDate: birthDate,
      specialization: specialization,
    );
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

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) async {
        if (state is AuthRegisterSuccess) {
          _showTopError(LocaleHelper.tr('registeredSuccessfully'));
          _navigateToMainPage(state.userId, widget.role);
        }

        if (state is AuthDoctorPendingApproval) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text(LocaleHelper.tr('registrationSubmitted')),
              content: Text(LocaleHelper.tr('pendingApprovalMessage')),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.popUntil(context, (r) => r.isFirst),
                  child: Text(LocaleHelper.tr('ok')),
                ),
              ],
            ),
          );
        }

        if (state is AuthError) {
          _showTopError(state.message);
        }
      },
      builder: (context, state) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Scaffold(
            backgroundColor: Colors.grey[50],
            appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent),
            body: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: responsive.w(20),
                  vertical: responsive.h(10),
                ),
                child: Column(
                  children: [
                    SizedBox(height: responsive.h(10)),
                    SizedBox(
                      height: responsive.h(65),
                      child: Image.asset('images/logo.jpeg'),
                    ),
                    SizedBox(height: responsive.h(20)),

                    buildField(
                      nameController,
                      LocaleHelper.tr('name'),
                      responsive: responsive,
                    ),

                    SizedBox(height: responsive.h(12)),

                    buildField(
                      widget.extraController,
                      widget.extraFieldHint,
                      responsive: responsive,
                      numbersOnly: true,
                      errorText: extraError,
                    ),

                    SizedBox(height: responsive.h(12)),

                    buildField(
                      emailController,
                      LocaleHelper.tr('email'),
                      responsive: responsive,
                      errorText: emailError,
                    ),

                    SizedBox(height: responsive.h(12)),

                    PasswordConfirmFields(
                      passwordController: passwordController,
                      confirmController: confirmPasswordController,
                      responsive: responsive,
                      passwordError: passwordError,
                    ),

                    if (widget.extraSection != null) ...[
                      SizedBox(height: responsive.h(12)),
                      widget.extraSection!,
                    ],

                    SizedBox(height: responsive.h(25)),

                    SizedBox(
                      width: double.infinity,
                      height: responsive.h(50),
                      child: ElevatedButton(
                        onPressed: state is AuthLoading
                            ? null
                            : () => submit(context),
                        child: state is AuthLoading
                            ? const CircularProgressIndicator()
                            : Text(LocaleHelper.tr('createAccount')),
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
