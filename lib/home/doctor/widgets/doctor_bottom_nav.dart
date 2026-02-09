
import 'package:flutter/material.dart';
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
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: onTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.blue[500],
            unselectedItemColor: Colors.black38,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            showUnselectedLabels: true,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: LocaleHelper.tr('dashboard'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.calendar_today_outlined),
                activeIcon: const Icon(Icons.calendar_today),
                label: LocaleHelper.tr('appointments'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.medical_services_outlined),
                activeIcon: const Icon(Icons.medical_services),
                label: LocaleHelper.tr('medical_records'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.more_horiz),
                activeIcon: const Icon(Icons.more_horiz),
                label: LocaleHelper.tr('more'),
              ),
            ],
          ),
        );
      },
    );
  }
}
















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
//             backgroundColor: Colors.white,
//             selectedItemColor: Colors.blue[500],
//             unselectedItemColor: Colors.black38,
//             selectedFontSize: 12,
//             unselectedFontSize: 12,
//             showUnselectedLabels: true,
//             items: [
//               BottomNavigationBarItem(
//                 icon: const Icon(Icons.home_outlined),
//                 activeIcon: const Icon(Icons.home),
//                 label: LocaleHelper.tr('dashboard'),
//               ),
//               BottomNavigationBarItem(
//                 icon: const Icon(Icons.calendar_today_outlined),
//                 activeIcon: const Icon(Icons.calendar_today),
//                 label: LocaleHelper.tr('appointments'),
//               ),
//               BottomNavigationBarItem(
//                 icon: const Icon(Icons.medical_services_outlined),
//                 activeIcon: const Icon(Icons.medical_services),
//                 label: LocaleHelper.tr('medical_records'),
//               ),
//               // BottomNavigationBarItem(
//               //   icon: const Icon(Icons.person_outline),
//               //   activeIcon: const Icon(Icons.person),
//               //   label: LocaleHelper.tr('profile'),
//               // ),
//               BottomNavigationBarItem(
//                 icon: const Icon(Icons.more_horiz),
//                 label: LocaleHelper.tr('more'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
