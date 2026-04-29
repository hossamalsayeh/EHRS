
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

class MoreItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final double scale;

  const MoreItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    required this.scale,
    this.color,
  });

  @override
  State<MoreItem> createState() => _MoreItemState();
}

class _MoreItemState extends State<MoreItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final s = widget.scale;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: EdgeInsets.only(bottom: r.h(12)),
        padding: EdgeInsets.symmetric(
            horizontal: r.w(16), vertical: r.h(14)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(14)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(widget.icon,
                size: r.w(22),
                color: widget.color ?? AppTheme.primaryColor),
            SizedBox(width: r.w(16)),
            Expanded(
              child: Text(
                widget.title,
                style: TextStyle(
                  fontSize: r.sp(12),
                  fontWeight: FontWeight.w500,
                  color: widget.color ?? Colors.black87,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                size: r.w(16), color: Colors.grey),
          ],
        ),
      ),
    );
  }
}



