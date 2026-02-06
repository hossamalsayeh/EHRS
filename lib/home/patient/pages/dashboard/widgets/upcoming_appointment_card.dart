
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:intl/intl.dart';

class UpcomingAppointmentCard extends StatelessWidget {
  final String doctorName;
  final DateTime date;
  final VoidCallback onViewAll;

  const UpcomingAppointmentCard({
    super.key,
    required this.doctorName,
    required this.date,
    required this.onViewAll,
  });

  String _formatDate() {
    return DateFormat.yMMMMd(
      LocaleHelper.currentLanguage,
    ).format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12), 
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.calendar_month,
              color: Colors.blue,
              size: 20, 
            ),
          ),

          const SizedBox(width: 10),

          /// Doctor + Date
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13, 
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _formatDate(),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          /// View All Button
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onViewAll,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                LocaleHelper.tr('view_all_appointments'),
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontSize: 11, 
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

