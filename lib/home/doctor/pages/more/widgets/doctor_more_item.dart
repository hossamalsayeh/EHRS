import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

class DoctorMoreItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final Responsive resp;

  const DoctorMoreItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
    required this.resp,
  });

  @override
  State<DoctorMoreItem> createState() => _DoctorMoreItemState();
}

class _DoctorMoreItemState extends State<DoctorMoreItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.resp;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(Duration(milliseconds: (120 * r.scaleWidth).toInt()));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: (120 * r.scaleWidth).toInt()),
        curve: Curves.easeOut,
        transform: _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: EdgeInsets.only(bottom: r.h(12)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(14)),
        ),
        child: ListTile(
          leading: Icon(widget.icon, color: widget.color ?? AppTheme.primaryColor),
          title: Text(
            widget.title,
            style: TextStyle(
              color: widget.color ?? Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: r.sp(14),
            ),
          ),
          trailing: Icon(Icons.arrow_forward_ios, size: r.sp(16)),
          onTap: null,
        ),
      ),
    );
  }
}

