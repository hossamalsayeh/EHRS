
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

Widget doctorProfileInfoItem({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String value,
  Color color = Colors.blue,
  VoidCallback? onTap,
}) {
  final resp = Responsive(context); 

  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(resp.w(16)),
    child: Container(
      margin: EdgeInsets.only(bottom: resp.h(12)),
      padding: EdgeInsets.all(resp.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(resp.w(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: resp.w(6),
            offset: Offset(0, resp.h(3)),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(resp.w(10)),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(resp.w(12)),
            ),
            child: Icon(icon, color: color, size: resp.sp(20)),
          ),
          SizedBox(width: resp.w(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: resp.sp(13), color: Colors.grey),
                ),
                SizedBox(height: resp.h(4)),
                Text(
                  value,
                  style: TextStyle(fontSize: resp.sp(16), fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(Icons.arrow_forward_ios, size: resp.sp(16), color: Colors.grey),
        ],
      ),
    ),
  );
}





