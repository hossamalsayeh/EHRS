
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/home/doctor/pages/profile/pages/doctor_profile_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/cubits/doctor/doctor_cubit.dart';

class DashboardDoctorCard extends StatefulWidget {
  final String doctorId;
  final Responsive responsive;

  const DashboardDoctorCard({
    super.key,
    required this.doctorId,
    required this.responsive,
  });

  @override
  State<DashboardDoctorCard> createState() => _DashboardDoctorCardState();
}

class _DashboardDoctorCardState extends State<DashboardDoctorCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;

    return BlocBuilder<DoctorCubit, DoctorState>(
      builder: (context, state) {
        final doctor = context.read<DoctorCubit>().currentDoctor;
        if (doctor == null) return const SizedBox();

        final ImageProvider imageProvider =
            (doctor.image != null && doctor.image!.isNotEmpty)
                ? (doctor.image!.startsWith("http")
                    ? NetworkImage(doctor.image!)
                    : FileImage(File(doctor.image!)))
                : const AssetImage("images/doctor_avatar.png");

        return GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) async {
            await Future.delayed(
                Duration(milliseconds: (100 * r.scaleWidth).toInt()));
            if (!mounted) return;
            setState(() => _pressed = false);

            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<DoctorCubit>(),
                  child: DoctorProfilePage(doctorId: widget.doctorId),
                ),
              ),
            );
          },
          onTapCancel: () => setState(() => _pressed = false),
          child: AnimatedContainer(
            duration: Duration(milliseconds: (100 * r.scaleWidth).toInt()),
            curve: Curves.easeOut,
            transform: _pressed
                ? (Matrix4.identity()..scale(0.97))
                : Matrix4.identity(),
            margin: EdgeInsets.symmetric(
                horizontal: r.w(16), vertical: r.h(8)),
            padding: EdgeInsets.all(r.w(16)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(r.w(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: r.w(10),
                  offset: Offset(0, r.h(5)),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: r.w(20),
                  backgroundImage: imageProvider,
                ),
                SizedBox(width: r.w(18)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor.name,
                        style: TextStyle(
                            fontSize: r.sp(13),
                            fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: r.h(4)),
                      Text(
                        doctor.medicalLicense.isNotEmpty
                            ? doctor.medicalLicense
                            : LocaleHelper.tr("noSpecialization"),
                        style: TextStyle(
                            color: Colors.grey, fontSize: r.sp(13)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: r.sp(16)),
              ],
            ),
          ),
        );
      },
    );
  }
}

