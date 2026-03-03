
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

class SectionContainer extends StatelessWidget {
  final String title;
  final String? buttonText;
  final VoidCallback? onAddPressed;
  final List<Widget> children;

  const SectionContainer({
    super.key,
    required this.title,
    required this.children,
    this.buttonText,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeOut,
      margin: EdgeInsets.only(bottom: r.h(6)),
      padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(12)),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: r.w(8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: r.sp(16),
                    // color: Colors.black,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
              if (buttonText != null)
                _PressableButton(
                  onTap: onAddPressed,
                  r: r,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: r.w(14), vertical: r.h(6)),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(r.w(12)),
                    ),
                    child: Text(
                      buttonText!,
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                        fontSize: r.sp(14),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: r.h(12)),
          ...children,
        ],
      ),
    );
  }
}

class _PressableButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Responsive r;

  const _PressableButton({required this.child, this.onTap, required this.r});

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
        await Future.delayed(const Duration(milliseconds: 120));
        if (mounted) setState(() => _pressed = false);
        if (widget.onTap != null) widget.onTap!();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.r.w(12)),
          boxShadow: _pressed
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.25),
                    blurRadius: widget.r.w(8),
                    offset: Offset(0, widget.r.h(4)),
                  ),
                ]
              : [],
        ),
        child: widget.child,
      ),
    );
  }
}








