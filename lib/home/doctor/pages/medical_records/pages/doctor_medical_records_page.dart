
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import '../widgets/record_card_widget.dart';
import 'add_record_page.dart';

class DoctorMedicalRecordsPage extends StatefulWidget {
  final String doctorId;
  const DoctorMedicalRecordsPage({super.key, required this.doctorId});

  @override
  State<DoctorMedicalRecordsPage> createState() =>
      _DoctorMedicalRecordsPageState();
}

class _DoctorMedicalRecordsPageState
    extends State<DoctorMedicalRecordsPage>
    with AutomaticKeepAliveClientMixin {
  final MedicalRecordsService _service = MedicalRecordsService();
  List<MedicalRecordModel> _records = [];
  List<MedicalRecordModel> _filtered = [];
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;

  late Responsive responsive;

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> _loadRecords() async {
    setState(() => _isLoading = true);
    final data = await _service.getAllRecords();

    final doctorRecords =
        data.where((r) => r.doctorId == widget.doctorId).toList();

    setState(() {
      _records = doctorRecords;
      _filtered = doctorRecords;
      _isLoading = false;
    });
  }

  void _search(String query) {
    setState(() {
      _filtered = _records.where((r) {
        final patient = FakePatientsService.getPatientById(r.patientId);
        if (patient == null) return false;
        final nameMatches =
            patient['name'].toString().toLowerCase().contains(query.toLowerCase());
        final idMatches = patient['id'].toString().contains(query);
        return nameMatches || idMatches;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    responsive = Responsive(context); 

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleHelper.tr("medicalRecords"),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: responsive.sp(22),
            ),
          ),
          elevation: 0,
        ),
        floatingActionButton: _AddRecordButton(
          responsive: responsive,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddRecordPage(doctorId: widget.doctorId),
              ),
            );
            _loadRecords();
          },
        ),
        body: _isLoading
            ? Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        responsive.w(16), responsive.h(16), responsive.w(16), responsive.h(12)),
                    child: Container(
                      height: responsive.h(42),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(responsive.w(12)),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Center(
                        child: TextField(
                          controller: _searchController,
                          onChanged: _search,
                          decoration: InputDecoration(
                            hintText: LocaleHelper.tr("searchByNameOrId"),
                            prefixIcon: Icon(Icons.search, size: responsive.sp(20)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                vertical: responsive.h(10), horizontal: responsive.w(10)),
                          ),
                          style: TextStyle(fontSize: responsive.sp(12)),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _filtered.isEmpty
                        ? Center(
                            child: Text(
                              LocaleHelper.tr("noRecordsFound"),
                              style: TextStyle(
                                  color: Colors.grey, fontSize: responsive.sp(14)),
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.only(bottom: responsive.h(16)),
                            itemCount: _filtered.length,
                            itemBuilder: (context, index) {
                              final record = _filtered[index];
                              return TweenAnimationBuilder<double>(
                                duration:
                                    Duration(milliseconds: 300 + (index * 80)),
                                tween: Tween(begin: 0, end: 1),
                                builder: (context, value, child) {
                                  return Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset:
                                          Offset(0, responsive.h(20) * (1 - value)),
                                      child: child,
                                    ),
                                  );
                                },
                                child: RecordCardWidget(
                                  record: record,
                                  responsive: responsive,
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _AddRecordButton extends StatelessWidget {
  final VoidCallback onTap;
  final Responsive responsive;

  const _AddRecordButton({required this.onTap, required this.responsive});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: responsive.h(60),
        width: responsive.w(60),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(responsive.w(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: responsive.w(8),
              offset: Offset(0, responsive.h(3)),
            ),
          ],
        ),
        child: Icon(Icons.add, color: Colors.white, size: responsive.sp(28)),
      ),
    );
  }
}









