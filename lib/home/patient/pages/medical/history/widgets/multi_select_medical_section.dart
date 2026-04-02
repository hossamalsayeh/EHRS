
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MultiSelectMedicalSection extends StatelessWidget {
  final String title;
  final String emptyText;
  final String editText;
  final String? value;
  final List<String> items;
  final Function(String) onSave;

  const MultiSelectMedicalSection({
    super.key,
    required this.title,
    required this.emptyText,
    required this.editText,
    required this.items,
    required this.onSave,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final displayValue = value != null && value!.isNotEmpty ? value! : emptyText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: r.sp(16),
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        SizedBox(height: r.h(8)),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(r.w(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(
            horizontal: r.w(12),
            vertical: r.h(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  displayValue,
                  style: TextStyle(
                    fontSize: r.sp(14),
                    fontWeight: FontWeight.w600,
                    color: value != null && value!.isNotEmpty
                        ? Colors.black87
                        : Colors.grey,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _openBottomSheet(context),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: r.w(12),
                    vertical: r.h(6),
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(r.w(12)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit,
                        size: r.sp(16),
                        color: Colors.blue,
                      ),
                      SizedBox(width: r.w(4)),
                      Text(
                        editText,
                        style: TextStyle(
                          fontSize: r.sp(14),
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openBottomSheet(BuildContext context) {
    final r = Responsive(context);
    final isArabic = LocaleHelper.isRTL();

    final Set<String> selected = value == null || value!.isEmpty
        ? {}
        : value!.split('\n').toSet();

    String search = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(r.w(24))),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateSheet) {
          final filtered = items
              .where((e) => e.toLowerCase().contains(search.toLowerCase()))
              .toList();

          return Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Container(
              height: r.screenHeight * 0.7,
              padding: EdgeInsets.all(r.w(20)),
              child: Column(
                children: [
                  Center(
                    child: Text(
                      editText,
                      style: TextStyle(
                        fontSize: r.sp(20),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: r.h(20)),
                  TextField(
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr('search'),
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(r.w(12)),
                      ),
                    ),
                    onChanged: (v) {
                      setStateSheet(() {
                        search = v;
                      });
                    },
                  ),
                  SizedBox(height: r.h(16)),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (ctx, i) {
                        final item = filtered[i];
                        final isSelected = selected.contains(item);

                        return CheckboxListTile(
                          title: Text(item),
                          value: isSelected,
                          controlAffinity: isArabic
                              ? ListTileControlAffinity.leading
                              : ListTileControlAffinity.trailing,
                          onChanged: (v) {
                            setStateSheet(() {
                              if (v == true) {
                                selected.add(item);
                              } else {
                                selected.remove(item);
                              }
                            });
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(height: r.h(20)),
                  Center(
                    child: SizedBox(
                      width: r.screenWidth * 0.6,
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.save),
                        label: Text(LocaleHelper.tr('save')),
                        onPressed: () {
                          final result = selected.join('\n');
                          onSave(result);
                          Navigator.pop(ctx);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


















// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class MultiSelectMedicalSection extends StatelessWidget {
//   final String title;
//   final String emptyText;
//   final String editText;
//   final String? value;
//   final List<String> items;
//   final Function(String) onSave;

//   const MultiSelectMedicalSection({
//     super.key,
//     required this.title,
//     required this.emptyText,
//     required this.editText,
//     required this.items,
//     required this.onSave,
//     this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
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
//                   value ?? emptyText,
//                   style: TextStyle(
//                     fontSize: r.sp(14),
//                     fontWeight: FontWeight.w600,
//                     color: value != null
//                         ? Colors.black87
//                         : Colors.grey,
//                   ),
//                 ),
//               ),

//               GestureDetector(
//                 onTap: () => _openBottomSheet(context),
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
//                         editText,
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

//   void _openBottomSheet(BuildContext context) {

//     final r = Responsive(context);
//     final isArabic = LocaleHelper.isRTL();

//     final Set<String> selected = value == null || value!.isEmpty
//         ? {}
//         : value!.split('\n').toSet();

//     String search = '';

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius:
//             BorderRadius.vertical(top: Radius.circular(r.w(24))),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setStateSheet) {

//           final filtered = items
//               .where((e) =>
//                   e.toLowerCase().contains(search.toLowerCase()))
//               .toList();

//           return Directionality(
//             textDirection:
//                 isArabic ? TextDirection.rtl : TextDirection.ltr,

//             child: Container(
//               height: r.screenHeight * 0.7,
//               padding: EdgeInsets.all(r.w(20)),
//               child: Column(
//                 children: [

//                   Center(
//                     child: Text(
//                       editText,
//                       style: TextStyle(
//                         fontSize: r.sp(20),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),

//                   SizedBox(height: r.h(20)),

//                   TextField(
//                     decoration: InputDecoration(
//                       hintText: LocaleHelper.tr('search'),
//                       prefixIcon: Icon(Icons.search),
//                       border: OutlineInputBorder(
//                         borderRadius:
//                             BorderRadius.circular(r.w(12)),
//                       ),
//                     ),
//                     onChanged: (v) {
//                       setStateSheet(() {
//                         search = v;
//                       });
//                     },
//                   ),

//                   SizedBox(height: r.h(16)),

//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: filtered.length,
//                       itemBuilder: (ctx, i) {

//                         final item = filtered[i];
//                         final isSelected =
//                             selected.contains(item);

//                         return CheckboxListTile(
//                           title: Text(item),
//                           value: isSelected,
//                           controlAffinity: isArabic
//                               ? ListTileControlAffinity.leading
//                               : ListTileControlAffinity.trailing,
//                           onChanged: (v) {
//                             setStateSheet(() {
//                               if (v == true) {
//                                 selected.add(item);
//                               } else {
//                                 selected.remove(item);
//                               }
//                             });
//                           },
//                         );
//                       },
//                     ),
//                   ),

//                   SizedBox(height: r.h(20)),

//                   Center(
//                     child: SizedBox(
//                       width: r.screenWidth * 0.6,
//                       child: ElevatedButton.icon(
//                         icon: Icon(Icons.save),
//                         label: Text(LocaleHelper.tr('save')),
//                         onPressed: () {

//                           final result =
//                               selected.join('\n');

//                           onSave(result);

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




