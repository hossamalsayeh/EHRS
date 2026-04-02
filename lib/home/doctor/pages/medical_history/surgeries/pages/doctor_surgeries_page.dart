import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/patient/surgeries_service.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorSurgeriesPage extends StatefulWidget {
  final String doctorId;

  const DoctorSurgeriesPage({super.key, required this.doctorId});

  @override
  State<DoctorSurgeriesPage> createState() => _DoctorSurgeriesPageState();
}

class _DoctorSurgeriesPageState extends State<DoctorSurgeriesPage>
    with AutomaticKeepAliveClientMixin {

  final SurgeryService _service = SurgeryService();

  List<SurgeryModel> _surgeries = [];
  bool _isLoading = true;
  late Responsive resp;

  @override
  void initState() {
    super.initState();
    _loadSurgeries();
  }

  Future<void> _loadSurgeries() async {
    setState(() => _isLoading = true);

    final data = await _service.getAll();

    final filtered = data
        .where((s) => s.doctorId == widget.doctorId)
        .toList();

    setState(() {
      _surgeries = filtered.reversed.toList(); 
      _isLoading = false;
    });
  }

  @override

  Widget build(BuildContext context) {
  super.build(context);
  resp = Responsive(context);

  return Scaffold(
    floatingActionButton: _AddSurgeryButton(
      resp: resp,
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddSurgeryPage(doctorId: widget.doctorId),
          ),
        );

        _loadSurgeries(); // refresh after add/edit
      },
    ),
    body: _isLoading
        ? const Center(child: CircularProgressIndicator())
        : _surgeries.isEmpty
            ? Center(
                child: Text(
                  LocaleHelper.tr("no_surgeries_found"),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.all(resp.w(16)),
                itemCount: _surgeries.length,
                itemBuilder: (context, index) {
                  final surgery = _surgeries[index];

                  return SurgeryCardWidget(
                    surgery: surgery,
                    resp: resp,
                    onUpdated: _loadSurgeries,
                  );
                },
              ),
  );
}



  // Widget build(BuildContext context) {
  //   super.build(context);
  //   resp = Responsive(context);

  //   return Scaffold(
  //     floatingActionButton: _AddSurgeryButton(
  //       resp: resp,
  //       onTap: () async {
  //         await Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (_) => AddSurgeryPage(doctorId: widget.doctorId),
  //           ),
  //         );

  //         _loadSurgeries(); // refresh after add/edit
  //       },
  //     ),
  //     body: _isLoading
  //         ? const Center(child: CircularProgressIndicator())
  //         : _surgeries.isEmpty
  //               ?const Center(
  //               LocaleHelper.tr("no_surgeries_found"),
  //               )
  //             : ListView.builder(
  //                 padding: EdgeInsets.all(resp.w(16)),
  //                 itemCount: _surgeries.length,
  //                 itemBuilder: (context, index) {
  //                   final surgery = _surgeries[index];

  //                   return SurgeryCardWidget(
  //                     surgery: surgery,
  //                     resp: resp,
  //                     onUpdated: _loadSurgeries,
  //                   );
  //                 },
  //               ),
  //   );
  // }

  @override
  bool get wantKeepAlive => true;
}

class _AddSurgeryButton extends StatelessWidget {
  final VoidCallback onTap;
  final Responsive resp;

  const _AddSurgeryButton({
    required this.onTap,
    required this.resp,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: resp.h(60),
        width: resp.w(60),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(resp.w(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: resp.w(8),
              offset: Offset(0, resp.h(3)),
            ),
          ],
        ),
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: resp.sp(28),
        ),
      ),
    );
  }
}








// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';

// class DoctorSurgeriesPage extends StatefulWidget {
//   final String doctorId;
//   const DoctorSurgeriesPage({super.key, required this.doctorId});

//   @override
//   State<DoctorSurgeriesPage> createState() => _DoctorSurgeriesPageState();
// }

// class _DoctorSurgeriesPageState extends State<DoctorSurgeriesPage> {
//   final DoctorSurgeriesService _service = DoctorSurgeriesService();
//   List<SurgeryModel> _surgeries = [];
//   bool _isLoading = true;
//   late Responsive resp;

//   @override
//   void initState() {
//     super.initState();
//     _loadSurgeries();
//   }

//   Future<void> _loadSurgeries() async {
//     setState(() => _isLoading = true);
//     final data = await _service.getSurgeriesByDoctorId(widget.doctorId);
//     setState(() {
//       _surgeries = data.reversed.toList();
//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     resp = Responsive(context);

//     return Scaffold(
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           await Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => AddSurgeryPage(doctorId: widget.doctorId),
//             ),
//           );
//           _loadSurgeries();
//         },
//         child: const Icon(Icons.add),
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: EdgeInsets.all(resp.w(16)),
//               itemCount: _surgeries.length,
//               itemBuilder: (context, index) {
//                 final surgery = _surgeries[index];
//                 return SurgeryCardWidget(
//                   surgery: surgery,
//                   resp: resp,
//                   onUpdated: _loadSurgeries,
//                 );
//               },
//             ),
//     );
//   }
// }













// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:ehr_app/core/services/patient/surgeries_service.dart';
// import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'add_surgery_page.dart';

// class DoctorSurgeriesPage extends StatefulWidget {
//   final String doctorId;
//   const DoctorSurgeriesPage({super.key, required this.doctorId});

//   @override
//   State<DoctorSurgeriesPage> createState() => _DoctorSurgeriesPageState();
// }

// class _DoctorSurgeriesPageState extends State<DoctorSurgeriesPage> {
//   final DoctorSurgeriesService _service = DoctorSurgeriesService();
//   List<SurgeryModel> _surgeries = [];
//   bool _isLoading = true;

//   late Responsive resp;

//   @override
//   void initState() {
//     super.initState();
//     _loadSurgeries();
//   }

//   Future<void> _loadSurgeries() async {
//     setState(() => _isLoading = true);
//     final data = await _service.getSurgeriesByDoctorId(widget.doctorId);
//     setState(() {
//       _surgeries = data.reversed.toList();
//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     resp = Responsive(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Surgeries", style: TextStyle(fontSize: resp.sp(20))),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           await Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => AddSurgeryPage(doctorId: widget.doctorId),
//             ),
//           );
//           _loadSurgeries();
//         },
//         child: Icon(Icons.add),
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: EdgeInsets.all(resp.w(16)),
//               itemCount: _surgeries.length,
//               itemBuilder: (context, index) {
//                 final surgery = _surgeries[index];
//                 return SurgeryCardWidget(surgery: surgery, resp: resp);
//               },
//             ),
//     );
//   }
// }
