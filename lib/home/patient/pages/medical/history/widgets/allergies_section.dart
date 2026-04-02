
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'multi_select_medical_section.dart';

class AllergiesSection extends StatelessWidget {
  final String? allergy;
  final Function(String) onEdit;

  const AllergiesSection({
    super.key,
    required this.allergy,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiSelectMedicalSection(
      title: LocaleHelper.tr('allergies'),
      emptyText: LocaleHelper.tr('no_allergies'),
      editText: LocaleHelper.tr('edit'),
      value: allergy,
      items: AppLookupTables.allergies,
      onSave: onEdit,
    );
  }
}


















// import 'package:flutter/material.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';
// import 'multi_select_medical_section.dart';

// class AllergiesSection extends StatelessWidget {
//   final String? allergy;
//   final Function(String) onEdit;

//   const AllergiesSection({
//     super.key,
//     required this.allergy,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {

//     return MultiSelectMedicalSection(
//       title: LocaleHelper.tr('allergies'),
//       emptyText: LocaleHelper.tr('no_allergies'),
//       editText: LocaleHelper.tr('edit'),
//       value: allergy,
//       items: AppLookupTables.allergies,
//       onSave: onEdit,
//     );
//   }
// }

















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class AllergiesSection extends StatelessWidget {
//   final String? allergy;
//   final Function(String) onEdit;

//   const AllergiesSection({
//     super.key,
//     required this.allergy,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LocaleHelper.tr('allergies'),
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
//           padding: EdgeInsets.symmetric(
//             horizontal: r.w(12),
//             vertical: r.h(12),
//           ),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   allergy ?? LocaleHelper.tr('no_allergies'),
//                   style: TextStyle(
//                     fontSize: r.sp(14),
//                     fontWeight: FontWeight.w600,
//                     color: allergy != null
//                         ? Colors.black87
//                         : Colors.grey,
//                   ),
//                 ),
//               ),

//               GestureDetector(
//                 onTap: () => _openMultiSelectBottomSheet(
//                     context, allergy ?? '', onEdit),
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
//                       Icon(
//                         Icons.edit,
//                         size: r.sp(16),
//                         color: Colors.blue,
//                       ),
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

//           /// 🔍 فلترة حسب البحث
//           final filtered = AppLookupTables.allergies
//               .where((item) =>
//                   item.toLowerCase().contains(searchQuery.toLowerCase()))
//               .toList();

//           return Container(
//             height: r.screenHeight * 0.7,
//             padding: EdgeInsets.all(r.w(20)),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [

//                 /// 🔹 Header
//                 Center(
//                   child: Text(
//                     LocaleHelper.tr('edit_allergies'),
//                     style: TextStyle(
//                       fontSize: r.sp(20),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: r.h(20)),

//                 /// 🔹 Search
//                 TextField(
//                   decoration: InputDecoration(
//                     hintText: LocaleHelper.tr('search'),
//                     prefixIcon: Icon(Icons.search),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(r.w(12)),
//                     ),
//                   ),
//                   onChanged: (query) {
//                     setStateSheet(() {
//                       searchQuery = query;
//                     });
//                   },
//                 ),

//                 SizedBox(height: r.h(16)),

//                 /// 🔹 List
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: filtered.length,
//                     itemBuilder: (ctx, index) {

//                       final item = filtered[index];
//                       final isSelected = selected.contains(item);

//                       return CheckboxListTile(
//                         title: Text(item),
//                         value: isSelected,
//                         onChanged: (value) {
//                           setStateSheet(() {
//                             if (value == true) {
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

//                 /// 🔥 Save Button
//                 Center(
//                   child: SizedBox(
//                     width: r.screenWidth * 0.6,
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.save),
//                       label: Text(LocaleHelper.tr('save')),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                         foregroundColor: Colors.white,
//                         padding: EdgeInsets.symmetric(
//                             vertical: r.h(12)),
//                         shape: RoundedRectangleBorder(
//                           borderRadius:
//                               BorderRadius.circular(r.w(14)),
//                         ),
//                       ),
//                       onPressed: () {

//                         /// 🔥 نحول الاختيارات لـ String
//                         final result = selected.join('\n');

//                         onSave(result);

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

// class AllergiesSection extends StatelessWidget {
//   final String? allergy;
//   final Function(String) onEdit;

//   const AllergiesSection({
//     super.key,
//     required this.allergy,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LocaleHelper.tr('allergies'),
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
//                   allergy ?? LocaleHelper.tr('no_allergies'),
//                   style: TextStyle(
//                     fontSize: r.sp(14),
//                     fontWeight: FontWeight.w600,
//                     color: allergy != null ? Colors.black87 : Colors.grey,
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () =>
//                     _openMultiSelectBottomSheet(context, allergy ?? '', onEdit),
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
//           /// 🔥 فلترة حسب السيرش + اللغة
//           final filteredEntries = AppLookupTables.allergies.entries.where((
//             entry,
//           ) {
//             final text = isArabic ? entry.value['ar']! : entry.value['en']!;
//             return text.toLowerCase().contains(searchQuery.toLowerCase());
//           }).toList();

//           return Directionality(
//             textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
//             child: Container(
//               height: r.screenHeight * 0.7,
//               padding: EdgeInsets.all(r.w(20)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// 🔹 Header (في النص)
//                   Center(
//                     child: Text(
//                       LocaleHelper.tr('edit_allergies'),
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

//                   /// 🔥 Save في النص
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
//                     LocaleHelper.tr('edit_allergies'),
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
//                   itemCount: AppLookupTables.allergies.length,
//                   itemBuilder: (ctx, index) {
//                     final entry = AppLookupTables.allergies.entries.elementAt(
//                       index,
//                     );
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
