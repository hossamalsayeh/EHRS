
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
import 'package:flutter/services.dart';

class RegisterBasePage extends StatefulWidget {
  final String title;
  final String extraFieldHint;
  final TextEditingController extraController;
  final Widget? extraSection;
  final int extraLength;
  final String extraErrorKey;

  final Future<void> Function({
    required String name,
    required String email,
    required String password,
    required String extra,
  }) onSubmit;

  const RegisterBasePage({
    super.key,
    required this.title,
    required this.extraFieldHint,
    required this.extraController,
    required this.extraLength,
    required this.extraErrorKey,
    required this.onSubmit,
    this.extraSection,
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

  bool isLoading = false;

  String? emailError;
  String? extraError;
  String? passwordError;

  InputDecoration fieldDecoration(String hint, Responsive responsive) {
    return InputDecoration(
      hintText: hint,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
          horizontal: responsive.w(14), vertical: responsive.h(18)),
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
      decoration: fieldDecoration(hint, responsive).copyWith(
        errorText: errorText,
      ),
    );
  }

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  bool isValidPassword(String password) {
    final regex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$');
    return regex.hasMatch(password);
  }

  Future<void> submit() async {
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
      );
      return;
    }

    if (!isValidEmail(email)) {
      setState(() {
        emailError = LocaleHelper.tr('invalidEmail');
      });
      return;
    }

