
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientSearchTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onChanged;

  const PatientSearchTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final tabHeight = r.sp(40); // 👈 نفس اللي فوق بالظبط
    final fontSize = r.sp(13); // 👈 نفس الفونت

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Row(
        children: [
          _buildTab(r, LocaleHelper.tr("medical_history"), 0, tabHeight, fontSize),
          SizedBox(width: r.w(12)),
          _buildTab(r, LocaleHelper.tr("surgery"), 1, tabHeight, fontSize),
        ],
      ),
    );
  }

  Widget _buildTab(
    Responsive r,
    String title,
    int index,
    double height,
    double fontSize,
  ) {
    final isSelected = selectedIndex == index;

    return Expanded( // 👈 رجعناها عشان نفس العرض
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: height,
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(r.w(12)),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: r.w(6),
                      offset: Offset(0, r.h(3)),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}












// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class PatientSearchTabs extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onChanged;

//   const PatientSearchTabs({
//     super.key,
//     required this.selectedIndex,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Row(
//         children: [
//           _buildTab(r, LocaleHelper.tr("medical_history"), 0),
//           SizedBox(width: r.w(12)),
//           _buildTab(r, LocaleHelper.tr("surgery"), 1),
//         ],
//       ),
//     );
//   }

//   Widget _buildTab(Responsive r, String title, int index) {
//     final isSelected = selectedIndex == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () => onChanged(index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           height: r.h(44),
//           decoration: BoxDecoration(
//             color: isSelected ? Colors.blue : Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           child: Center(
//             child: Text(
//               title,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black,
//                 fontWeight: FontWeight.w600,
//                 fontSize: r.sp(14),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }













// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class PatientSearchTabs extends StatelessWidget {
//   final int selectedIndex;
//   final Function(int) onChanged;

//   const PatientSearchTabs({
//     super.key,
//     required this.selectedIndex,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Row(
//       children: [
//         _buildTab(r, "Medical History", 0),
//         SizedBox(width: r.w(12)),
//         _buildTab(r, "Surgery", 1),
//       ],
//     );
//   }

//   Widget _buildTab(Responsive r, String title, int index) {
//     final isSelected = selectedIndex == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () => onChanged(index),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           height: r.h(44),
//           decoration: BoxDecoration(
//             color: isSelected ? Colors.blue : Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(r.w(12)),
//           ),
//           child: Center(
//             child: Text(
//               title,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black,
//                 fontWeight: FontWeight.w600,
//                 fontSize: r.sp(14),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }