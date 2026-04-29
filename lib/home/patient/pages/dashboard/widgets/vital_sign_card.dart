
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

class VitalSignModel {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const VitalSignModel({
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });
}


class VitalSignCard extends StatelessWidget {
  final VitalSignModel vital;
  final Responsive responsive;

  const VitalSignCard({super.key, required this.vital, required this.responsive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(responsive.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.w(14)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                vital.icon,
                size: responsive.sp(18),
                color: vital.color,
              ),
              SizedBox(width: responsive.w(6)),
              Expanded(
                child: Text(
                  vital.title,
                  style: TextStyle(
                    fontSize: responsive.sp(14),
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          RichText(
            text: TextSpan(
              text: vital.value,
              style: TextStyle(
                fontSize: responsive.sp(16),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              children: [
                if (vital.unit.isNotEmpty)
                  TextSpan(
                    text: " ${vital.unit}",
                    style: TextStyle(
                      fontSize: responsive.sp(11),
                      color: AppTheme.primaryColor,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


