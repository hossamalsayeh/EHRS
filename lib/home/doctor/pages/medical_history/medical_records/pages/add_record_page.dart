
import 'dart:io';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/cubits/dashboard/doctor_dashboard_cubit.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AddRecordPage extends StatefulWidget {
  final String doctorId;
  final String? prefillPatientId;
  final String? prefillAppointmentId;

  const AddRecordPage({
    super.key,
    required this.doctorId,
    this.prefillPatientId,
    this.prefillAppointmentId,
  });

  @override
  State<AddRecordPage> createState() => _AddRecordPageState();
}

class _AddRecordPageState extends State<AddRecordPage> {
  late final TextEditingController _patientId;
  late final TextEditingController _appointmentId;
  final _chiefComplaint = TextEditingController();
  final _diagnosis = TextEditingController();
  final _clinicalNotes = TextEditingController();
  final _treatment = TextEditingController();

  File? _radiologyImage;
  File? _prescriptionImage;
  bool _isSubmitting = false;

  bool get _patientIdPrefilled =>
      widget.prefillPatientId != null && widget.prefillPatientId!.isNotEmpty;

  bool get _appointmentIdPrefilled =>
      widget.prefillAppointmentId != null &&
      widget.prefillAppointmentId!.isNotEmpty;

  OverlayEntry? _overlay;

  void _showMessage(String text) {
    _overlay?.remove();

    final isArabic = LocaleHelper.currentLanguage == 'ar';
    final textDirection =
        isArabic ? TextDirection.rtl : TextDirection.ltr;

    _overlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          left: 16,
          right: 16,
          child: Directionality(
            textDirection: textDirection,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Color(0xffFF4D4F),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        textAlign: isArabic
                            ? TextAlign.right
                            : TextAlign.left,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlay!);

    Future.delayed(const Duration(seconds: 3), () {
      _overlay?.remove();
      _overlay = null;
    });
  }

  late Responsive resp;

  @override
  void initState() {
    super.initState();
    _patientId = TextEditingController(
      text: widget.prefillPatientId ?? '',
    );
    _appointmentId = TextEditingController(
      text: widget.prefillAppointmentId ?? '',
    );
  }

  @override
  void dispose() {
    _patientId.dispose();
    _appointmentId.dispose();
    _chiefComplaint.dispose();
    _diagnosis.dispose();
    _clinicalNotes.dispose();
    _treatment.dispose();
    super.dispose();
  }

  Future<void> _pickImage(bool isRadiology) async {
    final image =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isRadiology) {
          _radiologyImage = File(image.path);
        } else {
          _prescriptionImage = File(image.path);
        }
      });
    }
  }

  void _submitRecord() {
    if (_patientId.text.trim().isEmpty) {
      _showMessage(LocaleHelper.tr("enterPatientId"));
      return;
    }

    context.read<MedicalRecordsCubit>().addRecord(
          doctorId: widget.doctorId,
          patientId: _patientId.text.trim(),
          appointmentId: _appointmentId.text.trim().isNotEmpty
              ? _appointmentId.text.trim()
              : null,
          chiefComplaint: _chiefComplaint.text.trim(),
          diagnosis: _diagnosis.text.trim(),
          clinicalNotes: _clinicalNotes.text.trim(),
          treatment: _treatment.text.trim().isNotEmpty
              ? _treatment.text.trim()
              : null,
          radiologyFilePath: _radiologyImage?.path,
          prescriptionFilePath: _prescriptionImage?.path,
        );
  }

  // حقل عادي قابل للتعديل
  Widget _buildInputField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * resp.scaleHeight * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(16)),
        child: TextField(
          controller: controller,
          enabled: !_isSubmitting,
          maxLines: maxLines,
          style: TextStyle(fontSize: resp.sp(14)),
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
                horizontal: resp.w(12), vertical: resp.h(14)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(resp.w(14)),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  // حقل read-only للـ prefill (مش ممكن يتعدل)
  Widget _buildReadOnlyField(String label, String value) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
      builder: (context, val, child) {
        return Opacity(
          opacity: val,
          child: Transform.translate(
            offset: Offset(0, 20 * resp.scaleHeight * (1 - val)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(16)),
        padding: EdgeInsets.symmetric(
            horizontal: resp.w(12), vertical: resp.h(14)),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(resp.w(14)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: resp.sp(11),
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: resp.h(4)),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: resp.sp(14),
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.lock_outline,
                size: resp.sp(16), color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker(
      String title, File? image, VoidCallback onTap) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * resp.scaleHeight * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(10)),
        padding: EdgeInsets.all(resp.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(resp.w(16)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: resp.sp(11))),
            SizedBox(height: resp.h(10)),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _isSubmitting ? null : onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade200,
                    foregroundColor: Colors.black87,
                    elevation: 0,
                  ),
                  child: Text(LocaleHelper.tr("chooseFile"),
                      style: TextStyle(fontSize: resp.sp(12))),
                ),
                SizedBox(width: resp.w(12)),
                if (image != null)
                  Icon(Icons.check_circle,
                      color: Colors.green, size: resp.sp(20)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);

    return BlocListener<MedicalRecordsCubit, MedicalRecordsState>(
      listener: (context, state) async {
        if (state is MedicalRecordAddFailure) {
          setState(() => _isSubmitting = false);
          _showMessage(LocaleHelper.tr(state.reason));
        }







        if (state is MedicalRecordAddSuccess) {
  setState(() => _isSubmitting = false);
  if (mounted) {
    try {
      // ✅ reload الداشبورد
      final dashCubit = context.read<DoctorDashboardCubit>();
      await dashCubit.loadTodayDashboard();

      // ✅ reload الابوينتمنتس كاملة مش بس sync
      final apptCubit = context.read<AppointmentsCubit>();
      await apptCubit.loadDoctorAppointments(widget.doctorId);

      // ✅ sync الستاتس برضو
      final dashState = dashCubit.state;
      if (dashState is DoctorDashboardLoaded) {
        apptCubit.syncStatusFromDashboard(dashState.todayAppointments);
      }
    } catch (_) {}

    Navigator.pop(context);
  }
}






        // if (state is MedicalRecordAddSuccess) {
        //   setState(() => _isSubmitting = false);
        //   if (mounted) {
        //     try {
        //       final dashCubit = context.read<DoctorDashboardCubit>();
        //       await dashCubit.loadTodayDashboard();

        //       final dashState = dashCubit.state;
        //       if (dashState is DoctorDashboardLoaded) {
        //         context
        //             .read<AppointmentsCubit>()
        //             .syncStatusFromDashboard(dashState.todayAppointments);
        //       }
        //     } catch (_) {}

        //     Navigator.pop(context);
        //   }
        // }

        if (state is MedicalRecordsError) {
          setState(() => _isSubmitting = false);
          _showMessage(state.message);
        }

        if (state is MedicalRecordsLoading) {
          setState(() => _isSubmitting = true);
        }
      },
      child: Directionality(
        textDirection: LocaleHelper.getTextDirection(),
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(LocaleHelper.tr("addMedicalRecord"),
                style: TextStyle(fontSize: resp.sp(20))),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(resp.w(16)),
            child: Column(
              children: [
                // Patient ID — read-only لو جه من الكارت
                _patientIdPrefilled
                    ? _buildReadOnlyField(
                        LocaleHelper.tr("patientId"),
                        _patientId.text,
                      )
                    : _buildInputField(
                        LocaleHelper.tr("patientId"), _patientId),

                // Appointment ID — read-only لو جه من الكارت
                _appointmentIdPrefilled
                    ? _buildReadOnlyField(
                        LocaleHelper.tr("appointmentId"),
                        _appointmentId.text,
                      )
                    : _buildInputField(
                        LocaleHelper.tr("appointmentId"), _appointmentId),

                _buildInputField(
                    LocaleHelper.tr("chiefComplaint"), _chiefComplaint),
                _buildInputField(
                    LocaleHelper.tr("diagnosis"), _diagnosis),
                _buildInputField(
                    LocaleHelper.tr("clinicalNotes"), _clinicalNotes,
                    maxLines: 3),
                _buildInputField(LocaleHelper.tr("treatment"), _treatment,
                    maxLines: 3),
                _buildImagePicker(LocaleHelper.tr("radiologyImage"),
                    _radiologyImage, () => _pickImage(true)),
                _buildImagePicker(LocaleHelper.tr("prescriptionImage"),
                    _prescriptionImage, () => _pickImage(false)),
                SizedBox(height: resp.h(16)),
                _AnimatedAddButton(
                  onTap: _isSubmitting ? () {} : _submitRecord,
                  resp: resp,
                  isLoading: _isSubmitting,
                ),
                SizedBox(height: resp.h(24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedAddButton extends StatefulWidget {
  final VoidCallback onTap;
  final Responsive resp;
  final bool isLoading;

  const _AnimatedAddButton({
    required this.onTap,
    required this.resp,
    required this.isLoading,
  });

  @override
  State<_AnimatedAddButton> createState() => _AnimatedAddButtonState();
}

class _AnimatedAddButtonState extends State<_AnimatedAddButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.resp;
    return GestureDetector(
      onTapDown:
          widget.isLoading ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.isLoading
          ? null
          : (_) async {
              await Future.delayed(
                  Duration(milliseconds: (100 * r.scaleWidth).toInt()));
              if (!mounted) return;
              setState(() => _pressed = false);
              widget.onTap();
            },
      onTapCancel:
          widget.isLoading ? null : () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.95))
            : Matrix4.identity(),
        height: r.h(55),
        width: double.infinity,
        decoration: BoxDecoration(
          color: widget.isLoading
              ? Theme.of(context).colorScheme.primary.withOpacity(0.6)
              : Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(r.w(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: r.w(8),
              offset: Offset(0, r.h(3)),
            ),
          ],
        ),
        child: Center(
          child: widget.isLoading
              ? SizedBox(
                  width: r.w(20),
                  height: r.w(20),
                  child: const CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2),
                )
              : Text(
                  LocaleHelper.tr("addRecordButton"),
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: r.sp(14),
                  ),
                ),
        ),
      ),
    );
  }
}

























