
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'record_image_viewer_page.dart';

class RecordDetailsSearchPage extends StatelessWidget {
  final MedicalRecordModel record;

  const RecordDetailsSearchPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    final formattedDate = DateFormat('dd/MM/yyyy').format(record.date);

    final items = <_TimelineItem>[


      if (record.chiefComplaint != null && record.chiefComplaint!.isNotEmpty)
        _TimelineItem(
            icon: Icons.sick,
            title: LocaleHelper.tr("chiefComplaint"),
            content: record.chiefComplaint!),

      if (record.diagnosis != null && record.diagnosis!.isNotEmpty)
        _TimelineItem(
            icon: Icons.health_and_safety,
            title: LocaleHelper.tr("diagnosis"),
            content: record.diagnosis!),

      if (record.treatment != null && record.treatment!.isNotEmpty)
        _TimelineItem(
            icon: Icons.medication,
            title: LocaleHelper.tr("treatment"),
            content: record.treatment!),

      if (record.clinicalNotes != null && record.clinicalNotes!.isNotEmpty)
        _TimelineItem(
            icon: Icons.notes,
            title: LocaleHelper.tr("clinicalNotes"),
            content: record.clinicalNotes!),

      if (record.radiology != null && record.radiology!.image.isNotEmpty)
        _TimelineItem(
            icon: Icons.monitor_heart,
            title: LocaleHelper.tr("radiologyImage"),
            imagePath: record.radiology!.image),

      if (record.prescription != null &&
          record.prescription!.image.isNotEmpty)
        _TimelineItem(
            icon: Icons.receipt_long,
            title: LocaleHelper.tr("prescriptionImage"),
            imagePath: record.prescription!.image),
    ];

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
  LocaleHelper.tr("medicalRecordDetails"),
  style: TextStyle(fontSize: r.sp(18)),
),
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(r.w(16)),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return _TimelineCard(item: item);
          },
        ),
      ),
    );
  }
}

class _TimelineItem {
  final String title;
  final String? content;
  final String? imagePath;
  final IconData icon;

  _TimelineItem({
    required this.icon,
    required this.title,
    this.content,
    this.imagePath,
  });
}

class _TimelineCard extends StatelessWidget {
  final _TimelineItem item;
  const _TimelineCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final bool isImage = item.imagePath != null && item.imagePath!.isNotEmpty;

    return Padding(
      padding: EdgeInsets.only(bottom: r.h(4)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(r.w(8)),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon,
                    color: Colors.blueAccent, size: r.sp(16)),
              ),
              Container(
                width: 2,
                height: isImage ? r.h(120) : r.h(60),
                color: Colors.grey.shade300,
              )
            ],
          ),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: r.sp(14),
                        color: Theme.of(context).primaryColor)),
                SizedBox(height: r.h(2)),
                if (isImage)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecordImageViewerSearchPage(
                            imagePath: item.imagePath!,
                            heroTag: item.imagePath!,
                            title: item.title,
                          ),
                        ),
                      );
                    },
                    child: Hero(
                      tag: item.imagePath!,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(r.w(12)),
                        child: Image(
                          image: item.imagePath!.startsWith('assets/')
                              ? AssetImage(item.imagePath!)
                              : FileImage(File(item.imagePath!))
                                  as ImageProvider,
                          height: r.h(150),
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(r.w(12)),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(r.w(12)),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      item.content ?? "",
                      style:
                          TextStyle(fontSize: r.sp(13), height: 1.4),
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}