    if (extra.length != widget.extraLength) {
      setState(() {
        extraError = LocaleHelper.tr(widget.extraErrorKey);
      });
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

    setState(() => isLoading = true);

    await widget.onSubmit(
      name: name,
      email: email,
      password: password,
      extra: extra,
    );

    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
                horizontal: responsive.w(20), vertical: responsive.h(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: responsive.h(10)),
                SizedBox(
                  height: responsive.h(65),
                  child: Image.asset('images/logo.jpeg', fit: BoxFit.contain),
                ),
                SizedBox(height: responsive.h(10)),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: responsive.sp(18),
                    fontWeight: FontWeight.bold,
                  ),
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
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(responsive.w(12)),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: responsive.h(18),
                            width: responsive.h(18),
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            LocaleHelper.tr('createAccount'),
                            style: TextStyle(
                                fontSize: responsive.sp(14),
                                color: Colors.white),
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

















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
// import 'package:flutter/services.dart';

// class RegisterBasePage extends StatefulWidget {
//   final String title;
//   final String extraFieldHint;
//   final TextEditingController extraController;
//   final Widget? extraSection;
//   final int extraLength;
//   final String extraErrorKey;

//   final Future<void> Function({
//     required String name,
//     required String email,
//     required String password,
//     required String extra,
//   }) onSubmit;

//   const RegisterBasePage({
//     super.key,
//     required this.title,
//     required this.extraFieldHint,
//     required this.extraController,
//     required this.extraLength,
//     required this.extraErrorKey,
//     required this.onSubmit,
//     this.extraSection,
//   });

//   @override
//   State<RegisterBasePage> createState() => _RegisterBasePageState();
// }

// class _RegisterBasePageState extends State<RegisterBasePage> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController =
//       TextEditingController();

//   bool isLoading = false;

//   String? emailError;
//   String? extraError;
//   String? passwordError;

//   InputDecoration fieldDecoration(String hint, Responsive responsive) {
//     return InputDecoration(
//       hintText: hint,
//       isDense: true,
//       contentPadding: EdgeInsets.symmetric(
//           horizontal: responsive.w(14), vertical: responsive.h(18)),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(10)),
//       ),
//     );
//   }

//   Widget buildField(
//     TextEditingController controller,
//     String hint, {
//     bool isPassword = false,
//     String? errorText,
//     bool numbersOnly = false,
//     required Responsive responsive,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       textAlign: LocaleHelper.getTextAlign(),
//       keyboardType: numbersOnly ? TextInputType.number : TextInputType.text,
//       inputFormatters: numbersOnly
//           ? [
//               FilteringTextInputFormatter.digitsOnly,
//               LengthLimitingTextInputFormatter(widget.extraLength),
//             ]
//           : null,
//       style: TextStyle(fontSize: responsive.sp(14)),
//       decoration: fieldDecoration(hint, responsive).copyWith(
//         errorText: errorText,
//       ),
//     );
//   }

//   bool isValidEmail(String email) {
//     final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
//     return regex.hasMatch(email);
//   }

//   bool isValidPassword(String password) {
//     final regex =
//         RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$');
//     return regex.hasMatch(password);
//   }

//   Future<void> submit() async {
//     final name = nameController.text.trim();
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();
//     final confirm = confirmPasswordController.text.trim();
//     final extra = widget.extraController.text.trim();

//     setState(() {
//       emailError = null;
//       extraError = null;
//       passwordError = null;
//     });

//     if (name.isEmpty ||
//         email.isEmpty ||
//         password.isEmpty ||
//         confirm.isEmpty ||
//         extra.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
//       );
//       return;
//     }

//     if (!isValidEmail(email)) {
//       setState(() {
//         emailError = LocaleHelper.tr('invalidEmail');
//       });
//       return;
//     }

//     if (extra.length != widget.extraLength) {
//       setState(() {
//         extraError = LocaleHelper.tr(widget.extraErrorKey);
//       });
//       return;
//     }

//     if (!isValidPassword(password)) {
//       setState(() {
//         passwordError = LocaleHelper.tr('weakPassword');
//       });
//       return;
//     }

//     if (password != confirm) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     await widget.onSubmit(
//       name: name,
//       email: email,
//       password: password,
//       extra: extra,
//     );

//     if (mounted) setState(() => isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//         ),
//         body: GestureDetector(
//           onTap: () => FocusScope.of(context).unfocus(),
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//                 horizontal: responsive.w(20), vertical: responsive.h(10)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: responsive.h(10)),
//                 SizedBox(
//                   height: responsive.h(65),
//                   child: Image.asset('images/logo.jpeg', fit: BoxFit.contain),
//                 ),
//                 SizedBox(height: responsive.h(10)),
//                 Text(
//                   widget.title,
//                   style: TextStyle(
//                     fontSize: responsive.sp(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(20)),
//                 buildField(
//                   nameController,
//                   LocaleHelper.tr('name'),
//                   responsive: responsive,
//                 ),
//                 SizedBox(height: responsive.h(12)),
//                 buildField(
//                   widget.extraController,
//                   widget.extraFieldHint,
//                   responsive: responsive,
//                   numbersOnly: true,
//                   errorText: extraError,
//                 ),
//                 SizedBox(height: responsive.h(12)),
//                 buildField(
//                   emailController,
//                   LocaleHelper.tr('email'),
//                   responsive: responsive,
//                   errorText: emailError,
//                 ),
//                 SizedBox(height: responsive.h(12)),
//                 PasswordConfirmFields(
//                   passwordController: passwordController,
//                   confirmController: confirmPasswordController,
//                   responsive: responsive,
//                   passwordError: passwordError,
//                 ),
//                 if (widget.extraSection != null) ...[
//                   SizedBox(height: responsive.h(12)),
//                   widget.extraSection!,
//                 ],
//                 SizedBox(height: responsive.h(25)),
//                 SizedBox(
//                   width: double.infinity,
//                   height: responsive.h(50),
//                   child: ElevatedButton(
//                     onPressed: submit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius:
//                             BorderRadius.circular(responsive.w(12)),
//                       ),
//                     ),
//                     child: isLoading
//                         ? SizedBox(
//                             height: responsive.h(18),
//                             width: responsive.h(18),
//                             child: const CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                         : Text(
//                             LocaleHelper.tr('createAccount'),
//                             style: TextStyle(
//                                 fontSize: responsive.sp(14),
//                                 color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
// import 'package:flutter/services.dart';

// class RegisterBasePage extends StatefulWidget {
//   final String title;
//   final String extraFieldHint;
//   final TextEditingController extraController;
//   final Widget? extraSection;
//   final Future<void> Function({
//     required String name,
//     required String email,
//     required String password,
//     required String extra,
//   }) onSubmit;

//   const RegisterBasePage({
//     super.key,
//     required this.title,
//     required this.extraFieldHint,
//     required this.extraController,
//     required this.onSubmit,
//     this.extraSection,
//   });

//   @override
//   State<RegisterBasePage> createState() => _RegisterBasePageState();
// }

// class _RegisterBasePageState extends State<RegisterBasePage> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();

//   bool isLoading = false;

//   String? emailError;
//   String? extraError;
//   String? passwordError;

//   InputDecoration fieldDecoration(String hint, Responsive responsive) {
//     return InputDecoration(
//       hintText: hint,
//       isDense: true,
//       contentPadding:
//           EdgeInsets.symmetric(horizontal: responsive.w(14), vertical: responsive.h(18)),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(10)),
//       ),
//     );
//   }

//   Widget buildField(
//     TextEditingController controller,
//     String hint, {
//     bool isPassword = false,
//     String? errorText,
//     bool numbersOnly = false,
//     required Responsive responsive,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       textAlign: LocaleHelper.getTextAlign(),
//       keyboardType: numbersOnly ? TextInputType.number : TextInputType.text,
//       inputFormatters: numbersOnly
//           ? [
//               FilteringTextInputFormatter.digitsOnly,
//               LengthLimitingTextInputFormatter(8),
//             ]
//           : null,
//       style: TextStyle(fontSize: responsive.sp(14)),
//       decoration: fieldDecoration(hint, responsive).copyWith(
//         errorText: errorText,
//       ),
//     );
//   }

//   bool isValidEmail(String email) {
//     final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
//     return regex.hasMatch(email);
//   }

//   bool isValidPassword(String password) {
//     final regex = RegExp(
//       r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
//     );
//     return regex.hasMatch(password);
//   }

//   Future<void> submit() async {
//     final name = nameController.text.trim();
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();
//     final confirm = confirmPasswordController.text.trim();
//     final extra = widget.extraController.text.trim();

//     setState(() {
//       emailError = null;
//       extraError = null;
//       passwordError = null;
//     });

//     if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty || extra.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
//       );
//       return;
//     }

//     if (!isValidEmail(email)) {
//       setState(() {
//         emailError = LocaleHelper.tr('invalidEmail');
//       });
//       return;
//     }

//     if (extra.length != 8) {
//       setState(() {
//         extraError = LocaleHelper.tr('licenseMustBe8Digits');
//       });
//       return;
//     }

//     if (!isValidPassword(password)) {
//       setState(() {
//         passwordError = LocaleHelper.tr('weakPassword');
//       });
//       return;
//     }

//     if (password != confirm) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     await widget.onSubmit(
//       name: name,
//       email: email,
//       password: password,
//       extra: extra,
//     );

//     if (mounted) setState(() => isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//         ),
//         body: GestureDetector(
//           onTap: () => FocusScope.of(context).unfocus(),
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//                 horizontal: responsive.w(20), vertical: responsive.h(10)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: responsive.h(10)),
//                 SizedBox(
//                   height: responsive.h(65),
//                   child: Image.asset('images/logo.jpeg', fit: BoxFit.contain),
//                 ),
//                 SizedBox(height: responsive.h(10)),
//                 Text(
//                   widget.title,
//                   style: TextStyle(
//                     fontSize: responsive.sp(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(20)),

//                 buildField(
//                   nameController,
//                   LocaleHelper.tr('name'),
//                   responsive: responsive,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 buildField(
//                   widget.extraController,
//                   widget.extraFieldHint,
//                   responsive: responsive,
//                   numbersOnly: true,
//                   errorText: extraError,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 buildField(
//                   emailController,
//                   LocaleHelper.tr('email'),
//                   responsive: responsive,
//                   errorText: emailError,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 PasswordConfirmFields(
//                   passwordController: passwordController,
//                   confirmController: confirmPasswordController,
//                   responsive: responsive,
//                   passwordError: passwordError,
//                 ),

//                 if (widget.extraSection != null) ...[
//                   SizedBox(height: responsive.h(12)),
//                   widget.extraSection!,
//                 ],

//                 SizedBox(height: responsive.h(25)),

//                 SizedBox(
//                   width: double.infinity,
//                   height: responsive.h(50),
//                   child: ElevatedButton(
//                     onPressed: submit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(responsive.w(12)),
//                       ),
//                     ),
//                     child: isLoading
//                         ? SizedBox(
//                             height: responsive.h(18),
//                             width: responsive.h(18),
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                         : Text(
//                             LocaleHelper.tr('createAccount'),
//                             style: TextStyle(
//                                 fontSize: responsive.sp(14), color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }




















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/widgets/password_confirm_field.dart';
// import 'package:flutter/services.dart';

// class RegisterBasePage extends StatefulWidget {
//   final String title;
//   final String extraFieldHint;
//   final TextEditingController extraController;
//   final Widget? extraSection;
//   final Future<void> Function({
//     required String name,
//     required String email,
//     required String password,
//     required String extra,
//   }) onSubmit;

//   const RegisterBasePage({
//     super.key,
//     required this.title,
//     required this.extraFieldHint,
//     required this.extraController,
//     required this.onSubmit,
//     this.extraSection,
//   });

//   @override
//   State<RegisterBasePage> createState() => _RegisterBasePageState();
// }

// class _RegisterBasePageState extends State<RegisterBasePage> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();

//   bool isLoading = false;

//   String? emailError;
//   String? extraError;

//   InputDecoration fieldDecoration(String hint, Responsive responsive) {
//     return InputDecoration(
//       hintText: hint,
//       isDense: true,
//       contentPadding:
//           EdgeInsets.symmetric(horizontal: responsive.w(14), vertical: responsive.h(18)),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(10)),
//       ),
//     );
//   }

//   Widget buildField(
//     TextEditingController controller,
//     String hint, {
//     bool isPassword = false,
//     String? errorText,
//     bool numbersOnly = false,
//     required Responsive responsive,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       textAlign: LocaleHelper.getTextAlign(),
//       keyboardType: numbersOnly ? TextInputType.number : TextInputType.text,
//       inputFormatters: numbersOnly
//           ? [
//               FilteringTextInputFormatter.digitsOnly,
//               LengthLimitingTextInputFormatter(8),
//             ]
//           : null,
//       style: TextStyle(fontSize: responsive.sp(14)),
//       decoration: fieldDecoration(hint, responsive).copyWith(
//         errorText: errorText,
//       ),
//     );
//   }

//   bool isValidEmail(String email) {
//     final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
//     return regex.hasMatch(email);
//   }

//   Future<void> submit() async {
//     final name = nameController.text.trim();
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();
//     final confirm = confirmPasswordController.text.trim();
//     final extra = widget.extraController.text.trim();

//     setState(() {
//       emailError = null;
//       extraError = null;
//     });

//     if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty || extra.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
//       );
//       return;
//     }

//     if (!isValidEmail(email)) {
//       setState(() {
//         emailError = LocaleHelper.tr('invalidEmail');
//       });
//       return;
//     }

//     if (extra.length != 8) {
//       setState(() {
//         extraError = LocaleHelper.tr('licenseMustBe8Digits');
//       });
//       return;
//     }

//     if (password != confirm) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     await widget.onSubmit(
//       name: name,
//       email: email,
//       password: password,
//       extra: extra,
//     );

//     if (mounted) setState(() => isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//         ),
//         body: GestureDetector(
//           onTap: () => FocusScope.of(context).unfocus(),
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//                 horizontal: responsive.w(20), vertical: responsive.h(10)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: responsive.h(10)),
//                 SizedBox(
//                   height: responsive.h(65),
//                   child: Image.asset('images/logo.jpeg', fit: BoxFit.contain),
//                 ),
//                 SizedBox(height: responsive.h(10)),
//                 Text(
//                   widget.title,
//                   style: TextStyle(
//                     fontSize: responsive.sp(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(20)),

//                 buildField(
//                   nameController,
//                   LocaleHelper.tr('name'),
//                   responsive: responsive,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 buildField(
//                   widget.extraController,
//                   widget.extraFieldHint,
//                   responsive: responsive,
//                   numbersOnly: true,
//                   errorText: extraError,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 buildField(
//                   emailController,
//                   LocaleHelper.tr('email'),
//                   responsive: responsive,
//                   errorText: emailError,
//                 ),

//                 SizedBox(height: responsive.h(12)),

//                 PasswordConfirmFields(
//                   passwordController: passwordController,
//                   confirmController: confirmPasswordController,
//                   responsive: responsive,
//                 ),

//                 if (widget.extraSection != null) ...[
//                   SizedBox(height: responsive.h(12)),
//                   widget.extraSection!,
//                 ],

//                 SizedBox(height: responsive.h(25)),

//                 SizedBox(
//                   width: double.infinity,
//                   height: responsive.h(50),
//                   child: ElevatedButton(
//                     onPressed: submit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(responsive.w(12)),
//                       ),
//                     ),
//                     child: isLoading
//                         ? SizedBox(
//                             height: responsive.h(18),
//                             width: responsive.h(18),
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                         : Text(
//                             LocaleHelper.tr('createAccount'),
//                             style: TextStyle(
//                                 fontSize: responsive.sp(14), color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

























// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/auth/widgets/password_confirm_field.dart';

// class RegisterBasePage extends StatefulWidget {
//   final String title;
//   final String extraFieldHint;
//   final TextEditingController extraController;
//   final Widget? extraSection;
//   final Future<void> Function({
//     required String name,
//     required String email,
//     required String password,
//     required String extra,
//   }) onSubmit;

//   const RegisterBasePage({
//     super.key,
//     required this.title,
//     required this.extraFieldHint,
//     required this.extraController,
//     required this.onSubmit,
//     this.extraSection,
//   });

//   @override
//   State<RegisterBasePage> createState() => _RegisterBasePageState();
// }

// class _RegisterBasePageState extends State<RegisterBasePage> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController confirmPasswordController = TextEditingController();

//   bool isLoading = false;

//   InputDecoration fieldDecoration(String hint, Responsive responsive) {
//     return InputDecoration(
//       hintText: hint,
//       isDense: true,
//       contentPadding:
//           EdgeInsets.symmetric(horizontal: responsive.w(14), vertical: responsive.h(18)),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(responsive.w(10)),
//       ),
//     );
//   }

//   Widget buildField(TextEditingController controller, String hint,
//       {bool isPassword = false, required Responsive responsive}) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       textAlign: LocaleHelper.getTextAlign(),
//       style: TextStyle(fontSize: responsive.sp(14)),
//       decoration: fieldDecoration(hint, responsive),
//     );
//   }

//   Future<void> submit() async {
//     final name = nameController.text.trim();
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();
//     final confirm = confirmPasswordController.text.trim();
//     final extra = widget.extraController.text.trim();

//     if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty || extra.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('completeAllFields'))),
//       );
//       return;
//     }

//     if (password != confirm) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(LocaleHelper.tr('passwordMismatch'))),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     await widget.onSubmit(
//       name: name,
//       email: email,
//       password: password,
//       extra: extra,
//     );

//     if (mounted) setState(() => isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Scaffold(
//         backgroundColor: Colors.grey[50],
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.transparent,
//         ),
//         body: GestureDetector(
//           onTap: () => FocusScope.of(context).unfocus(),
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//                 horizontal: responsive.w(20), vertical: responsive.h(10)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: responsive.h(10)),
//                 SizedBox(
//                   height: responsive.h(65),
//                   child: Image.asset('images/logo.jpeg', fit: BoxFit.contain),
//                 ),
//                 SizedBox(height: responsive.h(10)),
//                 Text(
//                   widget.title,
//                   style: TextStyle(
//                     fontSize: responsive.sp(18),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: responsive.h(20)),
//                 buildField(
//                     nameController, LocaleHelper.tr('name'),
//                     responsive: responsive),
//                 SizedBox(height: responsive.h(12)),
//                 buildField(widget.extraController, widget.extraFieldHint,
//                     responsive: responsive),
//                 SizedBox(height: responsive.h(12)),
//                 buildField(emailController, LocaleHelper.tr('email'),
//                     responsive: responsive),
//                 SizedBox(height: responsive.h(12)),
//                 PasswordConfirmFields(
//                   passwordController: passwordController,
//                   confirmController: confirmPasswordController,
//                   responsive: responsive,
//                 ),
//                 if (widget.extraSection != null) ...[
//                   SizedBox(height: responsive.h(12)),
//                   widget.extraSection!,
//                 ],
//                 SizedBox(height: responsive.h(25)),
//                 SizedBox(
//                   width: double.infinity,
//                   height: responsive.h(50),
//                   child: ElevatedButton(
//                     onPressed: submit,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(responsive.w(12)),
//                       ),
//                     ),
//                     child: isLoading
//                         ? SizedBox(
//                             height: responsive.h(18),
//                             width: responsive.h(18),
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                         : Text(
//                             LocaleHelper.tr('createAccount'),
//                             style: TextStyle(
//                                 fontSize: responsive.sp(14), color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }








