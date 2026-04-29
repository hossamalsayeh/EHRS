
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:intl/intl.dart';

class _PressableButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _PressableButton({required this.child, required this.onTap, super.key});

  @override
  State<_PressableButton> createState() => _PressableButtonState();
}

class _PressableButtonState extends State<_PressableButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}

class UpcomingAppointmentCard extends StatelessWidget {
  final String doctorName;
  final DateTime date;
  final VoidCallback onViewAll;

  const UpcomingAppointmentCard({
    super.key,
    required this.doctorName,
    required this.date,
    required this.onViewAll,
  });

  String _formatDate() {
    return DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context); 

    return Container(
      padding: EdgeInsets.all(r.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: r.w(8),
            offset: Offset(0, r.h(3)),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(r.w(8)),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(r.w(10)),
            ),
            child: Icon(
              Icons.calendar_month,
              color: AppTheme.primaryColor,
              size: r.w(20),
            ),
          ),
          SizedBox(width: r.w(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: r.sp(12),
                  ),
                ),
                SizedBox(height: r.h(4)),
                Text(
                  _formatDate(),
                  style: TextStyle(
                    fontSize: r.sp(10),
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          _PressableButton(
            onTap: onViewAll,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: r.w(10),
                vertical: r.h(4),
              ),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(r.w(10)),
              ),
              child: Text(
                LocaleHelper.tr('view_all_appointments'),
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: r.sp(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

