
import 'dart:io';
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/home/change_password/change_password_page.dart';
import 'package:ehr_app/home/first_screen.dart';
import 'package:ehr_app/home/patient/pages/profile/pages/patient_profile_page.dart';
import 'package:ehr_app/cubits/patient/patient_cubit.dart';
import '../widgets/more_item.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientMorePage extends StatelessWidget {
  final String patientId;

  const PatientMorePage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder<String?>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return BlocBuilder<PatientCubit, PatientState>(
          builder: (context, state) {
            final PatientModel? patient =
                state is PatientLoaded ? state.patient : null;

            return Directionality(
              textDirection: LocaleHelper.isRTL()
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: Scaffold(
                appBar: AppBar(
                  title: Text(LocaleHelper.tr('more')),
                ),
                body: SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(r.w(16)),
                    child: Column(
                      children: [
                        if (patient != null)
                          _PatientHeaderCard(
                            patient: patient,
                            r: r,
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider.value(
                                    value: context.read<PatientCubit>(),
                                    child: PatientProfilePage(
                                      patientId: patientId,
                                    ),
                                  ),
                                ),
                              );

                              if (context.mounted) {
                                context.read<PatientCubit>().reloadPatient();
                                context.read<PatientDashboardCubit>().load();
                              }
                            },
                          ),

                        SizedBox(height: r.h(24)),

                        MoreItem(
                          icon: Icons.language,
                          title: LocaleHelper.tr('chooseLanguage'),
                          scale: r.scaleWidth,
                          onTap: () => _showLanguageDialog(context),
                        ),

                        MoreItem(
                          icon: Icons.lock_outline,
                          title: LocaleHelper.tr('changePassword'),
                          scale: r.scaleWidth,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const ChangePasswordPage()),
                            );
                          },
                        ),

                        MoreItem(
                          icon: Icons.logout,
                          title: LocaleHelper.tr('logout'),
                          color: Colors.red,
                          scale: r.scaleWidth,
                          onTap: () async {
                            await AuthSession.logout();
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const FirstScreen()),
                              (route) => false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(LocaleHelper.tr('chooseLanguage')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('🇪🇬 العربية'),
              onTap: () {
                LocaleHelper.changeLanguage('ar');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('English 🇺🇸'),
              onTap: () {
                LocaleHelper.changeLanguage('en');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PatientHeaderCard extends StatefulWidget {
  final PatientModel patient;
  final Responsive r;
  final VoidCallback onTap;

  const _PatientHeaderCard({
    required this.patient,
    required this.r,
    required this.onTap,
  });

  @override
  State<_PatientHeaderCard> createState() => _PatientHeaderCardState();
}

class _PatientHeaderCardState extends State<_PatientHeaderCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final patient = widget.patient;
    final r = widget.r;

    final String name = patient.fullName;
    final String id = patient.id.toString();
    final String? imagePath = patient.profilePicture;

    ImageProvider imageProvider;
    if (imagePath != null && imagePath.isNotEmpty) {
      imageProvider = imagePath.startsWith('http')
          ? NetworkImage(imagePath)
          : const AssetImage("images/patient.avif") as ImageProvider;
    } else {
      imageProvider = const AssetImage("images/patient.avif");
    }

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        setState(() => _pressed = false);
        await Future.delayed(const Duration(milliseconds: 100));
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.95))
            : Matrix4.identity(),
        padding: EdgeInsets.symmetric(
          horizontal: r.w(12),
          vertical: r.h(12),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(16)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: r.w(44),
              height: r.w(44),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(r.w(22)),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: r.w(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: r.sp(14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: r.h(4)),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: r.w(8),
                      vertical: r.h(2),
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(r.w(20)),
                    ),
                    child: Text(
                      "${LocaleHelper.tr('patient_id')} $id",
                      style: TextStyle(
                        fontSize: r.sp(10),
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: r.w(20),
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}


