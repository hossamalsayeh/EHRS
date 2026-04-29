
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
class PatientSearchTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onChanged;
 
  const PatientSearchTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final tabHeight = r.sp(44);
    final fontSize = r.sp(13);
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Container(
            height: tabHeight,
            padding: EdgeInsets.all(r.w(4)),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(r.w(50)),
            ),
            child: Row(
              children: [
                _buildTab(r, LocaleHelper.tr("medical_history"), 0, fontSize),
                _buildTab(r, LocaleHelper.tr("surgery"), 1, fontSize),
              ],
            ),
          ),
        );
      },
    );
  }
 
  Widget _buildTab(Responsive r, String title, int index, double fontSize) {
    final isSelected = selectedIndex == index;
 
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(r.w(50)),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(0.25),
                      blurRadius: r.w(6),
                      offset: Offset(0, r.h(2)),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.w600,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
