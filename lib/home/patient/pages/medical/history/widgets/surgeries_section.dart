
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgery_card.dart';

class SurgeriesSection extends StatelessWidget {
  final List<SurgeryModel> surgeries;
  final Function(SurgeryModel) onAdd;
  final Function(int, SurgeryModel) onEdit;
  final Function(int) onRemove;

  const SurgeriesSection({
    super.key,
    required this.surgeries,
    required this.onAdd,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: LocaleHelper.tr('surgery_history'),
      buttonText: LocaleHelper.tr('add'),
      onAddPressed: () => _openSurgeryDialog(context, null, null),
      children: surgeries
          .map(
            (surgery) => SurgeryCard(
              surgery: surgery,
              onEdit: () {
                final index = surgeries.indexOf(surgery);
                _openSurgeryDialog(context, index, surgery);
              },
            ),
          )
          .toList(),
    );
  }

  void _openSurgeryDialog(BuildContext context, int? index, SurgeryModel? surgery) {
    final nameController = TextEditingController(text: surgery?.name ?? '');
    final notesController = TextEditingController(text: surgery?.notes ?? '');
    DateTime? selectedDate = surgery?.date;
    final isRtl = LocaleHelper.isRTL();

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: StatefulBuilder(
          builder: (context, setState) {
            final canSave =
                nameController.text.trim().isNotEmpty && selectedDate != null;

            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Text(
                surgery == null
                    ? LocaleHelper.tr('add_surgery')
                    : LocaleHelper.tr('edit_surgeries'),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('surgery_name'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: notesController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('notes'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                        initialDate: selectedDate ?? DateTime.now(),
                        locale: LocaleHelper.currentLocale,
                      );
                      if (date != null) {
                        setState(() => selectedDate = date);
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        selectedDate == null
                            ? LocaleHelper.tr('select_date')
                            : '${selectedDate!.day} / ${selectedDate!.month} / ${selectedDate!.year}',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                if (surgery != null)
                  TextButton(
                    onPressed: () {
                      onRemove(index!);
                      Navigator.pop(context);
                    },
                    child: Text(
                      LocaleHelper.tr('delete'),
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    LocaleHelper.tr('cancel'),
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: canSave
                      ? () {
                          final newSurgery = SurgeryModel(
                            name: nameController.text.trim(),
                            notes: notesController.text.trim(),
                            date: selectedDate!,
                          );
                          if (surgery == null) {
                            onAdd(newSurgery);
                          } else {
                            onEdit(index!, newSurgery);
                          }
                          Navigator.pop(context);
                        }
                      : null,
                  child: Text(LocaleHelper.tr('save')),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}






















// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/section_container.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgery_card.dart';

// class SurgeriesSection extends StatelessWidget {
//   final List<SurgeryModel> surgeries;
//   final Function(SurgeryModel) onAdd;

//   const SurgeriesSection({
//     super.key,
//     required this.surgeries,
//     required this.onAdd, required Null Function(dynamic index, dynamic newSurgery) onEdit, required Null Function(dynamic index) onRemove,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SectionContainer(
//       title: LocaleHelper.tr('surgery_history'),
//       children: [
//         ...surgeries.map((e) => SurgeryCard(surgery: e)).toList(),

//         const SizedBox(height: 12),

//         /// زر ADD تحت آخر عملية
//         Align(
//           alignment: LocaleHelper.isRTL()
//               ? Alignment.centerLeft
//               : Alignment.centerRight,
//           child: InkWell(
//             borderRadius: BorderRadius.circular(10),
//             onTap: () => _openAddDialog(context),
//             child: Container(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//               decoration: BoxDecoration(
//                 color: Colors.blue.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 LocaleHelper.tr('add'),
//                 style: const TextStyle(
//                   color: Colors.blue,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _openAddDialog(BuildContext context) {
//     final nameController = TextEditingController();
//     final notesController = TextEditingController();
//     DateTime? selectedDate;

//     showDialog(
//       context: context,
//       builder: (_) {
//         final isRtl = LocaleHelper.isRTL();

//         return Directionality(
//           textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
//           child: StatefulBuilder(
//             builder: (context, setState) {
//               final canSave = nameController.text.trim().isNotEmpty &&
//                   notesController.text.trim().isNotEmpty &&
//                   selectedDate != null;

//               return AlertDialog(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 title: Text(LocaleHelper.tr('add_surgery')),
//                 content: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     TextField(
//                       controller: nameController,
//                       onChanged: (_) => setState(() {}),
//                       textAlign:
//                           isRtl ? TextAlign.right : TextAlign.left,
//                       decoration: InputDecoration(
//                         hintText: LocaleHelper.tr('surgery_name'),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     TextField(
//                       controller: notesController,
//                       onChanged: (_) => setState(() {}),
//                       maxLines: 2,
//                       textAlign:
//                           isRtl ? TextAlign.right : TextAlign.left,
//                       decoration: InputDecoration(
//                         hintText: LocaleHelper.tr('notes'),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     InkWell(
//                       onTap: () async {
//                         final date = await showDatePicker(
//                           context: context,
//                           firstDate: DateTime(1900),
//                           lastDate: DateTime.now(),
//                           initialDate: DateTime.now(),
//                         );
//                         if (date != null) {
//                           setState(() => selectedDate = date);
//                         }
//                       },
//                       child: Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade100,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.grey.shade300),
//                         ),
//                         child: Text(
//                           selectedDate == null
//                               ? LocaleHelper.tr('select_date')
//                               : '${selectedDate!.day} / ${selectedDate!.month} / ${selectedDate!.year}',
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 actions: [
//                   TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: Text(LocaleHelper.tr('cancel')),
//                   ),
//                   InkWell(
//                     borderRadius: BorderRadius.circular(10),
//                     onTap: canSave
//                         ? () {
//                             onAdd(
//                               SurgeryModel(
//                                 name: nameController.text.trim(),
//                                 date: selectedDate!,
//                                 notes: notesController.text.trim(),
//                               ),
//                             );
//                             Navigator.pop(context);
//                           }
//                         : null,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 18, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: canSave
//                             ? Colors.blue.withOpacity(0.12)
//                             : Colors.grey.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Text(
//                         LocaleHelper.tr('save'),
//                         style: TextStyle(
//                           color:
//                               canSave ? Colors.blue : Colors.grey,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
// }






