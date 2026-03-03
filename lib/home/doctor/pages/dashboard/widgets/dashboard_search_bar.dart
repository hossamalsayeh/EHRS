
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DashboardSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final Responsive responsive;

  const DashboardSearchBar({super.key, required this.onChanged, required this.responsive});

  @override
  Widget build(BuildContext context) {
    final r = responsive;

    return SizedBox(
      height: r.h(42),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: LocaleHelper.tr("searchByNameOrId"),
          prefixIcon: Icon(Icons.search, size: r.sp(16)),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12)),
            borderSide: BorderSide.none,
          ),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(1)),
        ),
        style: TextStyle(
          overflow: TextOverflow.ellipsis,
          fontSize: r.sp(14),
        ),
      ),
    );
  }
}












