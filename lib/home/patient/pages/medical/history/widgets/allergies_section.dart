
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AllergiesSection extends StatelessWidget {
  final List<String> allergies;
  final Function(String) onAdd;
  final Function(int, String) onEdit;
  final Function(int) onRemove;

  const AllergiesSection({
    super.key,
    required this.allergies,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: LocaleHelper.tr('allergies'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () => _openEditDialog(context),
      children: allergies.asMap().entries.map((entry) {
        int index = entry.key;
        String allergy = entry.value;
        return _buildAllergyCard(context, allergy, index);
      }).toList(),
    );
  }

  Widget _buildAllergyCard(BuildContext context, String allergy, int index) {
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
              allergy,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
          InkWell(
            onTap: () => _openAllergyDialog(context, index, allergy),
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
    _openAllergyDialog(context, null, null);
  }

  void _openAllergyDialog(BuildContext context, int? index, String? allergy) {
    final controller = TextEditingController(text: allergy ?? '');
    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(allergy == null ? LocaleHelper.tr('add_allergy') : LocaleHelper.tr('edit_allergies')),
            content: TextField(
              controller: controller,
              textAlign: isRtl ? TextAlign.right : TextAlign.left,
              decoration: InputDecoration(
                hintText: LocaleHelper.tr('enter_allergy'),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
            actions: [
              if (allergy != null)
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
                    if (allergy == null) {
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

// class AllergiesSection extends StatelessWidget {
//   final List<String> allergies;
//   final Function(String) onAdd;

//   const AllergiesSection({
//     super.key,
//     required this.allergies,
//     required this.onAdd,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SectionContainer(
//       title: LocaleHelper.tr('allergies'),
//       buttonText: LocaleHelper.tr('add'),
//       children: allergies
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
//           title: Text(LocaleHelper.tr('add_allergy')),
//           content: TextField(
//             controller: controller,
//             textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
//             textAlign: isRtl ? TextAlign.right : TextAlign.left,
//             decoration: InputDecoration(
//               hintText: LocaleHelper.tr('enter_allergy'),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text(LocaleHelper.tr('cancel')),
//             ),

//             InkWell(
//               borderRadius: BorderRadius.circular(10),
//               onTap: () {
//                 if (controller.text.trim().isNotEmpty) {
//                   onAdd(controller.text.trim());
//                 }
//                 Navigator.pop(context);
//               },
//               child: Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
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









