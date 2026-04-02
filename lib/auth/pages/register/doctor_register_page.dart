
// DoctorRegisterPage.dart
import 'package:ehr_app/core/models/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';

class DoctorRegisterPage extends StatefulWidget {
  const DoctorRegisterPage({super.key});

  @override
  State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
}

class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
  final TextEditingController licenseController = TextEditingController();

  Map<String, String>? selectedSpecialty;

  bool containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  String localizedSpecialty(String storedSpecialty) {
    final match = AppLookupTables.specialties.entries.firstWhere(
      (e) =>
          e.value['en'] == storedSpecialty ||
          e.value['ar'] == storedSpecialty,
      orElse: () => MapEntry(
        'custom',
        {'en': storedSpecialty, 'ar': storedSpecialty},
      ),
    );

    return LocaleHelper.isRTL()
        ? match.value['ar']!
        : match.value['en']!;
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Scaffold(
          backgroundColor: Colors.grey[100],
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: RegisterBasePage(
                        title: LocaleHelper.tr('registerDoctorTitle'),
                        extraFieldHint: LocaleHelper.tr('medicalLicense'),
                        extraController: licenseController,
                        extraLength: 8,
                        extraErrorKey: 'licenseMustBe8Digits',

                        /// 🔥 extra UI section
                        extraSection: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: responsive.h(12)),

                            /// 🔥 specialty picker (same field style)
                            GestureDetector(
                              onTap: _showSpecialtySheet,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: responsive.w(12),
                                  vertical: responsive.h(14),
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: Colors.grey.shade400),
                                  borderRadius: BorderRadius.circular(
                                      responsive.w(12)),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      selectedSpecialty == null
                                          ? LocaleHelper.tr('specialty')
                                          : localizedSpecialty(
                                              selectedSpecialty!['en']!,
                                            ),
                                      style: TextStyle(
                                        color: selectedSpecialty == null
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
                                    ),
                                    const Icon(Icons.arrow_drop_down),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        /// 🔥 SUBMIT
                        onSubmit: ({
                          required name,
                          required extra,
                          required email,
                          required password,
                        }) async {
                          if (selectedSpecialty == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  LocaleHelper.tr('chooseSpecialty'),
                                ),
                              ),
                            );
                            return;
                          }

                          final exists =
                              FakeDoctorsService.getAllDoctors().any(
                            (d) => d.email == email,
                          );

                          if (exists) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text(LocaleHelper.tr('emailExists')),
                              ),
                            );
                            return;
                          }

                          if (!FakeDoctorsService.isLicenseRegistered(extra)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  LocaleHelper.tr(
                                      'licenseNotRegistered'),
                                ),
                              ),
                            );
                            return;
                          }

                          final licenseUsed =
                              FakeDoctorsService.getAllDoctors().any(
                            (d) => d.medicalLicense == extra,
                          );

                          if (licenseUsed) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  LocaleHelper.tr('licenseAlreadyUsed'),
                                ),
                              ),
                            );
                            return;
                          }

                          final newId =
                              DateTime.now().millisecondsSinceEpoch
                                  .toString();

                          final prefix =
                              containsArabic(name.trim()) ? 'د.' : 'DR';

                          FakeDoctorsService.addDoctor(
                            DoctorModel(
                              id: newId,
                              name: '$prefix ${name.trim()}',
                              specialty:
                                  selectedSpecialty!['en']!,
                              medicalLicense: extra,
                              email: email,
                              password: password,
                              phone: '',
                              hospital: '',
                              area: '',
                              about: '',
                              image: null,
                            ),
                          );

                          await AuthSession.login(
                            userId: newId,
                            role: UserRole.doctor,
                            rememberMe: true,
                          );

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DoctorMainScreen(doctorId: newId),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  /// 🔥 FULL MODERN BOTTOM SHEET
  void _showSpecialtySheet() {
    final r = Responsive(context);
    List<Map<String, String>> items =
        AppLookupTables.specialties.entries
            .map((e) => {
                  'en': e.value['en']!,
                  'ar': e.value['ar']!,
                })
            .toList();

    List<Map<String, String>> filtered = List.from(items);
    TextEditingController searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) {
        return GestureDetector(
          onTap: () => Navigator.pop(context), // outside close
          behavior: HitTestBehavior.opaque,
          child: StatefulBuilder(
            builder: (context, setModal) {
              final bottomPadding =
                  MediaQuery.of(context).viewInsets.bottom;

              return Directionality(
                textDirection: LocaleHelper.getTextDirection(),
                child: GestureDetector(
                  onTap: () {}, // prevent inner close
                  child: Padding(
                    padding: EdgeInsets.only(bottom: bottomPadding),
                    child: DraggableScrollableSheet(
                      initialChildSize: 0.55,
                      minChildSize: 0.3,
                      maxChildSize: 0.9,
                      builder: (_, controller) => Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(r.w(20)),
                          ),
                        ),
                        padding: EdgeInsets.all(r.w(16)),
                        child: Column(
                          children: [
                            Container(
                              width: r.w(50),
                              height: r.h(5),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            ),

                            SizedBox(height: r.h(12)),

                            Text(
                              LocaleHelper.tr('chooseSpecialty'),
                              style: TextStyle(
                                fontSize: r.sp(18),
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: r.h(12)),

                            TextField(
                              controller: searchCtrl,
                              textAlign: LocaleHelper.isRTL()
                                  ? TextAlign.right
                                  : TextAlign.left,
                              decoration: InputDecoration(
                                hintText:
                                    LocaleHelper.tr('search'),
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          r.w(12)),
                                ),
                              ),
                              onChanged: (value) {
                                setModal(() {
                                  filtered = items.where((s) {
                                    final text =
                                        LocaleHelper.isRTL()
                                            ? s['ar']!
                                            : s['en']!;

                                    return text
                                        .toLowerCase()
                                        .contains(
                                          value.toLowerCase(),
                                        );
                                  }).toList();
                                });
                              },
                            ),

                            SizedBox(height: r.h(12)),

                            Expanded(
                              child: ListView.separated(
                                controller: controller,
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    Divider(
                                      color:
                                          Colors.grey.shade300,
                                    ),
                                itemBuilder: (_, i) {
                                  final s = filtered[i];
                                  final selected =
                                      s == selectedSpecialty;

                                  return ListTile(
                                    title: Text(
                                      LocaleHelper.isRTL()
                                          ? s['ar']!
                                          : s['en']!,
                                    ),
                                    trailing: selected
                                        ? const Icon(Icons.check,
                                            color: Colors.blue)
                                        : null,
                                    onTap: () {
                                      setState(() {
                                        selectedSpecialty = s;
                                      });
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}















// // DoctorRegisterPage.dart
// import 'package:ehr_app/core/models/doctor_model.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class DoctorRegisterPage extends StatefulWidget {
//   const DoctorRegisterPage({super.key});

//   @override
//   State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
// }

// class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
//   final TextEditingController licenseController = TextEditingController();
//   Map<String, String>? selectedSpecialty;

//   String localizedSpecialty(String storedSpecialty) {
//     final match = AppLookupTables.specialties.entries.firstWhere(
//       (e) =>
//           e.value['en'] == storedSpecialty ||
//           e.value['ar'] == storedSpecialty,
//       orElse: () => MapEntry(
//         'custom',
//         {'en': storedSpecialty, 'ar': storedSpecialty},
//       ),
//     );
//     return LocaleHelper.isRTL()
//         ? match.value['ar']!
//         : match.value['en']!;
//   }

//   bool containsArabic(String text) {
//     final arabicReg = RegExp(r'[\u0600-\u06FF]');
//     return arabicReg.hasMatch(text);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, _, __) {
//         return Scaffold(
//           backgroundColor: Colors.grey[100],
//           body: SafeArea(
//             child: LayoutBuilder(
//               builder: (context, constraints) {
//                 return SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: responsive.w(0)),
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       minHeight: constraints.maxHeight,
//                     ),
//                     child: IntrinsicHeight(
//                       child: RegisterBasePage(
//                         title: LocaleHelper.tr('registerDoctorTitle'),
//                         extraFieldHint: LocaleHelper.tr('medicalLicense'),
//                         extraController: licenseController,
//                         extraLength: 8,
//                         extraErrorKey: 'licenseMustBe8Digits',

//                         extraSection: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(height: responsive.h(12)),

//                             /// Specialty picker
//                             GestureDetector(
//                               onTap: () {
//                                 showModalBottomSheet(
//                                   context: context,
//                                   isScrollControlled: true,
//                                   backgroundColor: Colors.transparent,
//                                   builder: (_) {
//                                     final searchController =
//                                         TextEditingController();

//                                     List<Map<String, String>> filtered =
//                                         AppLookupTables.specialties.entries
//                                             .map((e) => {
//                                                   'en': e.value['en']!,
//                                                   'ar': e.value['ar']!,
//                                                 })
//                                             .toList();

//                                     return StatefulBuilder(
//                                       builder: (context, setModalState) {
//                                         return DraggableScrollableSheet(
//                                           initialChildSize: 0.5,
//                                           minChildSize: 0.3,
//                                           maxChildSize: 0.9,
//                                           builder: (_, controller) {
//                                             return Container(
//                                               color: Colors.white,
//                                               child: Column(
//                                                 children: [
//                                                   TextField(
//                                                     controller:
//                                                         searchController,
//                                                     onChanged: (value) {
//                                                       setModalState(() {
//                                                         filtered = AppLookupTables
//                                                             .specialties.entries
//                                                             .map((e) => {
//                                                                   'en': e.value['en']!,
//                                                                   'ar': e.value['ar']!,
//                                                                 })
//                                                             .where((s) =>
//                                                                 (LocaleHelper
//                                                                         .isRTL()
//                                                                     ? s['ar']!
//                                                                     : s['en']!)
//                                                                     .toLowerCase()
//                                                                     .contains(value
//                                                                         .toLowerCase()))
//                                                             .toList();
//                                                       });
//                                                     },
//                                                   ),
//                                                   Expanded(
//                                                     child: ListView.builder(
//                                                       itemCount:
//                                                           filtered.length,
//                                                       itemBuilder:
//                                                           (context, index) {
//                                                         final s =
//                                                             filtered[index];
//                                                         final isSelected =
//                                                             s ==
//                                                                 selectedSpecialty;

//                                                         return ListTile(
//                                                           title: Text(
//                                                             LocaleHelper
//                                                                     .isRTL()
//                                                                 ? s['ar']!
//                                                                 : s['en']!,
//                                                           ),
//                                                           trailing: isSelected
//                                                               ? const Icon(
//                                                                   Icons.check)
//                                                               : null,
//                                                           onTap: () {
//                                                             setState(() {
//                                                               selectedSpecialty =
//                                                                   s;
//                                                             });
//                                                             Navigator.pop(
//                                                                 context);
//                                                           },
//                                                         );
//                                                       },
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           },
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: responsive.w(12),
//                                   vertical: responsive.h(14),
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   border: Border.all(
//                                       color: Colors.grey.shade400),
//                                   borderRadius: BorderRadius.circular(
//                                       responsive.w(12)),
//                                 ),
//                                 child: Text(
//                                   selectedSpecialty == null
//                                       ? LocaleHelper.tr('specialty')
//                                       : localizedSpecialty(
//                                           selectedSpecialty!['en']!,
//                                         ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         /// ✅ FIXED ON SUBMIT (MODEL BASED)
//                         onSubmit: ({
//                           required name,
//                           required extra,
//                           required email,
//                           required password,
//                         }) async {
//                           if (selectedSpecialty == null) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   LocaleHelper.tr('chooseSpecialty'),
//                                 ),
//                               ),
//                             );
//                             return;
//                           }

//                           /// check email (MODEL SAFE)
//                           final exists =
//                               FakeDoctorsService.getAllDoctors().any(
//                             (d) => d.email == email,
//                           );

//                           if (exists) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content:
//                                     Text(LocaleHelper.tr('emailExists')),
//                               ),
//                             );
//                             return;
//                           }

//                           /// check license exists
//                           if (!FakeDoctorsService.isLicenseRegistered(extra)) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   LocaleHelper.tr('licenseNotRegistered'),
//                                 ),
//                               ),
//                             );
//                             return;
//                           }

//                           /// check license used
//                           final licenseUsed =
//                               FakeDoctorsService.getAllDoctors().any(
//                             (d) => d.medicalLicense == extra,
//                           );

//                           if (licenseUsed) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   LocaleHelper.tr('licenseAlreadyUsed'),
//                                 ),
//                               ),
//                             );
//                             return;
//                           }

//                           final newId =
//                               DateTime.now().millisecondsSinceEpoch.toString();

//                           final prefix =
//                               containsArabic(name.trim()) ? 'د.' : 'DR';
//                           final fullName = '$prefix ${name.trim()}';

//                           FakeDoctorsService.addDoctor(
//                             DoctorModel(
//                               id: newId,
//                               name: fullName,
//                               specialty: selectedSpecialty!['en']!,
//                               medicalLicense: extra,
//                               email: email,
//                               password: password,
//                               phone: '',
//                               hospital: '',
//                               area: '',
//                               about: '',
//                               image: null,
//                             ),
//                           );

//                           await AuthSession.login(
//                             userId: newId,
//                             role: UserRole.doctor,
//                             rememberMe: true,
//                           );

//                           Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   DoctorMainScreen(doctorId: newId),
//                             ),
//                             (route) => false,
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

















// // DoctorRegisterPage.dart
// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class DoctorRegisterPage extends StatefulWidget {
//   const DoctorRegisterPage({super.key});

//   @override
//   State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
// }

// class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
//   final TextEditingController licenseController = TextEditingController();
//   Map<String, String>? selectedSpecialty;

//   String localizedSpecialty(String storedSpecialty) {
//     final match = AppLookupTables.specialties.entries.firstWhere(
//       (e) => e.value['en'] == storedSpecialty || e.value['ar'] == storedSpecialty,
//       orElse: () => MapEntry('custom', {'en': storedSpecialty, 'ar': storedSpecialty}),
//     );
//     return LocaleHelper.isRTL() ? match.value['ar']! : match.value['en']!;
//   }

//   bool containsArabic(String text) {
//     final arabicReg = RegExp(r'[\u0600-\u06FF]');
//     return arabicReg.hasMatch(text);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, _, __) {
//         return Scaffold(
//           backgroundColor: Colors.grey[100],
//           body: SafeArea(
//             child: LayoutBuilder(
//               builder: (context, constraints) {
//                 return SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: responsive.w(0)),
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       minHeight: constraints.maxHeight,
//                     ),
//                     child: IntrinsicHeight(
//                       child: RegisterBasePage(
//                         title: LocaleHelper.tr('registerDoctorTitle'),
//                         extraFieldHint: LocaleHelper.tr('medicalLicense'),
//                         extraController: licenseController,
//                         extraLength: 8,
//                         extraErrorKey: 'licenseMustBe8Digits',
//                         extraSection: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(height: responsive.h(12)),
//                             GestureDetector(
//                               onTap: () {
//                                 showModalBottomSheet(
//                                   context: context,
//                                   isScrollControlled: true,
//                                   backgroundColor: Colors.transparent,
//                                   builder: (_) {
//                                     final searchController = TextEditingController();
//                                     List<Map<String, String>> filteredSpecialties =
//                                         AppLookupTables.specialties.entries
//                                             .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//                                             .toList();

//                                     return StatefulBuilder(
//                                       builder: (context, setModalState) {
//                                         final bottomPadding =
//                                             MediaQuery.of(context).viewInsets.bottom;

//                                         return Padding(
//                                           padding: EdgeInsets.only(bottom: bottomPadding),
//                                           child: DraggableScrollableSheet(
//                                             initialChildSize: 0.5,
//                                             minChildSize: 0.3,
//                                             maxChildSize: 0.9,
//                                             builder: (_, controller) => Directionality(
//                                               textDirection: LocaleHelper.isRTL()
//                                                   ? TextDirection.rtl
//                                                   : TextDirection.ltr,
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   color: Colors.white,
//                                                   borderRadius: BorderRadius.vertical(
//                                                     top: Radius.circular(responsive.w(20)),
//                                                   ),
//                                                 ),
//                                                 padding: EdgeInsets.all(responsive.w(16)),
//                                                 child: Column(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   children: [
//                                                     Center(
//                                                       child: Container(
//                                                         width: 50,
//                                                         height: 5,
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.grey.shade300,
//                                                           borderRadius: BorderRadius.circular(10),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     Text(
//                                                       LocaleHelper.tr('chooseSpecialty'),
//                                                       style: TextStyle(
//                                                         fontSize: responsive.sp(18),
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     TextField(
//                                                       controller: searchController,
//                                                       textAlign: LocaleHelper.isRTL()
//                                                           ? TextAlign.right
//                                                           : TextAlign.left,
//                                                       decoration: InputDecoration(
//                                                         hintText: LocaleHelper.tr('searchSpecialty'),
//                                                         prefixIcon: Icon(Icons.search),
//                                                         border: OutlineInputBorder(
//                                                           borderRadius: BorderRadius.circular(responsive.w(12)),
//                                                           borderSide: BorderSide(color: Colors.grey.shade400),
//                                                         ),
//                                                         contentPadding: EdgeInsets.symmetric(
//                                                           vertical: responsive.h(10),
//                                                           horizontal: responsive.w(12),
//                                                         ),
//                                                       ),
//                                                       onChanged: (value) {
//                                                         setModalState(() {
//                                                           filteredSpecialties = AppLookupTables
//                                                               .specialties.entries
//                                                               .map((e) => {
//                                                                     'en': e.value['en']!,
//                                                                     'ar': e.value['ar']!
//                                                                   })
//                                                               .where((s) => (LocaleHelper.isRTL()
//                                                                       ? s['ar']!
//                                                                       : s['en']!)
//                                                                   .toLowerCase()
//                                                                   .contains(value.toLowerCase()))
//                                                               .toList();
//                                                         });
//                                                       },
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     Expanded(
//                                                       child: filteredSpecialties.isEmpty
//                                                           ? Center(
//                                                               child: Text(
//                                                                 LocaleHelper.tr('noResultsFound'),
//                                                                 style: TextStyle(
//                                                                   color: Colors.grey,
//                                                                   fontSize: responsive.sp(14),
//                                                                 ),
//                                                               ),
//                                                             )
//                                                           : ListView.separated(
//                                                               controller: controller,
//                                                               itemCount: filteredSpecialties.length,
//                                                               separatorBuilder: (_, __) =>
//                                                                   Divider(color: Colors.grey.shade300),
//                                                               itemBuilder: (_, index) {
//                                                                 final s = filteredSpecialties[index];
//                                                                 final isSelected = s == selectedSpecialty;
//                                                                 return ListTile(
//                                                                   title: Text(
//                                                                     LocaleHelper.isRTL() ? s['ar']! : s['en']!,
//                                                                     style: TextStyle(
//                                                                       fontWeight: isSelected
//                                                                           ? FontWeight.bold
//                                                                           : FontWeight.normal,
//                                                                       color: isSelected
//                                                                           ? Colors.blueAccent
//                                                                           : Colors.black87,
//                                                                     ),
//                                                                   ),
//                                                                   trailing: isSelected
//                                                                       ? Icon(Icons.check, color: Colors.blueAccent)
//                                                                       : null,
//                                                                   onTap: () {
//                                                                     setState(() {
//                                                                       selectedSpecialty = s;
//                                                                     });
//                                                                     Navigator.pop(context);
//                                                                   },
//                                                                 );
//                                                               },
//                                                             ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: responsive.w(12),
//                                   vertical: responsive.h(14),
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   border: Border.all(color: Colors.grey.shade400),
//                                   borderRadius: BorderRadius.circular(responsive.w(12)),
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       selectedSpecialty == null
//                                           ? LocaleHelper.tr('specialty')
//                                           : localizedSpecialty(selectedSpecialty!['en']!),
//                                       style: TextStyle(
//                                         color: selectedSpecialty == null ? Colors.grey : Colors.black87,
//                                         fontSize: responsive.sp(14),
//                                       ),
//                                     ),
//                                     Icon(Icons.arrow_drop_down, color: Colors.grey),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         onSubmit: ({
//                           required name,
//                           required extra,
//                           required email,
//                           required password,
//                         }) async {
//                           if (selectedSpecialty == null) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('chooseSpecialty'))),
//                             );
//                             return;
//                           }

//                           /// check email
//                           final exists = FakeDoctorsService.getAllDoctors().any((d) => d['email'] == email);

//                           if (exists) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
//                             );
//                             return;
//                           }

//                           /// check license موجودة في السيرفر
//                           if (!FakeDoctorsService.isLicenseRegistered(extra)) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('licenseNotRegistered'))),
//                             );
//                             return;
//                           }

//                           /// check license مش مستخدمة قبل كده
//                           final licenseUsed = FakeDoctorsService.getAllDoctors()
//                               .any((d) => d['medicalLicense'] == extra);

//                           if (licenseUsed) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('licenseAlreadyUsed'))),
//                             );
//                             return;
//                           }

//                           final newId = DateTime.now().millisecondsSinceEpoch.toString();

//                           /// ✅ تعديل هنا: إضافة DR أو د حسب اللغة
//                           final prefix = containsArabic(name.trim()) ? 'د.' : 'DR';
//                           final fullName = '$prefix ${name.trim()}';

//                           FakeDoctorsService.addDoctor({
//                             "id": newId,
//                             "name": fullName,
//                             "medicalLicense": extra,
//                             "specialty": selectedSpecialty!['en']!,
//                             "email": email,
//                             "password": password,
//                             "image": null,
//                           });

//                           await AuthSession.login(
//                             userId: newId,
//                             role: UserRole.doctor,
//                             rememberMe: true,
//                           );

//                           Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => DoctorMainScreen(doctorId: newId),
//                             ),
//                             (route) => false,
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }
// }



































// import 'package:flutter/material.dart';
// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/constants/app_lookup_tables.dart';

// class DoctorRegisterPage extends StatefulWidget {
//   const DoctorRegisterPage({super.key});

//   @override
//   State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
// }

// class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
//   final TextEditingController licenseController = TextEditingController();
//   Map<String, String>? selectedSpecialty;

//   String localizedSpecialty(String storedSpecialty) {
//     final match = AppLookupTables.specialties.entries.firstWhere(
//       (e) => e.value['en'] == storedSpecialty || e.value['ar'] == storedSpecialty,
//       orElse: () => MapEntry('custom', {'en': storedSpecialty, 'ar': storedSpecialty}),
//     );
//     return LocaleHelper.isRTL() ? match.value['ar']! : match.value['en']!;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return ValueListenableBuilder(
//       valueListenable: LocaleHelper.languageNotifier,
//       builder: (context, _, __) {
//         return Scaffold(
//           backgroundColor: Colors.grey[100],
//           body: SafeArea(
//             child: LayoutBuilder(
//               builder: (context, constraints) {
//                 return SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: responsive.w(0)),
//                   child: ConstrainedBox(
//                     constraints: BoxConstraints(
//                       minHeight: constraints.maxHeight,
//                     ),
//                     child: IntrinsicHeight(
//                       child: RegisterBasePage(
//                         title: LocaleHelper.tr('registerDoctorTitle'),
//                         extraFieldHint: LocaleHelper.tr('medicalLicense'),
//                         extraController: licenseController,
//                         extraLength: 8,
//                         extraErrorKey: 'licenseMustBe8Digits',
//                         extraSection: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(height: responsive.h(12)),
//                             GestureDetector(
//                               onTap: () {
//                                 showModalBottomSheet(
//                                   context: context,
//                                   isScrollControlled: true,
//                                   backgroundColor: Colors.transparent,
//                                   builder: (_) {
//                                     final searchController = TextEditingController();
//                                     List<Map<String, String>> filteredSpecialties =
//                                         AppLookupTables.specialties.entries
//                                             .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
//                                             .toList();

//                                     return StatefulBuilder(
//                                       builder: (context, setModalState) {
//                                         final bottomPadding =
//                                             MediaQuery.of(context).viewInsets.bottom;

//                                         return Padding(
//                                           padding: EdgeInsets.only(bottom: bottomPadding),
//                                           child: DraggableScrollableSheet(
//                                             initialChildSize: 0.5,
//                                             minChildSize: 0.3,
//                                             maxChildSize: 0.9,
//                                             builder: (_, controller) => Directionality(
//                                               textDirection: LocaleHelper.isRTL()
//                                                   ? TextDirection.rtl
//                                                   : TextDirection.ltr,
//                                               child: Container(
//                                                 decoration: BoxDecoration(
//                                                   color: Colors.white,
//                                                   borderRadius: BorderRadius.vertical(
//                                                     top: Radius.circular(responsive.w(20)),
//                                                   ),
//                                                 ),
//                                                 padding: EdgeInsets.all(responsive.w(16)),
//                                                 child: Column(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   children: [
//                                                     Center(
//                                                       child: Container(
//                                                         width: 50,
//                                                         height: 5,
//                                                         decoration: BoxDecoration(
//                                                           color: Colors.grey.shade300,
//                                                           borderRadius: BorderRadius.circular(10),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     Text(
//                                                       LocaleHelper.tr('chooseSpecialty'),
//                                                       style: TextStyle(
//                                                         fontSize: responsive.sp(18),
//                                                         fontWeight: FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     TextField(
//                                                       controller: searchController,
//                                                       textAlign: LocaleHelper.isRTL()
//                                                           ? TextAlign.right
//                                                           : TextAlign.left,
//                                                       decoration: InputDecoration(
//                                                         hintText: LocaleHelper.tr('searchSpecialty'),
//                                                         prefixIcon: Icon(Icons.search),
//                                                         border: OutlineInputBorder(
//                                                           borderRadius: BorderRadius.circular(responsive.w(12)),
//                                                           borderSide: BorderSide(color: Colors.grey.shade400),
//                                                         ),
//                                                         contentPadding: EdgeInsets.symmetric(
//                                                           vertical: responsive.h(10),
//                                                           horizontal: responsive.w(12),
//                                                         ),
//                                                       ),
//                                                       onChanged: (value) {
//                                                         setModalState(() {
//                                                           filteredSpecialties = AppLookupTables
//                                                               .specialties.entries
//                                                               .map((e) => {
//                                                                     'en': e.value['en']!,
//                                                                     'ar': e.value['ar']!
//                                                                   })
//                                                               .where((s) => (LocaleHelper.isRTL()
//                                                                       ? s['ar']!
//                                                                       : s['en']!)
//                                                                   .toLowerCase()
//                                                                   .contains(value.toLowerCase()))
//                                                               .toList();
//                                                         });
//                                                       },
//                                                     ),
//                                                     SizedBox(height: responsive.h(12)),
//                                                     Expanded(
//                                                       child: filteredSpecialties.isEmpty
//                                                           ? Center(
//                                                               child: Text(
//                                                                 LocaleHelper.tr('noResultsFound'),
//                                                                 style: TextStyle(
//                                                                   color: Colors.grey,
//                                                                   fontSize: responsive.sp(14),
//                                                                 ),
//                                                               ),
//                                                             )
//                                                           : ListView.separated(
//                                                               controller: controller,
//                                                               itemCount: filteredSpecialties.length,
//                                                               separatorBuilder: (_, __) =>
//                                                                   Divider(color: Colors.grey.shade300),
//                                                               itemBuilder: (_, index) {
//                                                                 final s = filteredSpecialties[index];
//                                                                 final isSelected = s == selectedSpecialty;
//                                                                 return ListTile(
//                                                                   title: Text(
//                                                                     LocaleHelper.isRTL() ? s['ar']! : s['en']!,
//                                                                     style: TextStyle(
//                                                                       fontWeight: isSelected
//                                                                           ? FontWeight.bold
//                                                                           : FontWeight.normal,
//                                                                       color: isSelected
//                                                                           ? Colors.blueAccent
//                                                                           : Colors.black87,
//                                                                     ),
//                                                                   ),
//                                                                   trailing: isSelected
//                                                                       ? Icon(Icons.check, color: Colors.blueAccent)
//                                                                       : null,
//                                                                   onTap: () {
//                                                                     setState(() {
//                                                                       selectedSpecialty = s;
//                                                                     });
//                                                                     Navigator.pop(context);
//                                                                   },
//                                                                 );
//                                                               },
//                                                             ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//                               },
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: responsive.w(12),
//                                   vertical: responsive.h(14),
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   border: Border.all(color: Colors.grey.shade400),
//                                   borderRadius: BorderRadius.circular(responsive.w(12)),
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       selectedSpecialty == null
//                                           ? LocaleHelper.tr('specialty')
//                                           : localizedSpecialty(selectedSpecialty!['en']!),
//                                       style: TextStyle(
//                                         color: selectedSpecialty == null ? Colors.grey : Colors.black87,
//                                         fontSize: responsive.sp(14),
//                                       ),
//                                     ),
//                                     Icon(Icons.arrow_drop_down, color: Colors.grey),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         onSubmit: ({
//                           required name,
//                           required extra,
//                           required email,
//                           required password,
//                         }) async {
//                           if (selectedSpecialty == null) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('chooseSpecialty'))),
//                             );
//                             return;
//                           }

//                           /// check email
//                           final exists = FakeDoctorsService.getAllDoctors().any((d) => d['email'] == email);

//                           if (exists) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
//                             );
//                             return;
//                           }

//                           /// check license موجودة في السيرفر
//                           if (!FakeDoctorsService.isLicenseRegistered(extra)) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('licenseNotRegistered'))),
//                             );
//                             return;
//                           }

//                           /// check license مش مستخدمة قبل كده
//                           final licenseUsed = FakeDoctorsService.getAllDoctors()
//                               .any((d) => d['medicalLicense'] == extra);

//                           if (licenseUsed) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(LocaleHelper.tr('licenseAlreadyUsed'))),
//                             );
//                             return;
//                           }

//                           final newId = DateTime.now().millisecondsSinceEpoch.toString();
//                           final fullName = 'DR ${name.trim()}';

//                           FakeDoctorsService.addDoctor({
//                             "id": newId,
//                             "name": fullName,
//                             "medicalLicense": extra,
//                             "specialty": selectedSpecialty!['en']!,
//                             "email": email,
//                             "password": password,
//                             "image": null,
//                           });

//                           await AuthSession.login(
//                             userId: newId,
//                             role: UserRole.doctor,
//                             rememberMe: true,
//                           );

//                           Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => DoctorMainScreen(doctorId: newId),
//                             ),
//                             (route) => false,
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
































// import 'package:ehr_app/auth/base/register_base_page.dart';
// import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/doctor/doctor_main_screen.dart';
// import 'package:ehr_app/utils/locale_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class DoctorRegisterPage extends StatefulWidget {
//   const DoctorRegisterPage({super.key});

//   @override
//   State<DoctorRegisterPage> createState() => _DoctorRegisterPageState();
// }

// class _DoctorRegisterPageState extends State<DoctorRegisterPage> {
//   final TextEditingController licenseController = TextEditingController();
//   final TextEditingController specialtyController = TextEditingController();

//   Widget buildField(TextEditingController controller, String hint, Responsive responsive) {
//     return TextField(
//       controller: controller,
//       textAlign: LocaleHelper.getTextAlign(),
//       style: TextStyle(fontSize: responsive.sp(14)),
//       decoration: InputDecoration(
//         hintText: hint,
//         isDense: true,
//         contentPadding: EdgeInsets.symmetric(
//             horizontal: responsive.w(14), vertical: responsive.h(18)),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(responsive.w(10)),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final responsive = Responsive(context);

//     return RegisterBasePage(
//       title: LocaleHelper.tr('registerDoctorTitle'),
//       extraFieldHint: LocaleHelper.tr('medicalLicense'),
//       extraController: licenseController,
//       extraSection: Column(
//         children: [
//           SizedBox(height: responsive.h(12)),
//           buildField(specialtyController, LocaleHelper.tr('specialty'), responsive),
//         ],
//       ),
//       onSubmit: ({
//         required name,
//         required extra,
//         required email,
//         required password,
//       }) async {
//         final exists =
//             FakeDoctorsService.getAllDoctors().any((d) => d['email'] == email);

//         if (exists) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(LocaleHelper.tr('emailExists'))),
//           );
//           return;
//         }

//         final newId = DateTime.now().millisecondsSinceEpoch.toString();

//         FakeDoctorsService.addDoctor({
//           "id": newId,
//           "name": name,
//           "medicalLicense": extra,
//           "specialty": specialtyController.text.trim(),
//           "email": email,
//           "password": password,
//           "image": null,
//         });

//         await AuthSession.login(
//           userId: newId,
//           role: UserRole.doctor,
//           rememberMe: true,
//         );

//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => DoctorMainScreen(doctorId: newId)),
//           (route) => false,
//         );
//       },
//     );
//   }
// }







