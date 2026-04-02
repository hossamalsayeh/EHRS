
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class DoctorBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const DoctorBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final resp = Responsive(context);

    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(resp.sp(22)),
              topRight: Radius.circular(resp.sp(22)),
            ),
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: onTap,
              type: BottomNavigationBarType.fixed,
              backgroundColor: Color(0xFF1F4E8C),
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey,
              selectedFontSize: resp.sp(12),
              unselectedFontSize: resp.sp(12),
              showUnselectedLabels: true,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined, size: resp.sp(22)),
                  activeIcon: Icon(Icons.home, size: resp.sp(22)),
                  label: LocaleHelper.tr('dashboard'),
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_today_outlined, size: resp.sp(22)),
                  activeIcon: Icon(Icons.calendar_today, size: resp.sp(22)),
                  label: LocaleHelper.tr('appointments'),
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search, size: resp.sp(22)),
                  activeIcon: Icon(Icons.search, size: resp.sp(22)),
                  label: LocaleHelper.tr('search'), // كلمة "Search" / "بحث"
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.medical_services_outlined, size: resp.sp(22)),
                  activeIcon: Icon(Icons.medical_services, size: resp.sp(22)),
                  label: LocaleHelper.tr('records'), // "Records" / "السجلات"
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.more_horiz, size: resp.sp(22)),
                  activeIcon: Icon(Icons.more_horiz, size: resp.sp(22)),
                  label: LocaleHelper.tr('more'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class DoctorBottomNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const DoctorBottomNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final resp = Responsive(context);

//     return ValueListenableBuilder<String>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//           child: ClipRRect(
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(resp.sp(22)),
//               topRight: Radius.circular(resp.sp(22)),
//             ),
//             child: BottomNavigationBar(
//               currentIndex: currentIndex,
//               onTap: onTap,
//               type: BottomNavigationBarType.fixed,
//               // backgroundColor: Colors.white,
//               // selectedItemColor: Colors.blue[500],
//               // unselectedItemColor: Colors.black38,
//               backgroundColor: Color(0xFF1F4E8C),
//               selectedItemColor: Colors.white,
//               unselectedItemColor: Colors.grey,

//               // 👇 font sizes بالـ Responsive
//               selectedFontSize: resp.sp(12),
//               unselectedFontSize: resp.sp(12),

//               showUnselectedLabels: true,
//               items: [
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.home_outlined, size: resp.sp(22)),
//                   activeIcon: Icon(Icons.home, size: resp.sp(22)),
//                   label: LocaleHelper.tr('dashboard'),
//                 ),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.calendar_today_outlined, size: resp.sp(22)),
//                   activeIcon: Icon(Icons.calendar_today, size: resp.sp(22)),
//                   label: LocaleHelper.tr('appointments'),
//                 ),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.medical_services_outlined, size: resp.sp(22)),
//                   activeIcon: Icon(Icons.medical_services, size: resp.sp(22)),
//                   label: LocaleHelper.tr('medical_records'),
//                 ),
//                 BottomNavigationBarItem(
//                   icon: Icon(Icons.more_horiz, size: resp.sp(22)),
//                   activeIcon: Icon(Icons.more_horiz, size: resp.sp(22)),
//                   label: LocaleHelper.tr('more'),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );

//   }
// }



















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class DoctorBottomNav extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const DoctorBottomNav({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final resp = Responsive(context);

//     return ValueListenableBuilder<String>(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, lang, _) {
//         return Directionality(
//           textDirection:
//               LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//           child: BottomNavigationBar(
//             currentIndex: currentIndex,
//             onTap: onTap,
//             type: BottomNavigationBarType.fixed,
//             // backgroundColor: Colors.white,
//             // selectedItemColor: Colors.blue[500],
//             // unselectedItemColor: Colors.black38,
//             backgroundColor: Color(0xFF1F4E8C),
//             selectedItemColor: Colors.white,
//             unselectedItemColor: Colors.grey,

//             // 👇 font sizes بالـ Responsive
//             selectedFontSize: resp.sp(12),
//             unselectedFontSize: resp.sp(12),

//             showUnselectedLabels: true,
//             items: [
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.home_outlined, size: resp.sp(22)),
//                 activeIcon: Icon(Icons.home, size: resp.sp(22)),
//                 label: LocaleHelper.tr('dashboard'),
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.calendar_today_outlined, size: resp.sp(22)),
//                 activeIcon: Icon(Icons.calendar_today, size: resp.sp(22)),
//                 label: LocaleHelper.tr('appointments'),
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.medical_services_outlined, size: resp.sp(22)),
//                 activeIcon: Icon(Icons.medical_services, size: resp.sp(22)),
//                 label: LocaleHelper.tr('medical_records'),
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.more_horiz, size: resp.sp(22)),
//                 activeIcon: Icon(Icons.more_horiz, size: resp.sp(22)),
//                 label: LocaleHelper.tr('more'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }









