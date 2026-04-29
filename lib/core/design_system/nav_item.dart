
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

const Color kNavPillColor = Color.fromARGB(105, 255, 255, 255);

class NavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final Function(int) onTap;
  final double pillW;
  final double pillH;
  final double iconSize;
  final double fontSize;
  final Responsive resp;

  const NavItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.onTap,
    required this.pillW,
    required this.pillH,
    required this.iconSize,
    required this.fontSize,
    required this.resp,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: pillW + resp.w(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,  
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeInOut,
              width: isSelected ? pillW : iconSize + resp.w(8),
              height: isSelected ? pillH * 0.62 : iconSize + resp.w(4),
              decoration: BoxDecoration(
                color: isSelected ? kNavPillColor : Colors.transparent,
                borderRadius: BorderRadius.circular(resp.sp(30)),
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isSelected ? activeIcon : icon,
                    key: ValueKey(isSelected),
                    size: iconSize,
                    color: isSelected
                        ? AppTheme.primaryColor
                        : Colors.white70,
                  ),
                ),
              ),
            ),
            SizedBox(height: resp.h(2)), 
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: fontSize,
                fontWeight:
                    isSelected ? FontWeight.w700 : FontWeight.w400,
                color: isSelected ? Colors.white : Colors.white60,
              ),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



