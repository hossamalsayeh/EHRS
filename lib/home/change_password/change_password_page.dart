
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  String? _userId;
  UserRole? _role;

  String? passwordError;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final memoryUserId = AuthSession.memoryUserId;
    final memoryUserRole = AuthSession.memoryUserRole;

    if (memoryUserId != null && memoryUserRole != null) {
      setState(() {
        _userId = memoryUserId;
        _role = memoryUserRole;
      });
      return;
    }

    final savedUser = await AuthSession.getSavedUser();
    if (savedUser != null) {
      setState(() {
        _userId = savedUser['id'];
        _role = UserRole.values.firstWhere((r) => r.name == savedUser['role']);
      });
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  bool isValidPassword(String password) {
    final regex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$');
    return regex.hasMatch(password);
  }

  Future<void> _changePassword() async {
    final password = passwordController.text.trim();
    final confirm = confirmController.text.trim();

    setState(() => passwordError = null);

    if (_userId == null || _role == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('error'))),
      );
      return;
    }

    if (password.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
      );
      return;
    }

    if (!isValidPassword(password)) {
      setState(() {
        passwordError = LocaleHelper.tr('weakPassword');
      });
      return;
    }

    if (password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
      );
      return;
    }

    if (_role == UserRole.patient) {
      FakePatientsService.updatePatient(
        _userId!,
        {'password': password},
      );
    } else if (_role == UserRole.doctor) {
      FakeDoctorsService.updateDoctor(
        _userId!,
        {'password': password},
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocaleHelper.tr('passwordChanged'))),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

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
                  margin: EdgeInsets.symmetric(horizontal: responsive.w(80)),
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
                PasswordConfirmFields(
                  passwordController: passwordController,
                  confirmController: confirmController,
                  responsive: responsive,
                  passwordError: passwordError,
                ),
                SizedBox(height: responsive.h(20)),
                SizedBox(
                  width: double.infinity,
                  height: responsive.sp(45),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(responsive.w(25)),
                      ),
                    ),
                    onPressed: _changePassword,
                    child: Text(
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
  }
}













