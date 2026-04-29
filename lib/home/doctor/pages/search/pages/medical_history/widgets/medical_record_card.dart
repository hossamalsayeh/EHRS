
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/home/doctor/pages/search/pages/medical_history/medical_records/record_details_page.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:intl/intl.dart';
 
class MedicalRecordCard extends StatefulWidget {
  final MedicalRecordModel record;
  final Responsive responsive;
 
  const MedicalRecordCard({
    super.key,
    required this.record,
    required this.responsive,
  });
 
  @override
  State<MedicalRecordCard> createState() => _MedicalRecordCardState();
}
 
class _MedicalRecordCardState extends State<MedicalRecordCard> {
  bool _pressed = false;
 
  void _onTapDown(TapDownDetails d) => setState(() => _pressed = true);
  void _onTapCancel() => setState(() => _pressed = false);
 
  void _onTapUp(TapUpDetails d) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (mounted) setState(() => _pressed = false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecordDetailsSearchPage(record: widget.record),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    final r = widget.responsive;
    final primaryColor = Theme.of(context).primaryColor;
 
    final doctorName = widget.record.doctorName.isNotEmpty
        ? widget.record.doctorName
        : 'Doctor';
 
    return ValueListenableBuilder<String>(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: GestureDetector(
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              transform: _pressed
                  ? (Matrix4.identity()..scale(0.97))
                  : Matrix4.identity(),
              margin: EdgeInsets.symmetric(
                  horizontal: r.w(2), vertical: r.h(8)),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          doctorName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: r.sp(15),
                            color: const Color(0xFF1A1A2E),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: r.w(8)),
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
                              DateFormat('dd/MM/yyyy')
                                  .format(widget.record.date),
                              style: TextStyle(
                                  fontSize: r.sp(10),
                                  fontWeight: FontWeight.w600,
                                  color: primaryColor),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: r.w(8)),
                      Icon(Icons.arrow_forward_ios_rounded,
                          size: r.sp(14), color: Colors.grey.shade400),
                    ],
                  ),
 
                  if (widget.record.diagnosis != null &&
                      widget.record.diagnosis!.isNotEmpty) ...[
                    SizedBox(height: r.h(14)),
                    Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey.shade100),
                    SizedBox(height: r.h(14)),
                    _sectionTitle(
                        r, LocaleHelper.tr('diagnosis'), primaryColor),
                    SizedBox(height: r.h(8)),
                    _contentBox(
                        r, widget.record.diagnosis!, primaryColor),
                  ],
 
                  if (widget.record.treatment != null &&
                      widget.record.treatment!.isNotEmpty) ...[
                    SizedBox(height: r.h(12)),
                    _sectionTitle(
                        r, LocaleHelper.tr('treatment'), primaryColor),
                    SizedBox(height: r.h(8)),
                    _contentBox(
                        r, widget.record.treatment!, primaryColor),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
 
  Widget _sectionTitle(Responsive r, String title, Color primaryColor) {
    return Row(
      children: [
        Container(
          width: r.w(3),
          height: r.h(16),
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(r.w(2)),
          ),
        ),
        SizedBox(width: r.w(8)),
        Text(
          title,
          style: TextStyle(
            fontSize: r.sp(13),
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
        ),
      ],
    );
  }
 
  Widget _contentBox(Responsive r, String text, Color primaryColor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.w(12)),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.04),
        borderRadius: BorderRadius.circular(r.w(12)),
        border: Border.all(color: primaryColor.withOpacity(0.08)),
      ),
      child: Text(
        text,
        style: TextStyle(
            fontSize: r.sp(13), color: const Color(0xFF333333)),
      ),
    );
  }
}
 