// import 'dart:io';
// import 'package:ehr_app/core/design_system/responsive_helper.dart';
// import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
// import 'package:ehr_app/cubits/dashboard/doctor_dashboard_cubit.dart';
// import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
// import 'package:ehr_app/cubits/medical_records/medical_records_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:ehr_app/utils/locale_helper.dart';

// class AddRecordPage extends StatefulWidget {
//   final String doctorId;
//   const AddRecordPage({super.key, required this.doctorId});

//   @override
//   State<AddRecordPage> createState() => _AddRecordPageState();
// }

// class _AddRecordPageState extends State<AddRecordPage> {
//   final _patientId = TextEditingController();
//   final _appointmentId = TextEditingController();
//   final _chiefComplaint = TextEditingController();
//   final _diagnosis = TextEditingController();
//   final _clinicalNotes = TextEditingController();
//   final _treatment = TextEditingController();

//   File? _radiologyImage;
//   File? _prescriptionImage;
//   bool _isSubmitting = false;





//   OverlayEntry? _overlay;

// void _showMessage(String text) {
//   _overlay?.remove();

//   final isArabic = LocaleHelper.currentLanguage == 'ar';
//   final textDirection =
//       isArabic ? TextDirection.rtl : TextDirection.ltr;

//   _overlay = OverlayEntry(
//     builder: (context) {
//       return Positioned(
//         top: MediaQuery.of(context).padding.top + 12,
//         left: 16,
//         right: 16,
//         child: Directionality(
//           textDirection: textDirection,
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 14, vertical: 12),
//               decoration: BoxDecoration(
//                 color: const Color(0xff1E1E1E),
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: const [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 10,
//                     offset: Offset(0, 4),
//                   )
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons.info_outline,
//                     color: Color(0xffFF4D4F),
//                     size: 20,
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Text(
//                       text,
//                       textAlign: isArabic
//                           ? TextAlign.right
//                           : TextAlign.left,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//   );

//   Overlay.of(context).insert(_overlay!);

//   Future.delayed(const Duration(seconds: 3), () {
//     _overlay?.remove();
//     _overlay = null;
//   });
// }









//   late Responsive resp;

//   @override
//   void dispose() {
//     _patientId.dispose();
//     _appointmentId.dispose();
//     _chiefComplaint.dispose();
//     _diagnosis.dispose();
//     _clinicalNotes.dispose();
//     _treatment.dispose();
//     super.dispose();
//   }

//   Future<void> _pickImage(bool isRadiology) async {
//     final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         if (isRadiology) {
//           _radiologyImage = File(image.path);
//         } else {
//           _prescriptionImage = File(image.path);
//         }
//       });
//     }
//   }

//   void _submitRecord() {
//     if (_patientId.text.trim().isEmpty) {
//       _showMessage(LocaleHelper.tr("enterPatientId"));

//       return;
//     }

//     context.read<MedicalRecordsCubit>().addRecord(
//           doctorId: widget.doctorId,
//           patientId: _patientId.text.trim(),
//           appointmentId: _appointmentId.text.trim().isNotEmpty
//               ? _appointmentId.text.trim()
//               : null,
//           chiefComplaint: _chiefComplaint.text.trim(),
//           diagnosis: _diagnosis.text.trim(),
//           clinicalNotes: _clinicalNotes.text.trim(),
//           treatment: _treatment.text.trim().isNotEmpty
//               ? _treatment.text.trim()
//               : null,
//           radiologyFilePath: _radiologyImage?.path,
//           prescriptionFilePath: _prescriptionImage?.path,
//         );
//   }

//   Widget _buildInputField(
//     String label,
//     TextEditingController controller, {
//     int maxLines = 1,
//   }) {
//     return TweenAnimationBuilder<double>(
//       tween: Tween(begin: 0, end: 1),
//       duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
//       builder: (context, value, child) {
//         return Opacity(
//           opacity: value,
//           child: Transform.translate(
//             offset: Offset(0, 20 * resp.scaleHeight * (1 - value)),
//             child: child,
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.only(bottom: resp.h(16)),
//         child: TextField(
//           controller: controller,
//           enabled: !_isSubmitting,
//           maxLines: maxLines,
//           style: TextStyle(fontSize: resp.sp(14)),
//           decoration: InputDecoration(
//             labelText: label,
//             filled: true,
//             fillColor: Colors.white,
//             contentPadding: EdgeInsets.symmetric(
//                 horizontal: resp.w(12), vertical: resp.h(14)),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(resp.w(14)),
//               borderSide: BorderSide.none,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImagePicker(String title, File? image, VoidCallback onTap) {
//     return TweenAnimationBuilder<double>(
//       tween: Tween(begin: 0, end: 1),
//       duration: Duration(milliseconds: (350 * resp.scaleWidth).toInt()),
//       builder: (context, value, child) {
//         return Opacity(
//           opacity: value,
//           child: Transform.translate(
//             offset: Offset(0, 20 * resp.scaleHeight * (1 - value)),
//             child: child,
//           ),
//         );
//       },
//       child: Container(
//         margin: EdgeInsets.only(bottom: resp.h(10)),
//         padding: EdgeInsets.all(resp.w(16)),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(resp.w(16)),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title,
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, fontSize: resp.sp(11))),
//             SizedBox(height: resp.h(10)),
//             Row(
//               children: [
//                 ElevatedButton(
//                   onPressed: _isSubmitting ? null : onTap,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey.shade200,
//                     foregroundColor: Colors.black87,
//                     elevation: 0,
//                   ),
//                   child: Text(LocaleHelper.tr("chooseFile"),
//                       style: TextStyle(fontSize: resp.sp(12))),
//                 ),
//                 SizedBox(width: resp.w(12)),
//                 if (image != null)
//                   Icon(Icons.check_circle,
//                       color: Colors.green, size: resp.sp(20)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     resp = Responsive(context);

