
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MedicalTopTabs extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChange;

  const MedicalTopTabs({
    super.key,
    required this.currentIndex,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Directionality(
      textDirection:
          LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: r.w(12),
          vertical: r.h(8),
        ),
        child: Row(
          children: [
            _item(
              context,
              index: 0,
              icon: Icons.history_rounded,
              titleKey: 'medicalHistory',
            ),
            _item(
              context,
              index: 1,
              icon: Icons.image_rounded,
              titleKey: 'imagingRadiology',
            ),
            _item(
              context,
              index: 2,
              icon: Icons.receipt_long_rounded,
              titleKey: 'prescriptions',
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required int index,
    required IconData icon,
    required String titleKey,
  }) {
    final r = Responsive(context);
    final bool isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChange(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: EdgeInsets.symmetric(horizontal: r.w(4)),
          padding: EdgeInsets.symmetric(vertical: r.h(14)),
          decoration: BoxDecoration(
            color: isActive ? Colors.blue.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(r.w(16)),
            border: Border.all(
              color: isActive ? Colors.blue : Colors.grey.shade300,
              width: isActive ? r.w(1.5) : r.w(1),
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: r.w(6),
                      offset: Offset(0, r.h(3)),
                    )
                  ]
                : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: r.sp(26),
                color: isActive ? Colors.blue : Colors.grey.shade600,
              ),
              SizedBox(height: r.h(4)),
              Text(
                LocaleHelper.tr(titleKey),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: r.sp(10),
                  fontWeight: FontWeight.w600,
                  color:
                      isActive ? Colors.blue :Colors.grey.shade600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}













// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class MedicalTopTabs extends StatelessWidget {
//   final int currentIndex;
//   final ValueChanged<int> onChange;

//   const MedicalTopTabs({
//     super.key,
//     required this.currentIndex,
//     required this.onChange,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//           LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         child: Row(
//           children: [
//             _item(index: 0, icon: Icons.history_rounded, titleKey: 'medicalHistory'),
//             _item(index: 1, icon: Icons.image_rounded, titleKey: 'imagingRadiology'),
//             _item(index: 2, icon: Icons.receipt_long_rounded, titleKey: 'prescriptions'),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _item({
//     required int index,
//     required IconData icon,
//     required String titleKey,
//   }) {
//     final bool isActive = currentIndex == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () => onChange(index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           padding: const EdgeInsets.symmetric(vertical: 14),
//           decoration: BoxDecoration(
//             color: isActive ? Colors.blue.shade50 : Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: isActive ? Colors.blue : Colors.grey.shade300,
//               width: isActive ? 1.5 : 1,
//             ),
//             boxShadow: isActive
//                 ? const [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6,
//                       offset: Offset(0, 3),
//                     )
//                   ]
//                 : [],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(icon, size: 26, color: isActive ? Colors.blue : Colors.grey.shade600),
//               const SizedBox(height: 4),
//               Text(
//                 LocaleHelper.tr(titleKey),
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.w600,
//                   color: isActive ? Colors.blue : Colors.grey.shade700,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }












