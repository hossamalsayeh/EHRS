import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_cubit.dart';
import 'package:ehr_app/cubits/patient/patient_dashboard_state.dart';
import 'package:ehr_app/home/patient/pages/ai_chat/medibot_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/dashboard_header.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/vital_signs_grid.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/upcoming_appointment_card.dart';
import 'package:ehr_app/home/patient/pages/dashboard/widgets/recent_visits_section.dart';
import '../../appointments/pages/patient_appointments_page.dart';

class PatientDashboardPage extends StatelessWidget {
  final String patientId;
  const PatientDashboardPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return BlocBuilder<PatientDashboardCubit, PatientDashboardState>(
      builder: (context, state) {
        if (state is PatientDashboardLoading ||
            state is PatientDashboardInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PatientDashboardError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<PatientDashboardCubit>().load(),
                  child: Text(LocaleHelper.tr('retry')),
                ),
              ],
            ),
          );
        }

        if (state is! PatientDashboardLoaded) return const SizedBox();

        final patient = state.patient;
        final vitals = state.vitals;
        final upcoming = state.upcomingAppointment;
        final recentVisits = state.recentVisits;

        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                LocaleHelper.tr('dashboard'),
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: responsive.sp(22)),
              ),
            ),
            body: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    RefreshIndicator(
                      onRefresh: () =>
                          context.read<PatientDashboardCubit>().load(),
                      child: SafeArea(
                        child: ListView(
                          padding: EdgeInsets.all(responsive.w(16)),
                          children: [
                            DashboardHeader(patient: patient),
                            SizedBox(height: responsive.h(16)),
                            VitalSignsGrid(
                              patientId: patientId,
                              vitals: vitals,
                              heightCm: patient.heightCm,
                              weightKg: patient.weightKg,
                              bloodType: patient.bloodType,
                            ),
                            SizedBox(height: responsive.h(12)),
                            Text(
                              LocaleHelper.tr('upcoming_appointment'),
                              style: TextStyle(
                                  fontSize: responsive.sp(13),
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor),
                            ),
                            SizedBox(height: responsive.h(8)),
                            upcoming != null
                                ? UpcomingAppointmentCard(
                                    doctorName: upcoming.doctorName,
                                    date: upcoming.date,
                                    onViewAll: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => MultiBlocProvider(
                                            providers: [
                                              BlocProvider.value(
                                                value: context
                                                    .read<AppointmentsCubit>(),
                                              ),
                                              BlocProvider.value(
                                                value: context.read<
                                                    PatientDashboardCubit>(),
                                              ),
                                            ],
                                            child: PatientAppointmentsPage(
                                              patientId: patientId,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                : _emptyCard(
                                    icon: Icons.event_busy,
                                    text: LocaleHelper.tr(
                                        'no_upcoming_appointments'),
                                    responsive: responsive,
                                  ),
                            SizedBox(height: responsive.h(12)),
                            Text(
                              LocaleHelper.tr('recent_visits'),
                              style: TextStyle(
                                  fontSize: responsive.sp(13),
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor),
                            ),
                            SizedBox(height: responsive.h(10)),
                            RecentVisitsSection(recentVisits: recentVisits),
                            SizedBox(height: responsive.h(80)),
                          ],
                        ),
                      ),
                    ),
                    _DraggableMediBotFAB(
                      responsive: responsive,
                      bodySize: Size(
                        constraints.maxWidth,
                        constraints.maxHeight,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MediBotPage(
                              patient: patient,
                              upcomingAppointment: upcoming,
                              recentVisits: recentVisits,
                              vitals: vitals,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _emptyCard({
    required IconData icon,
    required String text,
    required Responsive responsive,
  }) {
    return Container(
      padding: EdgeInsets.all(responsive.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.w(16)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: responsive.w(24)),
          SizedBox(width: responsive.w(10)),
          Expanded(
            child: Text(text,
                style:
                    TextStyle(color: Colors.grey, fontSize: responsive.sp(14))),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Draggable MediBot FAB
// ─────────────────────────────────────────────
class _DraggableMediBotFAB extends StatefulWidget {
  final VoidCallback onTap;
  final Responsive responsive;
  final Size bodySize;

  const _DraggableMediBotFAB({
    required this.onTap,
    required this.responsive,
    required this.bodySize,
  });

  @override
  State<_DraggableMediBotFAB> createState() => _DraggableMediBotFABState();
}

class _DraggableMediBotFABState extends State<_DraggableMediBotFAB> {
  double _x = -1;
  double _y = -1;
  bool _pressed = false;
  Size? _lastBodySize;

  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;
    final double btnSize = r.sp(60);
    final double margin = r.w(16);
    final double bottomPad = r.w(16);
    final Size body = widget.bodySize;
    final bool isRTL = LocaleHelper.isRTL();

    if (_x < 0 || _lastBodySize != body) {
      _lastBodySize = body;
      _x = isRTL ? margin : body.width - btnSize - margin;
      _y = body.height - btnSize - bottomPad;
    }

    _x = _x.clamp(0.0, body.width - btnSize);
    _y = _y.clamp(0.0, body.height - btnSize - margin);

    return Positioned(
      left: _x,
      top: _y,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _x = (_x + details.delta.dx).clamp(0.0, body.width - btnSize);
            _y = (_y + details.delta.dy)
                .clamp(0.0, body.height - btnSize - margin);
          });
        },
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) async {
          await Future.delayed(const Duration(milliseconds: 80));
          if (mounted) setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.92 : 1.0,
          duration: const Duration(milliseconds: 80),
          child: Container(
            width: btnSize,
            height: btnSize,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.35),
                  blurRadius: r.w(12),
                  offset: Offset(0, r.h(5)),
                ),
              ],
            ),
            child: CustomPaint(
              painter: _MediBotIconPainter(),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  CustomPainter - أيقونة MediBot
// ─────────────────────────────────────────────
class _MediBotIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // ── Chat bubble متسنتر جوا الدائرة ──────────
    final bubbleLeft = w * 0.16;
    final bubbleTop = h * 0.21;
    final bubbleRight = w * 0.84;
    final bubbleBottom = h * 0.71;
    final radius = w * 0.15;

    final tailCenterX = w * 0.4;
    final tailTipY = h * 0.83;

    final bubblePath = Path()
      ..moveTo(bubbleLeft + radius, bubbleTop)
      ..lineTo(bubbleRight - radius, bubbleTop)
      ..arcToPoint(Offset(bubbleRight, bubbleTop + radius),
          radius: Radius.circular(radius))
      ..lineTo(bubbleRight, bubbleBottom - radius)
      ..arcToPoint(Offset(bubbleRight - radius, bubbleBottom),
          radius: Radius.circular(radius))
      ..lineTo(tailCenterX + w * 0.06, bubbleBottom)
      ..lineTo(tailCenterX, tailTipY)
      ..lineTo(tailCenterX - w * 0.06, bubbleBottom)
      ..lineTo(bubbleLeft + radius, bubbleBottom)
      ..arcToPoint(Offset(bubbleLeft, bubbleBottom - radius),
          radius: Radius.circular(radius))
      ..lineTo(bubbleLeft, bubbleTop + radius)
      ..arcToPoint(Offset(bubbleLeft + radius, bubbleTop),
          radius: Radius.circular(radius))
      ..close();

    canvas.drawPath(bubblePath, paint);

    // ── Heartbeat (ECG) line ─────────────────────
    final midY = (bubbleTop + bubbleBottom) / 2;
    final lineL = w * 0.26;
    final lineR = w * 0.70;
    final peakUp = midY - h * 0.13;
    final peakDn = midY + h * 0.09;

    final ecgPath = Path()
      ..moveTo(lineL, midY)
      ..lineTo(w * 0.38, midY)
      ..lineTo(w * 0.44, peakDn)
      ..lineTo(w * 0.50, peakUp)
      ..lineTo(w * 0.56, midY)
      ..lineTo(lineR, midY);

    canvas.drawPath(ecgPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