//     return BlocListener<MedicalRecordsCubit, MedicalRecordsState>(
//       listener: (context, state) async {
//         if (state is MedicalRecordAddFailure) {
//           setState(() => _isSubmitting = false);
//           _showMessage(LocaleHelper.tr(state.reason));
 
//         }

//         if (state is MedicalRecordAddSuccess) {
//           setState(() => _isSubmitting = false);
//           if (mounted) {
//             try {
//               final dashCubit = context.read<DoctorDashboardCubit>();
//               await dashCubit.loadTodayDashboard();

//               final dashState = dashCubit.state;
//               if (dashState is DoctorDashboardLoaded) {
//                 context
//                     .read<AppointmentsCubit>()
//                     .syncStatusFromDashboard(dashState.todayAppointments);
//               }
//             } catch (_) {}

//             Navigator.pop(context);
//           }
//         }

//         if (state is MedicalRecordsError) {
//           setState(() => _isSubmitting = false);
//           _showMessage(state.message);          
//         }

//         if (state is MedicalRecordsLoading) {
//           setState(() => _isSubmitting = true);
//         }
//       },
//       child: Directionality(
//         textDirection: LocaleHelper.getTextDirection(),
//         child: Scaffold(
//           appBar: AppBar(
//             centerTitle: true,
//             title: Text(LocaleHelper.tr("addMedicalRecord"),
//                 style: TextStyle(fontSize: resp.sp(20))),
//           ),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.all(resp.w(16)),
//             child: Column(
//               children: [
//                 _buildInputField(LocaleHelper.tr("patientId"), _patientId),
//                 _buildInputField(
//                     LocaleHelper.tr("appointmentId"), _appointmentId),
//                 _buildInputField(
//                     LocaleHelper.tr("chiefComplaint"), _chiefComplaint),
//                 _buildInputField(LocaleHelper.tr("diagnosis"), _diagnosis),
//                 _buildInputField(
//                     LocaleHelper.tr("clinicalNotes"), _clinicalNotes,
//                     maxLines: 3),
//                 _buildInputField(LocaleHelper.tr("treatment"), _treatment,
//                     maxLines: 3),
//                 _buildImagePicker(LocaleHelper.tr("radiologyImage"),
//                     _radiologyImage, () => _pickImage(true)),
//                 _buildImagePicker(LocaleHelper.tr("prescriptionImage"),
//                     _prescriptionImage, () => _pickImage(false)),
//                 SizedBox(height: resp.h(16)),
//                 _AnimatedAddButton(
//                   onTap: _isSubmitting ? () {} : _submitRecord,
//                   resp: resp,
//                   isLoading: _isSubmitting,
//                 ),
//                 SizedBox(height: resp.h(24)),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _AnimatedAddButton extends StatefulWidget {
//   final VoidCallback onTap;
//   final Responsive resp;
//   final bool isLoading;

