
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/core/services/patient/notifiers/recent_visits_notifier.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class RecentVisitsSection extends StatefulWidget {
  final String patientId;
  const RecentVisitsSection({super.key, required this.patientId});

  @override
  State<RecentVisitsSection> createState() => _RecentVisitsSectionState();
}

class _RecentVisitsSectionState extends State<RecentVisitsSection> {
  @override
  void initState() {
    super.initState();
    _loadLastVisit();
  }

  void _loadLastVisit() async {
    final records =
        await MedicalRecordsService().getRecordsByPatientId(widget.patientId);

    if (records.isNotEmpty) {
      records.sort((a, b) => b.date.compareTo(a.date));
      final last = records.first;

      RecentVisitsNotifier.visits.value = [
        {
          'date': "${last.date.day}/${last.date.month}/${last.date.year}",
          'diagnosis': last.diagnosis,
          'notes': last.clinicalNotes,
        }
      ];
    } else {
      RecentVisitsNotifier.visits.value = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return ValueListenableBuilder<List<Map<String, dynamic>>>(
      valueListenable: RecentVisitsNotifier.visits,
      builder: (_, visits, __) {
        if (visits.isEmpty) return _emptyCard(responsive: responsive);

        final visit = visits.first;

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
              Row(
                children: [
                  Icon(Icons.calendar_today,
                      size: responsive.sp(16), color: Colors.blue),
                  SizedBox(width: responsive.w(6)),
                  Text(
                    visit['date'] ?? '',
                    style: TextStyle(
                        fontSize: responsive.sp(12),
                        fontWeight: FontWeight.w600,
                        color: Colors.black87),
                  ),
                ],
              ),
              SizedBox(height: responsive.h(6)),
              Row(
                children: [
                  Icon(Icons.medical_services,
                      size: responsive.sp(16), color: Colors.redAccent),
                  SizedBox(width: responsive.w(6)),
                  Expanded(
                    child: Text(
                      visit['diagnosis'] ?? '',
                      style: TextStyle(
                          fontSize: responsive.sp(14),
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
                ],
              ),
              if (visit['notes'] != null && visit['notes'].isNotEmpty)
                Row(
                  children: [
                    Icon(Icons.note_alt,
                        size: responsive.sp(16), color: Colors.orange),
                    SizedBox(width: responsive.w(6)),
                    Expanded(
                      child: Text(
                        visit['notes'] ?? '',
                        style: TextStyle(
                            fontSize: responsive.sp(12), color: Colors.black54),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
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
            style: TextStyle(color: Colors.grey, fontSize: responsive.sp(12)),
          ),
        ],
      ),
    );
  }
}













