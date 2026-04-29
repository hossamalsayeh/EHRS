
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/services/patient/medical_records_service.dart';
import 'package:ehr_app/cubits/medical_records/imaging_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/home/patient/pages/medical/imaging/widgets/imaging_card.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ImagingPage extends StatelessWidget {
  final String patientId;
  const ImagingPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final res = Responsive(context);

    return BlocProvider(
      create: (_) => ImagingCubit(MedicalRecordsService())..loadImaging(),
      child: BlocBuilder<ImagingCubit, ImagingState>(
        builder: (context, state) {
          if (state is ImagingLoading || state is ImagingInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ImagingError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.red, fontSize: res.sp(13))),
                  SizedBox(height: res.h(12)),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<ImagingCubit>().loadImaging(),
                    child: Text(LocaleHelper.tr('retry')),
                  ),
                ],
              ),
            );
          }

          if (state is! ImagingLoaded) return const SizedBox();

          final records = state.records
              .where((r) =>
                  r.radiology != null && r.radiology!.imageUrl.isNotEmpty)
              .toList();

          if (records.isEmpty) {
            return Center(
              child: Text(
                LocaleHelper.tr('no_radiology_records'),
                style: TextStyle(
                  fontSize: res.sp(14),
                  color: Colors.grey.shade600,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(res.w(16)),
            itemCount: records.length,
            itemBuilder: (_, i) => ImagingCard(record: records[i]),
          );
        },
      ),
    );
  }
}