//   const _AnimatedAddButton({
//     required this.onTap,
//     required this.resp,
//     required this.isLoading,
//   });

//   @override
//   State<_AnimatedAddButton> createState() => _AnimatedAddButtonState();
// }

// class _AnimatedAddButtonState extends State<_AnimatedAddButton> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final r = widget.resp;
//     return GestureDetector(
//       onTapDown:
//           widget.isLoading ? null : (_) => setState(() => _pressed = true),
//       onTapUp: widget.isLoading
//           ? null
//           : (_) async {
//               await Future.delayed(
//                   Duration(milliseconds: (100 * r.scaleWidth).toInt()));
//               if (!mounted) return;
//               setState(() => _pressed = false);
//               widget.onTap();
//             },
//       onTapCancel:
//           widget.isLoading ? null : () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
//         curve: Curves.easeOut,
//         transform: _pressed
//             ? (Matrix4.identity()..scale(0.95))
//             : Matrix4.identity(),
//         height: r.h(55),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           // color: widget.isLoading ? Colors.blue.withOpacity(0.6) : Colors.blue,
//           color: widget.isLoading
//     ? Theme.of(context).colorScheme.primary.withOpacity(0.6)
//     : Theme.of(context).colorScheme.primary,
//           borderRadius: BorderRadius.circular(r.w(16)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.blue.withOpacity(0.4),
//               blurRadius: r.w(8),
//               offset: Offset(0, r.h(3)),
//             ),
//           ],
//         ),
//         child: Center(
//           child: widget.isLoading
//               ? SizedBox(
//                   width: r.w(20),
//                   height: r.w(20),
//                   child: const CircularProgressIndicator(
//                       color: Colors.white, strokeWidth: 2),
//                 )
//               : Text(
//                   LocaleHelper.tr("addRecordButton"),
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: r.sp(14),
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }
// }

