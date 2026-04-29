
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecentVisitsSection extends StatelessWidget {
  final List<Map<String, dynamic>> recentVisits;

  const RecentVisitsSection({
    super.key,
    required this.recentVisits,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    if (recentVisits.isEmpty) {
      return _emptyCard(responsive: responsive);
    }

    final last = recentVisits.first;
    final diagnosis = last['diagnosis'] as String? ?? '';
    final notes = last['notes'] as String? ?? '';
    final date = last['date'] as String? ?? '';

    return Container(
      padding: EdgeInsets.all(responsive.w(14)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.w(16)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (date.isNotEmpty)
            Row(
              children: [
                Icon(Icons.calendar_today,
                    size: responsive.sp(16), color: AppTheme.primaryColor),
                SizedBox(width: responsive.w(6)),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: responsive.sp(12),
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

          if (date.isNotEmpty) SizedBox(height: responsive.h(6)),

          if (diagnosis.isNotEmpty)
            Row(
              children: [
                Icon(Icons.medical_services,
                    size: responsive.sp(16), color: Colors.redAccent),
                SizedBox(width: responsive.w(6)),
                Expanded(
                  child: Text(
                    diagnosis,
                    style: TextStyle(
                      fontSize: responsive.sp(14),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),

          if (notes.isNotEmpty) ...[
            SizedBox(height: responsive.h(4)),
            Row(
              children: [
                Icon(Icons.note_alt,
                    size: responsive.sp(16), color: Colors.orange),
                SizedBox(width: responsive.w(6)),
                Expanded(
                  child: Text(
                    notes,
                    style: TextStyle(
                      fontSize: responsive.sp(12),
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _emptyCard({required Responsive responsive}) {
    return Container(
      padding: EdgeInsets.all(responsive.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.w(16)),
      ),
      child: Row(
        children: [
          Icon(Icons.history, color: Colors.grey, size: responsive.sp(16)),
          SizedBox(width: responsive.w(10)),
          Text(
            LocaleHelper.tr('no_recent_visits'),
            style: TextStyle(
                color: Colors.grey, fontSize: responsive.sp(12)),
          ),
        ],
      ),
    );
  }
}


