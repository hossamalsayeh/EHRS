
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/admin/admin_home_page.dart';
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

  bool rememberMe = false;
  bool isPasswordVisible = false;

  void login() async {
    String email = emailController.text.trim();
    String pass = passwordController.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      showMessage(LocaleHelper.tr('completeFields'));
      return;
    }

    /// ✅ now returns String? userId instead of Map
    final String? userId =
        await AuthSession.validateUser(email, pass, widget.role);

    if (userId != null) {
      await AuthSession.login(
        userId: userId,
        role: widget.role,
        rememberMe: rememberMe,
      );

      _navigateToMainPage(userId, widget.role);
    } else {
      showMessage(LocaleHelper.tr('loginError'));
    }
  }

  void _navigateToMainPage(String userId, UserRole role) {
    Widget page;

    switch (role) {
      case UserRole.admin:
        page = AdminHomePage();
        break;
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

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = LocaleHelper.currentLanguage == 'ar';
    final responsive = Responsive(context);

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        children: [
          SizedBox(height: responsive.h(16)),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
            child: buildField(
              controller: emailController,
              hint: LocaleHelper.tr('email'),
              icon: Icons.email_outlined,
              responsive: responsive,
            ),
          ),

          SizedBox(height: responsive.h(20)),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
            child: buildField(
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
                  value: rememberMe,
                  onChanged: (v) => setState(() => rememberMe = v ?? false),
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
                    borderRadius: BorderRadius.circular(responsive.w(30)),
                  ),
                  padding: EdgeInsets.zero,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                ),
                onPressed: login,
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
                    ),
                    borderRadius: BorderRadius.circular(responsive.w(30)),
                  ),
                  child: Center(
                    child: Text(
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
                  builder: (_) => ForgotPasswordPage(role: widget.role),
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
              padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
              child: SizedBox(
                width: double.infinity,
                height: responsive.sp(45),
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xff2F80ED)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(responsive.w(30)),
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
                      color: const Color(0xff2F80ED),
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
  }

  Widget buildField({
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















// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/admin/admin_home_page.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/pages/reset_password/forgot_password_page.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class LoginBasePage extends StatefulWidget {
//   final String title;
//   final IconData icon;
//   final UserRole role;
//   final Widget registernextpage;
//   final bool hideAppBar;

//   const LoginBasePage({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.role,
//     required this.registernextpage,
//     this.hideAppBar = false,
//   });

//   @override
//   State<LoginBasePage> createState() => _LoginBasePageState();
// }

// class _LoginBasePageState extends State<LoginBasePage> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   bool rememberMe = false;
//   bool isPasswordVisible = false;

//   void login() async {
//     String email = emailController.text.trim();
//     String pass = passwordController.text.trim();

//     if (email.isEmpty || pass.isEmpty) {
//       showMessage(LocaleHelper.tr('completeFields'));
//       return;
//     }

//     final user = await AuthSession.validateUser(email, pass, widget.role);

//     if (user != null) {
//       await AuthSession.login(
//         userId: user['id']!,
//         role: widget.role,
//         rememberMe: rememberMe,
//       );
//       _navigateToMainPage(user['id']!, widget.role);
//     } else {
//       showMessage(LocaleHelper.tr('loginError'));
//     }
//   }

//   void _navigateToMainPage(String userId, UserRole role) {
//     Widget page;

//     switch (role) {
//       case UserRole.admin:
//         page = AdminHomePage();
//         break;
//       case UserRole.patient:
//         page = PatientMainScreen(patientId: userId);
//         break;
//       case UserRole.doctor:
//         page = DoctorMainScreen(doctorId: userId);
//         break;
//     }

//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => page),
//       (route) => false,
//     );
//   }

//   void showMessage(String text) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(text)),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: Column(
//         children: [
//           SizedBox(height: responsive.h(16)),

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//             child: buildField(
//               controller: emailController,
//               hint: LocaleHelper.tr('email'),
//               icon: Icons.email_outlined,
//               responsive: responsive,
//             ),
//           ),

//           SizedBox(height: responsive.h(20)),

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//             child: buildField(
//               controller: passwordController,
//               hint: LocaleHelper.tr('password'),
//               icon: Icons.lock_outline,
//               isPassword: true,
//               responsive: responsive,
//             ),
//           ),

//           SizedBox(height: responsive.h(10)),

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//             child: Row(
//               children: [
//                 Checkbox(
//                   value: rememberMe,
//                   onChanged: (v) => setState(() => rememberMe = v ?? false),
//                 ),
//                 Text(
//                   LocaleHelper.tr('rememberMe'),
//                   style: TextStyle(fontSize: responsive.sp(12)),
//                 ),
//               ],
//             ),
//           ),

//           SizedBox(height: responsive.h(20)),



//           Padding(
//   padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//   child: SizedBox(
//     width: double.infinity,
//     height: responsive.sp(45),
//     child: ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(responsive.w(30)),
//         ),
//         padding: EdgeInsets.zero,
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//       ),
//       onPressed: login,
//       child: Ink(
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
//           ),
//           borderRadius: BorderRadius.circular(responsive.w(30)),
//         ),
//         child: Center(
//           child: Text(
//             LocaleHelper.tr('login'),
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: responsive.sp(16),
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     ),
//   ),
// ),

    

//           SizedBox(height: responsive.h(15)),

//           TextButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ForgotPasswordPage(role: widget.role),
//                 ),
//               );
//             },
//             child: Text(
//               LocaleHelper.tr('forgotPassword'),
//               style: TextStyle(
//                 fontSize: responsive.sp(12),
//                 color: Colors.black54,
//               ),
//             ),
//           ),

//           SizedBox(height: responsive.h(50)),

//           Padding(
//             padding: const EdgeInsets.only(bottom: 50),
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: responsive.sp(45),
//                 child: OutlinedButton(
//                   style: OutlinedButton.styleFrom(
//                     side: const BorderSide(color: Color(0xff2F80ED)),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(responsive.w(30)),
//                     ),
//                   ),
//                   onPressed: () => Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (_) => widget.registernextpage),
//                   ),
//                   child: Text(
//                     LocaleHelper.tr('createNewAccount'),
//                     style: TextStyle(
//                       color: const Color(0xff2F80ED),
//                       fontSize: responsive.sp(14),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     bool isPassword = false,
//     required Responsive responsive,
//   }) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';

//     return TextField(
//       controller: controller,
//       obscureText: isPassword ? !isPasswordVisible : false,
//       textAlign: isArabic ? TextAlign.right : TextAlign.left,
//       style: TextStyle(fontSize: responsive.sp(16)),
//       decoration: InputDecoration(
//         hintText: hint,
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding: EdgeInsets.symmetric(
//           vertical: responsive.h(16),
//           horizontal: responsive.w(15),
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(responsive.w(20)),
//         ),
//         prefixIcon: Icon(icon, size: responsive.sp(24)),
//         suffixIcon: isPassword
//             ? IconButton(
//                 icon: Icon(
//                   isPasswordVisible
//                       ? CupertinoIcons.eye
//                       : CupertinoIcons.eye_slash,
//                   size: responsive.sp(24),
//                 ),
//                 onPressed: () => setState(
//                     () => isPasswordVisible = !isPasswordVisible),
//               )
//             : null,
//       ),
//     );
//   }
// }





















// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/admin/admin_home_page.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/home/patient/patient_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/pages/reset_password/forgot_password_page.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// class LoginBasePage extends StatefulWidget {
//   final String title;
//   final IconData icon;
//   final UserRole role;
//   final Widget registernextpage;
//   final bool hideAppBar;

//   const LoginBasePage({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.role,
//     required this.registernextpage,
//     this.hideAppBar = false,
//   });

//   @override
//   State<LoginBasePage> createState() => _LoginBasePageState();
// }

// class _LoginBasePageState extends State<LoginBasePage> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   bool rememberMe = false;
//   bool isPasswordVisible = false;

//   void login() async {
//     String email = emailController.text.trim();
//     String pass = passwordController.text.trim();

//     if (email.isEmpty || pass.isEmpty) {
//       showMessage(LocaleHelper.tr('completeFields'));
//       return;
//     }

//     final user = await AuthSession.validateUser(email, pass, widget.role);

//     if (user != null) {
//       await AuthSession.login(
//         userId: user['id']!,
//         role: widget.role,
//         rememberMe: rememberMe,
//       );
//       _navigateToMainPage(user['id']!, widget.role);
//     } else {
//       showMessage(LocaleHelper.tr('loginError'));
//     }
//   }

//   void _navigateToMainPage(String userId, UserRole role) {
//     Widget page;
//     switch (role) {
//       case UserRole.admin:
//         page = AdminHomePage();
//         break;
//       case UserRole.patient:
//         page = PatientMainScreen(patientId: userId);
//         break;
//       case UserRole.doctor:
//         page = DoctorMainScreen(doctorId: userId);
//         break;
//     }

//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => page),
//       (route) => false,
//     );
//   }

//   void showMessage(String text) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final responsive = Responsive(context);

//     Widget content = SingleChildScrollView(
//       padding: EdgeInsets.symmetric(horizontal: responsive.w(25)),
//       child: Column(
//         children: [
//           SizedBox(height: responsive.h(16)),

//           buildField(
//             controller: emailController,
//             hint: LocaleHelper.tr('email'),
//             icon: Icons.email_outlined,
//             responsive: responsive,
//           ),

//           SizedBox(height: responsive.h(20)),

//           buildField(
//             controller: passwordController,
//             hint: LocaleHelper.tr('password'),
//             icon: Icons.lock_outline,
//             isPassword: true,
//             responsive: responsive,
//           ),

//           SizedBox(height: responsive.h(10)),

//           Row(
//             children: [
//               Checkbox(
//                 value: rememberMe,
//                 onChanged: (v) => setState(() => rememberMe = v ?? false),
//               ),
//               Text(
//                 LocaleHelper.tr('rememberMe'),
//                 style: TextStyle(fontSize: responsive.sp(12)),
//               ),
//             ],
//           ),

//           SizedBox(height: responsive.h(20)),

//           SizedBox(
//             width: double.infinity,
//             height: responsive.sp(45),
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(responsive.w(30))),
//                 padding: EdgeInsets.zero,
//               ),
//               onPressed: login,
//               child: Ink(
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xff2F80ED), Color(0xff56CCF2)],
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(responsive.w(30))),
//                 ),
//                 child: Center(
//                   child: Text(
//                     LocaleHelper.tr('login'),
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: responsive.sp(16),
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           SizedBox(height: responsive.h(15)),

