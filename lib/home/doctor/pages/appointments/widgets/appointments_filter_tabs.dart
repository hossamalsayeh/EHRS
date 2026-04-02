import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AppointmentsFilterTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onChanged;
  final bool isCompact;
  const AppointmentsFilterTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    this.isCompact = false,
  });
  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    final tabHeight = isCompact ? responsive.sp(40) : responsive.w(44);
    final fontSize = isCompact ? responsive.sp(13) : responsive.sp(15);
    return Row(
      children: [
        _buildTab(
          responsive,
          LocaleHelper.tr("upcomingTab"),
          0,
          tabHeight,
          fontSize,
        ),
        SizedBox(width: responsive.w(12)),
        _buildTab(
          responsive,
          LocaleHelper.tr("pastTab"),
          1,
          tabHeight,
          fontSize,
        ),
      ],
    );
  }

  Widget _buildTab(
    Responsive r,
    String title,
    int index,
    double height,
    double fontSize,
  ) {
    final isSelected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: height,
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(r.w(12)),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: r.w(6),
                      offset: Offset(0, r.h(3)),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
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






