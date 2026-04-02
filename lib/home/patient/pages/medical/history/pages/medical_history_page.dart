
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/patient_surgery_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class MedicalHistoryPage extends StatefulWidget {
  const MedicalHistoryPage({super.key});

  @override
  State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
}

class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
  String? chronicDisease;
  String? allergy;
  String? userId;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    userId = await AuthSession.getCurrentUserId();

    if (userId != null) {
      chronicDisease =
          FakeMedicalHistoryService.getChronicDiseases(userId!);
      allergy =
          FakeMedicalHistoryService.getAllergies(userId!);
    }

    await SurgeriesNotifier.loadAll();

    setState(() {
      _loaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    if (!_loaded) {
      return Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(res.w(16)),
      child: Column(
        children: [
          ChronicDiseasesSection(
            disease: chronicDisease?.isNotEmpty == true ? chronicDisease : null,
            onEdit: (v) async {
              if (userId != null) {
                FakeMedicalHistoryService.setChronicDiseases(userId!, v);
                setState(() => chronicDisease = v);
              }
            },
          ),

          SizedBox(height: res.h(12)),

          AllergiesSection(
            allergy: allergy?.isNotEmpty == true ? allergy : null,
            onEdit: (v) async {
              if (userId != null) {
                FakeMedicalHistoryService.setAllergies(userId!, v);
                setState(() => allergy = v);
              }
            },
          ),

          SizedBox(height: res.h(12)),

          ValueListenableBuilder<List<SurgeryModel>>(
            valueListenable: SurgeriesNotifier.surgeries,
            builder: (_, allSurgeries, __) {
              final patientSurgeries = allSurgeries
                  .where((s) => s.patientId == userId)
                  .toList();

              return Container(
                width: double.infinity,
                padding: EdgeInsets.all(res.w(16)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(res.w(16)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocaleHelper.tr('surgery_history'),
                      style: TextStyle(
                        fontSize: res.sp(16),
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: res.h(12)),
                    if (patientSurgeries.isEmpty)
                      Text(
                        LocaleHelper.tr('no_surgeries'),
                        style: TextStyle(
                          fontSize: res.sp(13),
                          color: Colors.grey,
                        ),
                      )
                    else
                      Column(
                        children: patientSurgeries
                            .map((s) => PatientSurgeryCardWidget(
                                  surgery: s,
                                  resp: res,
                                ))
                            .toList(),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}



















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/patient_surgery_card_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   String? userId;

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   Future<void> _init() async {
//     userId = await AuthSession.getCurrentUserId();

//     if (userId != null) {
//       chronicDisease =
//           FakeMedicalHistoryService.getChronicDiseases(userId!);
//       allergy =
//           FakeMedicalHistoryService.getAllergies(userId!);
//     }

//     await SurgeriesNotifier.loadAll();
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);

//     return SingleChildScrollView(
//       padding: EdgeInsets.all(res.w(16)),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(
//             disease: chronicDisease,
//             onEdit: (v) async {
//               if (userId != null) {
//                 FakeMedicalHistoryService.setChronicDiseases(
//                     userId!, v);
//                 setState(() => chronicDisease = v);
//               }
//             },
//           ),

//           SizedBox(height: res.h(12)),

//           AllergiesSection(
//             allergy: allergy,
//             onEdit: (v) async {
//               if (userId != null) {
//                 FakeMedicalHistoryService.setAllergies(
//                     userId!, v);
//                 setState(() => allergy = v);
//               }
//             },
//           ),

//           SizedBox(height: res.h(12)),

//           ValueListenableBuilder<List<SurgeryModel>>(
//             valueListenable: SurgeriesNotifier.surgeries,
//             builder: (_, allSurgeries, __) {
//               final patientSurgeries = allSurgeries
//                   .where((s) => s.patientId == userId)
//                   .toList();

//               return Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(res.w(16)),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                       BorderRadius.circular(res.w(16)),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       LocaleHelper.tr('surgery_history'),
//                       style: TextStyle(
//                         fontSize: res.sp(16),
//                         fontWeight: FontWeight.bold,
//                         color:
//                             Theme.of(context).primaryColor,
//                       ),
//                     ),
//                     SizedBox(height: res.h(12)),
//                     if (patientSurgeries.isEmpty)
//                       Text(
//                         LocaleHelper.tr('no_surgeries'),
//                         style: TextStyle(
//                           fontSize: res.sp(13),
//                           color: Colors.grey,
//                         ),
//                       )
//                     else
//                       Column(
//                         children: patientSurgeries
//                             .map((s) =>
//                                 PatientSurgeryCardWidget(
//                                   surgery: s,
//                                   resp: res,
//                                 ))
//                             .toList(),
//                       ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }


















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/patient_surgery_card_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/core/services/patient/notifiers/surgeries_notifier.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   String? userId;

//   @override
//   void initState() {
//     super.initState();
//     _init();
//   }

//   Future<void> _init() async {
//     userId = await AuthSession.getCurrentUserId();

//     if (userId != null) {
//       chronicDisease =
//           FakeMedicalHistoryService.getChronicDiseases(userId!);
//       allergy =
//           FakeMedicalHistoryService.getAllergies(userId!);
//     }

// await SurgeriesNotifier.loadAll();    setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);

//     return SingleChildScrollView(
//       padding: EdgeInsets.all(res.w(16)),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(
//             disease: chronicDisease,
//             onEdit: (v) async {
//               if (userId != null) {
//                 FakeMedicalHistoryService.setChronicDiseases(
//                     userId!, v);
//                 setState(() =>
//                     chronicDisease = v.isEmpty ? null : v);
//               }
//             },
//           ),

//           SizedBox(height: res.h(12)),

//           AllergiesSection(
//             allergy: allergy,
//             onEdit: (v) async {
//               if (userId != null) {
//                 FakeMedicalHistoryService.setAllergies(
//                     userId!, v);
//                 setState(() =>
//                     allergy = v.isEmpty ? null : v);
//               }
//             },
//           ),

//           SizedBox(height: res.h(12)),

//           /// 🔥 Surgery History
//           ValueListenableBuilder<List<SurgeryModel>>(
//             valueListenable: SurgeriesNotifier.surgeries,
//             builder: (_, allSurgeries, __) {
//               final patientSurgeries = allSurgeries
//                   .where((s) => s.patientId == userId)
//                   .toList();

//               return Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(res.w(16)),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                       BorderRadius.circular(res.w(16)),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       LocaleHelper.tr('surgery_history'),
//                       style: TextStyle(
//                         fontSize: res.sp(16),
//                         fontWeight: FontWeight.bold,
//                         color:
//                             Theme.of(context).primaryColor,
//                       ),
//                     ),

//                     SizedBox(height: res.h(12)),

//                     if (patientSurgeries.isEmpty)
//                       Text(
//                         LocaleHelper.tr('no_surgeries'),
//                         style: TextStyle(
//                           fontSize: res.sp(13),
//                           color: Colors.grey,
//                         ),
//                       )
//                     else
//                       Column(
//                         children: patientSurgeries
//                             .map((s) => PatientSurgeryCardWidget(
//       surgery: s,
//       resp: res,
// ))
//                             .toList(),
//                       ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }



































// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   List<SurgeryModel> surgeries = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       final fetchedChronic =
//           FakeMedicalHistoryService.getChronicDiseases(userId);
//       final fetchedAllergies =
//           FakeMedicalHistoryService.getAllergies(userId);

//       final allSurgeries =
//           await DoctorSurgeriesService().getAllSurgeries();

//       final patientSurgeries =
//           allSurgeries.where((s) => s.patientId == userId).toList();

//       setState(() {
//         chronicDisease =
//             fetchedChronic.isNotEmpty ? fetchedChronic : null;
//         allergy =
//             fetchedAllergies.isNotEmpty ? fetchedAllergies : null;
//         surgeries = patientSurgeries;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);
//     final isArabic =
//         Localizations.localeOf(context).languageCode == 'ar';

//     return Directionality(
//       textDirection:
//           isArabic ? TextDirection.rtl : TextDirection.ltr,
//       child: SingleChildScrollView(
//         padding: EdgeInsets.all(res.w(16)),
//         child: Column(
//           children: [
//             ChronicDiseasesSection(
//               disease: chronicDisease,
//               onEdit: (v) async {
//                 final userId =
//                     await AuthSession.getCurrentUserId();
//                 if (userId != null) {
//                   FakeMedicalHistoryService.setChronicDiseases(
//                       userId, v);
//                   setState(() =>
//                       chronicDisease = v.isEmpty ? null : v);
//                 }
//               },
//             ),
//             SizedBox(height: res.h(12)),

//             AllergiesSection(
//               allergy: allergy,
//               onEdit: (v) async {
//                 final userId =
//                     await AuthSession.getCurrentUserId();
//                 if (userId != null) {
//                   FakeMedicalHistoryService.setAllergies(
//                       userId, v);
//                   setState(
//                       () => allergy = v.isEmpty ? null : v);
//                 }
//               },
//             ),
//             SizedBox(height: res.h(12)),

//             /// 🔵 Surgery History Card
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(res.w(16)),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius:
//                     BorderRadius.circular(res.w(16)),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 6,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: isArabic
//                     ? CrossAxisAlignment.end
//                     : CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     LocaleHelper.tr('surgery_history'),
//                     style: TextStyle(
//                       fontSize: res.sp(16),
//                       fontWeight: FontWeight.bold,
//                       color:
//                           Theme.of(context).primaryColor,
//                     ),
//                   ),

//                   SizedBox(height: res.h(12)),

//                   if (surgeries.isEmpty)
//                     Text(
//                       LocaleHelper.tr('no_surgeries'),
//                       style: TextStyle(
//                         fontSize: res.sp(13),
//                         color: Colors.grey,
//                       ),
//                     )
//                   else
//                     Column(
//                       children: surgeries.map((s) {
//                         return SurgeryCardWidget(
//                           surgery: s,
//                           resp: res, onUpdated: () {  },
//                         );
//                       }).toList(),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }















// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   List<SurgeryModel> surgeries = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       // بيانات المريض
//       final fetchedChronic = FakeMedicalHistoryService.getChronicDiseases(userId);
//       final fetchedAllergies = FakeMedicalHistoryService.getAllergies(userId);

//       // جميع العمليات من DoctorSurgeriesService
//       final allSurgeries = await DoctorSurgeriesService().getAllSurgeries();

//       // فلترة العمليات الخاصة بالمريض الحالي
//       final patientSurgeries = allSurgeries.where((s) => s.patientId == userId).toList();

//       setState(() {
//         chronicDisease = fetchedChronic.isNotEmpty ? fetchedChronic : null;
//         allergy = fetchedAllergies.isNotEmpty ? fetchedAllergies : null;
//         surgeries = patientSurgeries;
//       });
//     }
//   }

//   // تحديث الصفحة لو حصل تعديل من صفحة الدكتور
//   void _refresh() {
//     _loadData();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);

//     return SingleChildScrollView(
//       padding: EdgeInsets.all(res.w(16)),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(
//             disease: chronicDisease,
//             onEdit: (v) async {
//               final userId = await AuthSession.getCurrentUserId();
//               if (userId != null) {
//                 FakeMedicalHistoryService.setChronicDiseases(userId, v);
//                 setState(() => chronicDisease = v.isEmpty ? null : v);
//               }
//             },
//           ),
//           SizedBox(height: res.h(12)),

//           AllergiesSection(
//             allergy: allergy,
//             onEdit: (v) async {
//               final userId = await AuthSession.getCurrentUserId();
//               if (userId != null) {
//                 FakeMedicalHistoryService.setAllergies(userId, v);
//                 setState(() => allergy = v.isEmpty ? null : v);
//               }
//             },
//           ),
//           SizedBox(height: res.h(12)),

//           // عرض العمليات الجراحية فقط للمريض مع بيانات الدكتور
//           Column(
//             children: surgeries.map((surgery) {
//               return SurgeryCardWidget(
//                 surgery: surgery,
//                 resp: res,
//                 onUpdated: _refresh, // يحدث الصفحة لو الدكتور عدل الكارت
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }











// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   List<SurgeryModel> surgeries = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       final fetchedChronic =
//           FakeMedicalHistoryService.getChronicDiseases(userId);
//       final fetchedAllergies =
//           FakeMedicalHistoryService.getAllergies(userId);
//       final fetchedSurgeries =
//           FakeMedicalHistoryService.getSurgeries(userId);

//       setState(() {
//         chronicDisease =
//             fetchedChronic.isNotEmpty ? fetchedChronic : null;
//         allergy =
//             fetchedAllergies.isNotEmpty ? fetchedAllergies : null;
//         surgeries = List<SurgeryModel>.from(fetchedSurgeries);
//       });
//     }
//   }

//   Future<void> _editChronic(String v) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.setChronicDiseases(userId, v);
//       setState(() => chronicDisease = v.isEmpty ? null : v);
//     }
//   }

//   Future<void> _editAllergy(String v) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.setAllergies(userId, v);
//       setState(() => allergy = v.isEmpty ? null : v);
//     }
//   }

//   Future<void> _addSurgery(SurgeryModel s) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.addSurgery(userId, s);
//       setState(() => surgeries.add(s));
//     }
//   }

//   Future<void> _editSurgery(int i, SurgeryModel s) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.updateSurgery(userId, i, s);
//       setState(() => surgeries[i] = s);
//     }
//   }

//   Future<void> _removeSurgery(int i) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.removeSurgery(userId, i);
//       setState(() => surgeries.removeAt(i));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);

//     return SingleChildScrollView(
//       padding: EdgeInsets.all(res.w(16)),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(
//             disease: chronicDisease,
//             onEdit: _editChronic,
//           ),
//           SizedBox(height: res.h(12)),

//           AllergiesSection(
//             allergy: allergy,
//             onEdit: _editAllergy,
//           ),
//           SizedBox(height: res.h(12)),

//           // SurgeriesSection(
//           //   surgeries: surgeries,
//           //   onAdd: _addSurgery,
//           //   onEdit: _editSurgery,
//           //   onRemove: _removeSurgery,
//           // ),
//         ],
//       ),
//     );
//   }
// }














// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/core/session/auth_session.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/allergies_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/chronic_diseases_section.dart';
// import 'package:ehr_app/home/patient/pages/medical/history/widgets/surgeries_section.dart';
// import 'package:ehr_app/core/services/patient/fake_medical_history_service.dart';

// class MedicalHistoryPage extends StatefulWidget {
//   const MedicalHistoryPage({super.key});

//   @override
//   State<MedicalHistoryPage> createState() => _MedicalHistoryPageState();
// }

// class _MedicalHistoryPageState extends State<MedicalHistoryPage> {
//   String? chronicDisease;
//   String? allergy;
//   List<SurgeryModel> surgeries = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       final fetchedChronic = FakeMedicalHistoryService.getChronicDiseases(
//         userId,
//       );
//       final fetchedAllergies = FakeMedicalHistoryService.getAllergies(userId);
//       final fetchedSurgeries = FakeMedicalHistoryService.getSurgeries(userId);

//       setState(() {
//         chronicDisease = fetchedChronic.isNotEmpty
//             ? fetchedChronic.first
//             : null;
//         allergy = fetchedAllergies.isNotEmpty ? fetchedAllergies.first : null;
//         surgeries = List<SurgeryModel>.from(fetchedSurgeries);
//       });
//     }
//   }

//   Future<void> _editChronic(String v) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       final list = v
//           .split(',')
//           .map((e) => e.trim())
//           .where((e) => e.isNotEmpty)
//           .toList();
//       FakeMedicalHistoryService.setChronicDiseases(userId, list);
//       setState(() => chronicDisease = v.isEmpty ? null : v);
//     }
//   }

//   Future<void> _editAllergy(String v) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       final list = v
//           .split(',')
//           .map((e) => e.trim())
//           .where((e) => e.isNotEmpty)
//           .toList();
//       FakeMedicalHistoryService.setAllergies(userId, list);
//       setState(() => allergy = v.isEmpty ? null : v);
//     }
//   }

//   Future<void> _addSurgery(SurgeryModel s) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.addSurgery(userId, s);
//       setState(() => surgeries.add(s));
//     }
//   }

//   Future<void> _editSurgery(int i, SurgeryModel s) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.updateSurgery(userId, i, s);
//       setState(() => surgeries[i] = s);
//     }
//   }

//   Future<void> _removeSurgery(int i) async {
//     final userId = await AuthSession.getCurrentUserId();
//     if (userId != null) {
//       FakeMedicalHistoryService.removeSurgery(userId, i);
//       setState(() => surgeries.removeAt(i));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final res = Responsive(context);

//     return SingleChildScrollView(
//       padding: EdgeInsets.all(res.w(16)),
//       child: Column(
//         children: [
//           ChronicDiseasesSection(disease: chronicDisease, onEdit: _editChronic),
//           SizedBox(height: res.h(12)),

//           AllergiesSection(allergy: allergy, onEdit: _editAllergy),
//           SizedBox(height: res.h(12)),

//           SurgeriesSection(
//             surgeries: surgeries,
//             onAdd: _addSurgery,
//             onEdit: _editSurgery,
//             onRemove: _removeSurgery,
//           ),
//         ],
//       ),
//     );
//   }
// }
