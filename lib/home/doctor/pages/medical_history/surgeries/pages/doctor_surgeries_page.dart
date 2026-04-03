
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/core/services/patient/surgeries_service.dart';
import 'package:ehr_app/core/services/patient/fake_patients_service.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DoctorSurgeriesPage extends StatefulWidget {
  final String doctorId;

  const DoctorSurgeriesPage({super.key, required this.doctorId});

  @override
  State<DoctorSurgeriesPage> createState() => _DoctorSurgeriesPageState();
}

class _DoctorSurgeriesPageState extends State<DoctorSurgeriesPage>
    with AutomaticKeepAliveClientMixin {

  final SurgeryService _service = SurgeryService();

  List<SurgeryModel> _surgeries = [];
  List<SurgeryModel> _filtered = [];

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = true;
  late Responsive resp;

  @override
  void initState() {
    super.initState();
    _loadSurgeries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadSurgeries() async {
    setState(() => _isLoading = true);

    final data = await _service.getAll();

    final filtered =
        data.where((s) => s.doctorId == widget.doctorId).toList();

    setState(() {
      _surgeries = filtered;
      _filtered = filtered.reversed.toList();
      _isLoading = false;
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _search(String query) {
    final filtered = _surgeries.where((s) {
      final patient = FakePatientsService.getPatientById(s.patientId);
      if (patient == null) return false;

      return patient.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      _filtered = filtered.reversed.toList();
    });

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    resp = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        floatingActionButton: _AddSurgeryButton(
          resp: resp,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddSurgeryPage(doctorId: widget.doctorId),
              ),
            );

            _loadSurgeries();
          },
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        resp.w(16), resp.h(4), resp.w(16), resp.h(12)),
                    child: Container(
                      height: resp.h(42),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(resp.w(12)),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Center(
                        child: TextField(
                          controller: _searchController,
                          onChanged: _search,
                          decoration: InputDecoration(
                            hintText: LocaleHelper.tr("searchByName"),
                            prefixIcon:
                                Icon(Icons.search, size: resp.sp(20)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                vertical: resp.h(10),
                                horizontal: resp.w(10)),
                          ),
                          style: TextStyle(fontSize: resp.sp(12)),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _filtered.isEmpty
                        ? Center(
                            child: Text(
                              LocaleHelper.tr("no_surgeries_found"),
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: resp.sp(14),
                              ),
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            padding: EdgeInsets.only(bottom: resp.h(16)),
                            itemCount: _filtered.length,
                            itemBuilder: (context, index) {
                              final surgery = _filtered[index];

                              return SurgeryCardWidget(
  key: ValueKey(surgery.id),
  surgery: surgery,
  resp: resp,
  onUpdated: _loadSurgeries,
);
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _AddSurgeryButton extends StatelessWidget {
  final VoidCallback onTap;
  final Responsive resp;

  const _AddSurgeryButton({
    required this.onTap,
    required this.resp,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: resp.h(60),
        width: resp.w(60),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(resp.w(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: resp.w(8),
              offset: Offset(0, resp.h(3)),
            ),
          ],
        ),
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: resp.sp(28),
        ),
      ),
    );
  }
}











