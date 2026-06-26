import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

Future<bool?> showConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required String cancelText,
  IconData icon = Icons.logout_rounded,
  Color accentColor = Colors.red,
}) {
  final r = Responsive(context);

  return showDialog<bool>(
    context: context,
    barrierColor: Colors.black54,
    builder: (ctx) {
      return Directionality(
        textDirection:
            LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: r.w(28)),
          child: Container(
            padding: EdgeInsets.all(r.w(20)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(r.w(20)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: r.w(56),
                  height: r.w(56),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: accentColor, size: r.w(28)),
                ),
                SizedBox(height: r.h(16)),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.sp(16),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: r.h(8)),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: r.sp(13),
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: r.h(22)),
                Row(
                  children: [
                    Expanded(
                      child: _DialogButton(
                        text: cancelText,
                        background: Colors.grey.shade100,
                        textColor: Colors.black87,
                        onTap: () => Navigator.pop(ctx, false),
                      ),
                    ),
                    SizedBox(width: r.w(10)),
                    Expanded(
                      child: _DialogButton(
                        text: confirmText,
                        background: accentColor,
                        textColor: Colors.white,
                        onTap: () => Navigator.pop(ctx, true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _DialogButton extends StatefulWidget {
  final String text;
  final Color background;
  final Color textColor;
  final VoidCallback onTap;

  const _DialogButton({
    required this.text,
    required this.background,
    required this.textColor,
    required this.onTap,
  });

  @override
  State<_DialogButton> createState() => _DialogButtonState();
}

class _DialogButtonState extends State<_DialogButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 80));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        transform:
            _pressed ? (Matrix4.identity()..scale(0.96)) : Matrix4.identity(),
        padding: EdgeInsets.symmetric(vertical: r.h(12)),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.background,
          borderRadius: BorderRadius.circular(r.w(12)),
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            color: widget.textColor,
            fontWeight: FontWeight.w600,
            fontSize: r.sp(13),
          ),
        ),
      ),
    );
  }
}

/// Dialog اختيار اللغة الاحترافي.
/// [currentLanguage] هو الكود الحالي ('ar' أو 'en') عشان يظهر علامة الاختيار.
void showLanguageDialog({
  required BuildContext context,
  required String currentLanguage,
  required void Function(String code) onSelect,
}) {
  final r = Responsive(context);

  showDialog(
    context: context,
    barrierColor: Colors.black54,
    builder: (ctx) {
      return Directionality(
        textDirection:
            LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: r.w(28)),
          child: Container(
            padding: EdgeInsets.all(r.w(20)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(r.w(20)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleHelper.tr('chooseLanguage'),
                  style: TextStyle(
                    fontSize: r.sp(16),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: r.h(18)),
                _LanguageOption(
                  flag: '🇪🇬',
                  label: 'العربية',
                  selected: currentLanguage == 'ar',
                  onTap: () {
                    Navigator.pop(ctx);
                    onSelect('ar');
                  },
                ),
                SizedBox(height: r.h(10)),
                _LanguageOption(
                  flag: '🇺🇸',
                  label: 'English',
                  selected: currentLanguage == 'en',
                  onTap: () {
                    Navigator.pop(ctx);
                    onSelect('en');
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _LanguageOption extends StatefulWidget {
  final String flag;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.flag,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_LanguageOption> createState() => _LanguageOptionState();
}

class _LanguageOptionState extends State<_LanguageOption> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 80));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        padding: EdgeInsets.symmetric(
          horizontal: r.w(14),
          vertical: r.h(12),
        ),
        decoration: BoxDecoration(
          color: widget.selected
              ? AppTheme.primaryColor.withOpacity(0.08)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(r.w(14)),
          border: Border.all(
            color:
                widget.selected ? AppTheme.primaryColor : Colors.grey.shade300,
            width: widget.selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(widget.flag, style: TextStyle(fontSize: r.sp(20))),
            SizedBox(width: r.w(12)),
            Expanded(
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: r.sp(14),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            if (widget.selected)
              Icon(Icons.check_circle,
                  color: AppTheme.primaryColor, size: r.w(20))
            else
              Icon(Icons.circle_outlined,
                  color: Colors.grey.shade400, size: r.w(20)),
          ],
        ),
      ),
    );
  }
}
