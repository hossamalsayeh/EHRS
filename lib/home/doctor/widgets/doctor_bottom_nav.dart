
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/nav_item.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const DoctorBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final resp = Responsive(context);
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final navHeight = isLandscape ? resp.sp(60) : resp.sp(70);
    final pillH = isLandscape ? resp.sp(55) : resp.sp(60);
    final iconSize = isLandscape ? resp.sp(18) : resp.sp(22);
    final fontSize = isLandscape ? resp.sp(10) : resp.sp(10);
    final pillW = resp.w(64);

    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, lang, _) {
        return Directionality(
          textDirection:
              LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
          child: Container(
            height: navHeight + MediaQuery.of(context).padding.bottom,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(resp.sp(22)),
                topRight: Radius.circular(resp.sp(22)),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                height: navHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    NavItem(
                      index: 0,
                      currentIndex: currentIndex,
                      icon: Icons.home_outlined,
                      activeIcon: Icons.home_rounded,
                      label: LocaleHelper.tr('dashboard'),
                      onTap: onTap,
                      pillW: pillW,
                      pillH: pillH,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      resp: resp,
                    ),
                    NavItem(
                      index: 1,
                      currentIndex: currentIndex,
                      icon: Icons.calendar_today_outlined,
                      activeIcon: Icons.calendar_today_rounded,
                      label: LocaleHelper.tr('appointments'),
                      onTap: onTap,
                      pillW: pillW,
                      pillH: pillH,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      resp: resp,
                    ),
                    NavItem(
                      index: 2,
                      currentIndex: currentIndex,
                      icon: Icons.search,
                      activeIcon: Icons.search,
                      label: LocaleHelper.tr('search'),
                      onTap: onTap,
                      pillW: pillW,
                      pillH: pillH,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      resp: resp,
                    ),
                    NavItem(
                      index: 3,
                      currentIndex: currentIndex,
                      icon: Icons.medical_services_outlined,
                      activeIcon: Icons.medical_services_rounded,
                      label: LocaleHelper.tr('records'),
                      onTap: onTap,
                      pillW: pillW,
                      pillH: pillH,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      resp: resp,
                    ),
                    NavItem(
                      index: 4,
                      currentIndex: currentIndex,
                      icon: Icons.more_horiz_outlined,
                      activeIcon: Icons.more_horiz_rounded,
                      label: LocaleHelper.tr('more'),
                      onTap: onTap,
                      pillW: pillW,
                      pillH: pillH,
                      iconSize: iconSize,
                      fontSize: fontSize,
                      resp: resp,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}