//           TextButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => ForgotPasswordPage(role: widget.role),
//                 ),
//               );
//             },
//             child: Text(
//               LocaleHelper.tr('forgotPassword'),
//               style: TextStyle(
//                   fontSize: responsive.sp(12), color: Colors.black54),
//             ),
//           ),

//           SizedBox(height: responsive.h(60)),

//           Padding(
//             padding: const EdgeInsets.only(bottom:  50.0),
//             child: SizedBox(
//               width: double.infinity,
//               height: responsive.sp(45),
//               child: OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   side: const BorderSide(color: Color(0xff2F80ED)),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(responsive.w(30))),
//                 ),
//                 onPressed: () => Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => widget.registernextpage)),
//                 child: Text(
//                   LocaleHelper.tr('createNewAccount'),
//                   style: TextStyle(
//                       color: const Color(0xff2F80ED),
//                       fontSize: responsive.sp(14),
//                       fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );

//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: widget.hideAppBar
//           ? null
//           : AppBar(
//               backgroundColor: const Color(0xffF5F6FA),
//               elevation: 0,
//             ),
//       body: Directionality(
//         textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//         child: content,
//       ),
//     );
//   }

//   Widget buildField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     bool isPassword = false,
//     required Responsive responsive,
//   }) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';

//     return TextField(
//       controller: controller,
//       obscureText: isPassword ? !isPasswordVisible : false,
//       textAlign: isArabic ? TextAlign.right : TextAlign.left,
//       style: TextStyle(fontSize: responsive.sp(16)),
//       decoration: InputDecoration(
//         hintText: hint,
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding: EdgeInsets.symmetric(
//           vertical: responsive.h(16),
//           horizontal: responsive.w(15),
//         ),
//         border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(responsive.w(20))),
//         prefixIcon: Icon(icon, size: responsive.sp(24)),
//         suffixIcon: isPassword
//             ? IconButton(
//                 icon: Icon(
//                   isPasswordVisible ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
//                   size: responsive.sp(24),
//                 ),
//                 onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
//               )
//             : null,
//       ),
//     );
//   }
// }















