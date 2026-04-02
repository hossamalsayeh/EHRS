
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'multi_select_medical_section.dart';

class ChronicDiseasesSection extends StatelessWidget {
  final String? disease;
  final Function(String) onEdit;

  const ChronicDiseasesSection({
    super.key,
    required this.disease,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiSelectMedicalSection(
      title: LocaleHelper.tr('chronic_diseases'),
      emptyText: LocaleHelper.tr('no_chronic_disease'),
      editText: LocaleHelper.tr('edit'),
      value: disease,
      items: AppLookupTables.chronicDiseases,
      onSave: onEdit,
    );
  }
}

















// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'multi_select_medical_section.dart';

// class ChronicDiseasesSection extends StatelessWidget {
//   final String? disease;
//   final Function(String) onEdit;

//   const ChronicDiseasesSection({
//     super.key,
//     required this.disease,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {

//     return MultiSelectMedicalSection(
//       title: LocaleHelper.tr('chronic_diseases'),
//       emptyText: LocaleHelper.tr('no_chronic_disease'),
//       editText: LocaleHelper.tr('edit'),
//       value: disease,
//       items: AppLookupTables.chronicDiseases,
//       onSave: onEdit,
//     );
//   }
// }



















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class ChronicDiseasesSection extends StatelessWidget {
//   final String? disease;
//   final Function(String) onEdit;

//   const ChronicDiseasesSection({
//     super.key,
//     required this.disease,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LocaleHelper.tr('chronic_diseases'),
//           style: TextStyle(
//             fontSize: r.sp(16),
//             fontWeight: FontWeight.bold,
//             color: Theme.of(context).primaryColor,
//           ),
//         ),
//         SizedBox(height: r.h(8)),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(r.w(16)),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black12,
//                 blurRadius: 6,
//                 offset: Offset(0, 3),
//               ),
//             ],
//           ),
//           padding: EdgeInsets.all(r.w(12)),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   disease ?? LocaleHelper.tr('no_chronic_disease'),
//                   style: TextStyle(
//                     fontSize: r.sp(14),
//                     fontWeight: FontWeight.w600,
//                     color: disease != null
//                         ? Colors.black87
//                         : Colors.grey,
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => _openMultiSelectBottomSheet(
//                     context, disease ?? '', onEdit),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: r.w(12),
//                     vertical: r.h(6),
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     borderRadius:
//                         BorderRadius.circular(r.w(12)),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(Icons.edit,
//                           size: r.sp(16), color: Colors.blue),
//                       SizedBox(width: r.w(4)),
//                       Text(
//                         LocaleHelper.tr('edit'),
//                         style: TextStyle(
//                           fontSize: r.sp(14),
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blue,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   void _openMultiSelectBottomSheet(
//       BuildContext context, String current, Function(String) onSave) {
//     final r = Responsive(context);

//     final Set<String> selected = current.isEmpty
//         ? {}
//         : current.split('\n').toSet();

//     String searchQuery = '';

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius:
//             BorderRadius.vertical(top: Radius.circular(r.w(24))),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setStateSheet) {
//           final filtered = AppLookupTables.chronicDiseases
//               .where((e) => e
//                   .toLowerCase()
//                   .contains(searchQuery.toLowerCase()))
//               .toList();

//           return Container(
//             height: r.screenHeight * 0.7,
//             padding: EdgeInsets.all(r.w(20)),
//             child: Column(
//               children: [
//                 Center(
//                   child: Text(
//                     LocaleHelper.tr('edit_chronic_diseases'),
//                     style: TextStyle(
//                       fontSize: r.sp(20),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: r.h(20)),
//                 TextField(
//                   decoration: InputDecoration(
//                     hintText: LocaleHelper.tr('search'),
//                     prefixIcon: Icon(Icons.search),
//                     border: OutlineInputBorder(
//                       borderRadius:
//                           BorderRadius.circular(r.w(12)),
//                     ),
//                   ),
//                   onChanged: (v) {
//                     setStateSheet(() {
//                       searchQuery = v;
//                     });
//                   },
//                 ),
//                 SizedBox(height: r.h(16)),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: filtered.length,
//                     itemBuilder: (ctx, i) {
//                       final item = filtered[i];
//                       final selectedItem =
//                           selected.contains(item);

//                       return CheckboxListTile(
//                         title: Text(item),
//                         value: selectedItem,
//                         onChanged: (v) {
//                           setStateSheet(() {
//                             if (v == true) {
//                               selected.add(item);
//                             } else {
//                               selected.remove(item);
//                             }
//                           });
//                         },
//                       );
//                     },
//                   ),
//                 ),
//                 SizedBox(height: r.h(20)),
//                 Center(
//                   child: SizedBox(
//                     width: r.screenWidth * 0.6,
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.save),
//                       label: Text(LocaleHelper.tr('save')),
//                       onPressed: () {
//                         onSave(selected.join('\n'));
//                         Navigator.pop(ctx);
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class ChronicDiseasesSection extends StatelessWidget {
//   final String? disease;
//   final Function(String) onEdit;

//   const ChronicDiseasesSection({
//     super.key,
//     required this.disease,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LocaleHelper.tr('chronic_diseases'),
//           style: TextStyle(
//             fontSize: r.sp(16),
//             fontWeight: FontWeight.bold,
//             color: Theme.of(context).primaryColor,
//           ),
//         ),
//         SizedBox(height: r.h(8)),

//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(r.w(16)),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black12,
//                 blurRadius: 6,
//                 offset: Offset(0, 3),
//               ),
//             ],
//           ),
//           padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(12)),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   disease ?? LocaleHelper.tr('no_chronic_disease'),
//                   style: TextStyle(
//                     fontSize: r.sp(14),
//                     fontWeight: FontWeight.w600,
//                     color: disease != null ? Colors.black87 : Colors.grey,
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () =>
//                     _openMultiSelectBottomSheet(context, disease ?? '', onEdit),
//                 child: Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: r.w(12),
//                     vertical: r.h(6),
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(r.w(12)),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(Icons.edit, size: r.sp(16), color: Colors.blue),
//                       SizedBox(width: r.w(4)),
//                       Text(
//                         LocaleHelper.tr('edit'),
//                         style: TextStyle(
//                           fontSize: r.sp(14),
//                           fontWeight: FontWeight.bold,
//                           color: Colors.blue,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   void _openMultiSelectBottomSheet(
//     BuildContext context,
//     String current,
//     Function(String) onSave,
//   ) {
//     final r = Responsive(context);
//     final isArabic = LocaleHelper.isRTL();

//     final Set<String> selectedKeys = current
//         .split(', ')
//         .map((e) => e.trim())
//         .toSet();

//     String searchQuery = '';

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(24))),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setStateSheet) {
//           // 🔥 فلترة حسب السيرش واللغة
//           final filteredEntries = AppLookupTables.chronicDiseases.entries.where(
//             (entry) {
//               final text = isArabic ? entry.value['ar']! : entry.value['en']!;
//               return text.toLowerCase().contains(searchQuery.toLowerCase());
//             },
//           ).toList();

//           return Directionality(
//             textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//             child: Container(
//               height: r.screenHeight * 0.7,
//               padding: EdgeInsets.all(r.w(20)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// 🔹 Header
//                   Center(
//                     child: Text(
//                       LocaleHelper.tr('edit_chronic_diseases'),
//                       style: TextStyle(
//                         fontSize: r.sp(20),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),

//                   SizedBox(height: r.h(20)),

//                   /// 🔹 Search
//                   TextField(
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (query) {
//                       setStateSheet(() {
//                         searchQuery = query;
//                       });
//                     },
//                   ),

//                   SizedBox(height: r.h(16)),

//                   /// 🔹 List
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filteredEntries.length,
//                       itemBuilder: (ctx, index) {
//                         final entry = filteredEntries[index];
//                         final key = entry.key;
//                         final displayName = isArabic
//                             ? entry.value['ar']!
//                             : entry.value['en']!;
//                         final isSelected = selectedKeys.contains(key);

//                         return CheckboxListTile(
//                           title: Text(displayName),
//                           value: isSelected,
//                           controlAffinity: isArabic
//                               ? ListTileControlAffinity.leading
//                               : ListTileControlAffinity.trailing,
//                           onChanged: (value) {
//                             setStateSheet(() {
//                               if (value == true) {
//                                 selectedKeys.add(key);
//                               } else {
//                                 selectedKeys.remove(key);
//                               }
//                             });
//                           },
//                         );
//                       },
//                     ),
//                   ),

//                   SizedBox(height: r.h(20)),

//                   /// 🔥 Save Button في النص
//                   Center(
//                     child: SizedBox(
//                       width: r.screenWidth * 0.6,
//                       child: ElevatedButton.icon(
//                         icon: Icon(Icons.save),
//                         label: Text(LocaleHelper.tr('save')),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue,
//                           foregroundColor: Colors.white,
//                           padding: EdgeInsets.symmetric(vertical: r.h(12)),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(r.w(14)),
//                           ),
//                         ),
//                         onPressed: () {
//                           final selectedString = selectedKeys.join(', ');
//                           onSave(selectedString);
//                           Navigator.pop(ctx);
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
































//   void _openMultiSelectBottomSheet(
//     BuildContext context,
//     String current,
//     Function(String) onSave,
//   ) {
//     final r = Responsive(context);
//     final isArabic = LocaleHelper.isRTL();

//     // Parse current comma-separated string to Set
//     final Set<String> selectedEnglishKeys = current
//         .split(', ')
//         .map((e) => e.trim())
//         .toSet();

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(24))),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setStateSheet) => Container(
//           height: r.screenHeight * 0.7,
//           padding: EdgeInsets.all(r.w(20)),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     LocaleHelper.tr('edit_chronic_diseases'),
//                     style: TextStyle(
//                       fontSize: r.sp(20),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   IconButton(
//                     onPressed: () => Navigator.pop(ctx),
//                     icon: Icon(Icons.close, size: r.sp(24)),
//                   ),
//                 ],
//               ),
//               SizedBox(height: r.h(20)),

//               // Search
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: LocaleHelper.tr('search'),
//                   prefixIcon: Icon(Icons.search),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(r.w(12)),
//                   ),
//                 ),
//                 onChanged: (query) {
//                   setStateSheet(() {});
//                 },
//               ),
//               SizedBox(height: r.h(16)),

//               // Checkboxes
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: AppLookupTables.chronicDiseases.length,
//                   itemBuilder: (ctx, index) {
//                     final entry = AppLookupTables.chronicDiseases.entries
//                         .elementAt(index);
//                     final key = entry.key;
//                     final displayName = isArabic
//                         ? entry.value['ar']!
//                         : entry.value['en']!;
//                     final isSelected = selectedEnglishKeys.contains(key);

//                     return CheckboxListTile(
//                       title: Text(displayName),
//                       value: isSelected,
//                       onChanged: (value) {
//                         setStateSheet(() {
//                           if (value == true) {
//                             selectedEnglishKeys.add(key);
//                           } else {
//                             selectedEnglishKeys.remove(key);
//                           }
//                         });
//                       },
//                     );
//                   },
//                 ),
//               ),
//               SizedBox(height: r.h(20)),

//               // Buttons
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.cancel),
//                       label: Text(LocaleHelper.tr('cancel')),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(r.w(12)),
//                         ),
//                       ),
//                       onPressed: () => Navigator.pop(ctx),
//                     ),
//                   ),
//                   SizedBox(width: r.w(12)),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.save),
//                       label: Text(LocaleHelper.tr('save')),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(r.w(12)),
//                         ),
//                       ),
//                       onPressed: () {
//                         final selectedString = selectedEnglishKeys.join(', ');
//                         onSave(selectedString);
//                         Navigator.pop(ctx);
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
