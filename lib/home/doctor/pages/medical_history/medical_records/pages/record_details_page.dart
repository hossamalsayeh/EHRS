
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'record_image_viewer_page.dart';
import 'record_patient_profile_page.dart';

class RecordDetailsPage extends StatelessWidget {
  final MedicalRecordModel record;

  const RecordDetailsPage({super.key, required this.record});

  // 🔥 FIX IMAGE URL
  String _toFullUrl(String? path) {
    if (path == null) return '';

    final cleanPath = path.trim();
    if (cleanPath.isEmpty) return '';

    if (cleanPath.startsWith('http')) return cleanPath;

    if (cleanPath.startsWith('file://')) {
      return cleanPath.replaceFirst('file://', '');
    }

    const baseUrl = 'http://192.168.1.17:5175';

    return cleanPath.startsWith('/')
        ? '$baseUrl$cleanPath'
        : '$baseUrl/$cleanPath';
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final formattedDate = DateFormat('dd/MM/yyyy').format(record.date);

    final items = <_TimelineItem>[
      if (record.chiefComplaint?.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.sick,
          title: LocaleHelper.tr("chiefComplaint"),
          content: record.chiefComplaint!,
        ),
      if (record.diagnosis?.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.health_and_safety,
          title: LocaleHelper.tr("diagnosis"),
          content: record.diagnosis!,
        ),
      if (record.treatment?.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.medication,
          title: LocaleHelper.tr("treatment"),
          content: record.treatment!,
        ),
      if (record.clinicalNotes?.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.notes,
          title: LocaleHelper.tr("clinicalNotes"),
          content: record.clinicalNotes!,
        ),
      if (record.radiology?.imageUrl.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.monitor_heart,
          title: LocaleHelper.tr("radiologyImage"),
          imageUrl: _toFullUrl(record.radiology!.imageUrl),
        ),
      if (record.prescription?.imageUrl.isNotEmpty == true)
        _TimelineItem(
          icon: Icons.receipt_long,
          title: LocaleHelper.tr("prescriptionImage"),
          imageUrl: _toFullUrl(record.prescription!.imageUrl),
        ),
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
          itemCount: items.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return _PatientHeader(
                record: record,
                formattedDate: formattedDate,
                r: r,
                toFullUrl: _toFullUrl,
              );
            }
            return _TimelineCard(item: items[index - 1]);
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────


class _PatientHeader extends StatefulWidget {
  final MedicalRecordModel record;
  final String formattedDate;
  final Responsive r;
  final String Function(String?) toFullUrl;

  const _PatientHeader({
    required this.record,
    required this.formattedDate,
    required this.r,
    required this.toFullUrl,
  });

  @override
  State<_PatientHeader> createState() => _PatientHeaderState();
}

class _PatientHeaderState extends State<_PatientHeader> {
  bool _pressed = false;

  void _openProfile() {
    final patient = widget.record.patient;
    if (patient != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RecordPatientProfilePage(patient: patient),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.r;
    final primaryColor = Theme.of(context).primaryColor;
    final patient = widget.record.patient;

    final patientName = patient?.fullName.isNotEmpty == true
        ? patient!.fullName
        : widget.record.patientName;

    final patientId = patient?.id ?? widget.record.patientId;
    final profilePicUrl = widget.toFullUrl(patient?.profilePicture);

    return GestureDetector(
      onTapDown: patient != null ? (_) => setState(() => _pressed = true) : null,
      onTapUp: patient != null
          ? (_) async {
              await Future.delayed(const Duration(milliseconds: 80));
              if (mounted) setState(() => _pressed = false);
              _openProfile();
            }
          : null,
      onTapCancel: patient != null ? () => setState(() => _pressed = false) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: EdgeInsets.symmetric(
            horizontal: r.w(0), vertical: r.h(8)),
        padding: EdgeInsets.all(r.w(16)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── صورة المريض ──
            CircleAvatar(
              radius: r.sp(22),
              backgroundColor: primaryColor.withOpacity(0.1),
              backgroundImage: profilePicUrl.isNotEmpty
                  ? NetworkImage(profilePicUrl)
                  : const AssetImage('images/patient.avif')
                      as ImageProvider,
            ),
            SizedBox(width: r.w(12)),

            // ── الاسم والـ badges ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    patientName,
                    style: TextStyle(
                      fontSize: r.sp(15),
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1A1A2E),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: r.h(6)),
                  Wrap(
                    spacing: r.w(6),
                    runSpacing: r.h(4),
                    children: [
                      // badge الـ ID
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: r.w(8), vertical: r.h(4)),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.07),
                          border: Border.all(
                              color: primaryColor.withOpacity(0.18)),
                          borderRadius: BorderRadius.circular(r.w(8)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.badge_outlined,
                                size: r.sp(11), color: primaryColor),
                            SizedBox(width: r.w(4)),
                            Text(
                              '${LocaleHelper.tr("patient_id")}: ',
                              style: TextStyle(
                                  fontSize: r.sp(10), color: primaryColor),
                            ),
                            Text(
                              patientId.toString(),
                              style: TextStyle(
                                fontSize: r.sp(10),
                                fontWeight: FontWeight.w700,
                                color: primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // badge التاريخ
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: r.w(8), vertical: r.h(4)),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.07),
                          border: Border.all(
                              color: primaryColor.withOpacity(0.18)),
                          borderRadius: BorderRadius.circular(r.w(8)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.calendar_today_outlined,
                                size: r.sp(11), color: primaryColor),
                            SizedBox(width: r.w(4)),
                            Text(
                              widget.formattedDate,
                              style: TextStyle(
                                fontSize: r.sp(10),
                                fontWeight: FontWeight.w600,
                                color: primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── سهم لو في profile ──
            if (patient != null)
              Icon(Icons.arrow_forward_ios_rounded,
                  size: r.sp(14), color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}



class _TimelineItem {
  final String title;
  final String? content;
  final String? imageUrl;
  final IconData icon;

  _TimelineItem({
    required this.icon,
    required this.title,
    this.content,
    this.imageUrl,
  });
}


class _TimelineCard extends StatelessWidget {
  final _TimelineItem item;

  const _TimelineCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final isImage = item.imageUrl?.isNotEmpty == true;

    return Padding(
      padding: EdgeInsets.only(bottom: r.h(6)),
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
              ),
            ],
          ),
          SizedBox(width: r.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: r.sp(14),
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: r.h(6)),

                if (isImage)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecordImageViewerPage(
                            imagePath: item.imageUrl!,
                            heroTag: item.imageUrl!,
                            title: item.title,
                          ),
                        ),
                      );
                    },
                    child: Hero(
                      tag: item.imageUrl!,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(r.w(12)),
                        child: Image.network(
                          item.imageUrl!,
                          height: r.h(150),
                          width: double.infinity,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              height: r.h(150),
                              color: Colors.grey.shade100,
                              child: const Center(
                                  child: CircularProgressIndicator()),
                            );
                          },
                          errorBuilder: (_, __, ___) => Container(
                            height: r.h(150),
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.broken_image),
                          ),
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
                    child: Text(item.content ?? ""),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

