
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class PatientSearchBar extends StatefulWidget {
  final Function(String) onSearch;

  const PatientSearchBar({
    super.key,
    required this.onSearch,
  });

  @override
  State<PatientSearchBar> createState() => _PatientSearchBarState();
}

class _PatientSearchBarState extends State<PatientSearchBar> {
  final TextEditingController controller = TextEditingController();

  String? error;

  String _cleanInput(String value) {
    return value.replaceAll(RegExp(r'[^0-9]'), '');
  }

  void _handleSearch() {
    final value = _cleanInput(controller.text);

    if (value.length != 14) {
      setState(() {
        error = LocaleHelper.tr("ssn_must_be_14_digits");
      });
      return;
    }

    setState(() {
      error = null;
    });

    widget.onSearch(value);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: r.h(44),
                  padding: EdgeInsets.symmetric(horizontal: r.w(12)),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(r.w(12)),
                  ),
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      controller.value = controller.value.copyWith(
                        text: _cleanInput(value),
                        selection: TextSelection.collapsed(
                          offset: _cleanInput(value).length,
                        ),
                      );
                    },
                    decoration: InputDecoration(
                      hintText: LocaleHelper.tr("enter_national_id"),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

              SizedBox(width: r.w(10)),

              GestureDetector(
                onTap: _handleSearch,
                child: Container(
                  height: r.h(44),
                  padding: EdgeInsets.symmetric(horizontal: r.w(16)),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(r.w(12)),
                  ),
                  child: const Icon(Icons.search, color: Colors.white),
                ),
              ),
            ],
          ),

          if (error != null) ...[
            SizedBox(height: r.h(6)),
            Text(
              error!,
              style: TextStyle(
                color: Colors.red,
                fontSize: r.sp(12),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


















// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class PatientSearchBar extends StatefulWidget {
//   final Function(String) onSearch;

//   const PatientSearchBar({super.key, required this.onSearch});

//   @override
//   State<PatientSearchBar> createState() => _PatientSearchBarState();
// }

// class _PatientSearchBarState extends State<PatientSearchBar> {
//   final TextEditingController controller = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Directionality(
//       textDirection: LocaleHelper.getTextDirection(),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: r.h(44),
//               padding: EdgeInsets.symmetric(horizontal: r.w(12)),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(r.w(12)),
//               ),
//               child: TextField(
//                 controller: controller,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   hintText: LocaleHelper.tr("enter_national_id"),
//                   border: InputBorder.none,
//                 ),
//               ),
//             ),
//           ),

//           SizedBox(width: r.w(10)),

//           GestureDetector(
//             onTap: () => widget.onSearch(controller.text),
//             child: Container(
//               height: r.h(44),
//               padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 borderRadius: BorderRadius.circular(r.w(12)),
//               ),
//               child: const Icon(Icons.search, color: Colors.white),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }















// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class PatientSearchBar extends StatefulWidget {
//   final Function(String) onSearch;

//   const PatientSearchBar({super.key, required this.onSearch});

//   @override
//   State<PatientSearchBar> createState() => _PatientSearchBarState();
// }

// class _PatientSearchBarState extends State<PatientSearchBar> {
//   final TextEditingController controller = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     final r = Responsive(context);

//     return Row(
//       children: [
//         Expanded(
//           child: Container(
//             height: r.h(44),
//             padding: EdgeInsets.symmetric(horizontal: r.w(12)),
//             decoration: BoxDecoration(
//               color: Colors.grey.shade200,
//               borderRadius: BorderRadius.circular(r.w(12)),
//             ),
//             child: TextField(
//               controller: controller,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(
//   hintText: LocaleHelper.tr("enter_national_id"),
//   border: InputBorder.none,
// ),
//             ),
//           ),
//         ),
//         SizedBox(width: r.w(10)),
//         GestureDetector(
//           onTap: () => widget.onSearch(controller.text),
//           child: Container(
//             height: r.h(44),
//             padding: EdgeInsets.symmetric(horizontal: r.w(16)),
//             decoration: BoxDecoration(
//               color: Colors.blue,
//               borderRadius: BorderRadius.circular(r.w(12)),
//             ),
//             child: const Icon(Icons.search, color: Colors.white),
//           ),
//         )
//       ],
//     );
//   }
// }