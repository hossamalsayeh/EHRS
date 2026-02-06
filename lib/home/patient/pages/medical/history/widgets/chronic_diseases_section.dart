
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ChronicDiseasesSection extends StatelessWidget {
  final List<String> diseases;
  final Function(String) onAdd;
  final Function(int, String) onEdit;
  final Function(int) onRemove;

  const ChronicDiseasesSection({
    super.key,
    required this.diseases,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: LocaleHelper.tr('chronic_diseases'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () => _openEditDialog(context),
      children: diseases
          .asMap()
          .entries
          .map((entry) => _buildDiseaseCard(context, entry.key, entry.value))
          .toList(),
    );
  }

  Widget _buildDiseaseCard(BuildContext context, int index, String disease) {
    LocaleHelper.isRTL();
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              disease,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          InkWell(
            onTap: () => _openDiseaseDialog(context, index, disease),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                LocaleHelper.tr('edit'),
                style: TextStyle(color: Colors.orange.shade800, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openEditDialog(BuildContext context) {
    // إضافة مرض جديد
    _openDiseaseDialog(context, null, null);
  }

  void _openDiseaseDialog(BuildContext context, int? index, String? disease) {
    final controller = TextEditingController(text: disease ?? '');
    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(disease == null ? LocaleHelper.tr('add_chronic_disease') : LocaleHelper.tr('edit_chronic_diseases')),
            content: TextField(
              controller: controller,
              textAlign: isRtl ? TextAlign.right : TextAlign.left,
              decoration: InputDecoration(
                hintText: LocaleHelper.tr('enter_disease'),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
            actions: [
              if (disease != null)
                TextButton(
                  onPressed: () {
                    onRemove(index!);
                    Navigator.pop(context);
                  },
                  child: Text(LocaleHelper.tr('delete'), style: const TextStyle(color: Colors.red)),
                ),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  if (controller.text.trim().isNotEmpty) {
                    if (disease == null) {
                      onAdd(controller.text.trim());
                    } else {
                      onEdit(index!, controller.text.trim());
                    }
                    Navigator.pop(context);
                  }
                },
                child: Container(
                  width: 100,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      LocaleHelper.tr('save'),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}











// import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class ChronicDiseasesSection extends StatelessWidget {
//   final List<String> diseases;
//   final Function(String) onAdd;

//   const ChronicDiseasesSection({
//     super.key,
//     required this.diseases,
//     required this.onAdd, required Null Function(dynamic index) onRemove, required Null Function(dynamic index, dynamic newValue) onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SectionContainer(
//       title: LocaleHelper.tr('chronic_diseases'),
//       buttonText: LocaleHelper.tr('add'),
//       children: diseases
//           .map(
//             (e) => Padding(
//               padding: const EdgeInsets.only(bottom: 6),
//               child: Text(
//                 '• $e',
//                 style: const TextStyle(fontSize: 14),
//               ),
//             ),
//           )
//           .toList(),
//       onAddPressed: () => _openAddDialog(context),
//     );
//   }

//   void _openAddDialog(BuildContext context) {
//     final controller = TextEditingController();
//     final isRtl = LocaleHelper.isRTL();

//     showDialog(
//       context: context,
//       builder: (_) => Directionality(
//         textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
//         child: AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: Text(LocaleHelper.tr('add_chronic_disease')),
//           content: TextField(
//             controller: controller,
//             textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
//             textAlign: isRtl ? TextAlign.right : TextAlign.left,
//             decoration: InputDecoration(
//               hintText: LocaleHelper.tr('enter_disease'),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12,
//                 vertical: 10,
//               ),
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text(LocaleHelper.tr('cancel')),
//             ),

//             /// زر SAVE (المرجع اللي إحنا ماشيين عليه)
//             InkWell(
//               borderRadius: BorderRadius.circular(10),
//               onTap: () {
//                 if (controller.text.trim().isNotEmpty) {
//                   onAdd(controller.text.trim());
//                 }
//                 Navigator.pop(context);
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 18,
//                   vertical: 10,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Text(
//                   LocaleHelper.tr('save'),
//                   style: const TextStyle(
//                     color: Colors.blue,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }





