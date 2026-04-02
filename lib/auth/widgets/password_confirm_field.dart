
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PasswordConfirmFields extends StatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final Responsive responsive;
  final String? passwordError;

  const PasswordConfirmFields({
    super.key,
    required this.passwordController,
    required this.confirmController,
    required this.responsive,
    this.passwordError,
  });

  @override
  State<PasswordConfirmFields> createState() => _PasswordConfirmFieldsState();
}

class _PasswordConfirmFieldsState extends State<PasswordConfirmFields> {
  bool hidePassword = true;
  bool hideConfirm = true;

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    final r = widget.responsive;
    bool isArabic = LocaleHelper.currentLanguage == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscure,
          textAlign: isArabic ? TextAlign.right : TextAlign.left,
          style: TextStyle(fontSize: r.sp(14)),
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: r.w(14),
              vertical: r.h(18),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(r.w(10)),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                size: r.sp(20),
              ),
              onPressed: toggle,
            ),
          ),
        ),
        // الرسالة أسفل الباسورد مباشرة
        if (controller == widget.passwordController && widget.passwordError != null)
          Padding(
            padding: EdgeInsets.only(top: r.h(5), left: r.w(5)),
            child: Text(
              widget.passwordError!,
              style: TextStyle(
                color: Colors.red,
                fontSize: r.sp(12),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;

    return Column(
      children: [
        buildField(
          controller: widget.passwordController,
          hint: LocaleHelper.tr('password'),
          obscure: hidePassword,
          toggle: () => setState(() => hidePassword = !hidePassword),
        ),
        SizedBox(height: r.h(12)),
        buildField(
          controller: widget.confirmController,
          hint: LocaleHelper.tr('confirmPassword'),
          obscure: hideConfirm,
          toggle: () => setState(() => hideConfirm = !hideConfirm),
        ),
      ],
    );
  }
}
















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class PasswordConfirmFields extends StatefulWidget {
//   final TextEditingController passwordController;
//   final TextEditingController confirmController;
//   final Responsive responsive;
//   final String? passwordError;

//   const PasswordConfirmFields({
//     super.key,
//     required this.passwordController,
//     required this.confirmController,
//     required this.responsive,
//     this.passwordError,
//   });

//   @override
//   State<PasswordConfirmFields> createState() => _PasswordConfirmFieldsState();
// }

// class _PasswordConfirmFieldsState extends State<PasswordConfirmFields> {
//   bool hidePassword = true;
//   bool hideConfirm = true;

//   Widget buildField({
//     required TextEditingController controller,
//     required String hint,
//     required bool obscure,
//     required VoidCallback toggle,
//     String? errorText,
//   }) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final r = widget.responsive;

//     return TextField(
//       controller: controller,
//       obscureText: obscure,
//       textAlign: isArabic ? TextAlign.right : TextAlign.left,
//       style: TextStyle(fontSize: r.sp(14)),
//       decoration: InputDecoration(
//         hintText: hint,
//         isDense: true,
//         contentPadding: EdgeInsets.symmetric(
//           horizontal: r.w(14),
//           vertical: r.h(18),
//         ),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(r.w(10)),
//         ),
//         errorText: errorText,
//         suffixIcon: IconButton(
//           icon: Icon(
//             obscure ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
//             size: r.sp(20),
//           ),
//           onPressed: toggle,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.responsive;

//     return Column(
//       children: [
//         buildField(
//           controller: widget.passwordController,
//           hint: LocaleHelper.tr('password'),
//           obscure: hidePassword,
//           toggle: () => setState(() => hidePassword = !hidePassword),
//           errorText: widget.passwordError,
//         ),
//         SizedBox(height: r.h(12)),
//         buildField(
//           controller: widget.confirmController,
//           hint: LocaleHelper.tr('confirmPassword'),
//           obscure: hideConfirm,
//           toggle: () => setState(() => hideConfirm = !hideConfirm),
//         ),
//       ],
//     );
//   }
// }




























// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class PasswordConfirmFields extends StatefulWidget {
//   final TextEditingController passwordController;
//   final TextEditingController confirmController;
//   final Responsive responsive;

//   const PasswordConfirmFields({
//     super.key,
//     required this.passwordController,
//     required this.confirmController,
//     required this.responsive,
//   });

//   @override
//   State<PasswordConfirmFields> createState() => _PasswordConfirmFieldsState();
// }

// class _PasswordConfirmFieldsState extends State<PasswordConfirmFields> {
//   bool hidePassword = true;
//   bool hideConfirm = true;

//   Widget buildField({
//     required TextEditingController controller,
//     required String hint,
//     required bool obscure,
//     required VoidCallback toggle,
//   }) {
//     bool isArabic = LocaleHelper.currentLanguage == 'ar';
//     final r = widget.responsive;

//     return TextField(
//       controller: controller,
//       obscureText: obscure,
//       textAlign: isArabic ? TextAlign.right : TextAlign.left,
//       style: TextStyle(fontSize: r.sp(14)),
//       decoration: InputDecoration(
//         hintText: hint,
//         isDense: true,
//         contentPadding: EdgeInsets.symmetric(
//           horizontal: r.w(14),
//           vertical: r.h(18),
//         ),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(r.w(10)),
//         ),
//         suffixIcon: IconButton(
//           icon: Icon(
//             obscure ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
//             size: r.sp(20),
//           ),
//           onPressed: toggle,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.responsive;

//     return Column(
//       children: [
//         buildField(
//           controller: widget.passwordController,
//           hint: LocaleHelper.tr('password'),
//           obscure: hidePassword,
//           toggle: () => setState(() => hidePassword = !hidePassword),
//         ),
//         SizedBox(height: r.h(12)),
//         buildField(
//           controller: widget.confirmController,
//           hint: LocaleHelper.tr('confirmPassword'),
//           obscure: hideConfirm,
//           toggle: () => setState(() => hideConfirm = !hideConfirm),
//         ),
//       ],
//     );
//   }
// }











