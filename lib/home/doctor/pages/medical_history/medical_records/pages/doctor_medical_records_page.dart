
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/models/medical_record_model.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_cubit.dart';
import 'package:ehr_app/cubits/medical_records/medical_records_state.dart';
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

class _DoctorMedicalRecordsPageState extends State<DoctorMedicalRecordsPage>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _searchQuery = '';

  late Responsive responsive;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<MedicalRecordsCubit>().state;
      if (state is MedicalRecordsInitial) {
        context.read<MedicalRecordsCubit>().loadDoctorRecords(widget.doctorId);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<MedicalRecordModel> _applyFilter(List<MedicalRecordModel> records) {
    final sorted = records.reversed.toList();

    if (_searchQuery.isEmpty) return sorted;

    return sorted.where((r) {
      final name = (r.patient?.fullName?.isNotEmpty == true
              ? r.patient!.fullName
              : r.patientName)
          .toLowerCase();

      final query = _searchQuery.toLowerCase();

      return name.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    responsive = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        body: BlocConsumer<MedicalRecordsCubit, MedicalRecordsState>(
          listener: (context, state) {
            if (state is MedicalRecordAddSuccess) {
              if (_scrollController.hasClients) {
                _scrollController.jumpTo(0);
              }
            }
          },
          builder: (context, state) {
            if (state is MedicalRecordsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MedicalRecordsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => context
                          .read<MedicalRecordsCubit>()
                          .loadDoctorRecords(widget.doctorId),
                      child: Text(LocaleHelper.tr("retry")),
                    ),
                  ],
                ),
              );
            }

            List<MedicalRecordModel> records = [];
            if (state is MedicalRecordsLoaded) {
              records = state.records;
            } else if (state is MedicalRecordAddSuccess) {
              records = state.records;
            }

            final filtered = _applyFilter(records);

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    responsive.w(16),
                    responsive.h(4),
                    responsive.w(16),
                    responsive.h(12),
                  ),
                  child: SizedBox(
                    height: responsive.h(42),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (q) {
                        setState(() => _searchQuery = q);
                        if (_scrollController.hasClients) {
                          _scrollController.jumpTo(0);
                        }
                      },
                      decoration: InputDecoration(
                        hintText: LocaleHelper.tr("searchByName"),
                        prefixIcon: Icon(Icons.search, size: responsive.sp(20)),
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(responsive.w(12)),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: responsive.w(12),
                        ),
                      ),
                      style: TextStyle(fontSize: responsive.sp(14)),
                    ),
                  ),
                ),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            LocaleHelper.tr("noRecordsFound"),
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: responsive.sp(14)),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding: EdgeInsets.only(bottom: responsive.h(80)),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            return RecordCardWidget(
                              record: filtered[index],
                              responsive: responsive,
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}













