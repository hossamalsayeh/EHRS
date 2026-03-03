
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';

Widget profileInfoItem({
  required IconData icon,
  required String title,
  required String value,
  Color color = Colors.blue,
  VoidCallback? onTap,
}) {
  return Builder(builder: (context) {
    final r = Responsive(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(r.w(16)),
      child: Container(
        margin: EdgeInsets.only(bottom: r.h(12)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(16)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(r.w(10)),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(r.w(12)),
              ),
              child: Icon(icon, color: color, size: r.w(20)),
            ),
            SizedBox(width: r.w(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                        fontSize: r.sp(13),
                        color: Colors.grey,
                      )),
                  SizedBox(height: r.h(4)),
                  Text(
                    value,
                    style: TextStyle(
                        fontSize: r.sp(16),
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.arrow_forward_ios,
                  size: r.w(16), color: Colors.grey),
          ],
        ),
      ),
    );
  });
}










