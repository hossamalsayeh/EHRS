
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/medical_records/prescriptions_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import '../widgets/prescription_card.dart';

class ActivePrescriptionsPage extends StatelessWidget {
  final String patientId;
  const ActivePrescriptionsPage({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return BlocBuilder<PrescriptionsCubit, PrescriptionsState>(
      builder: (context, state) {
        if (state is PrescriptionsLoading || state is PrescriptionsInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PrescriptionsError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message,
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(color: Colors.red, fontSize: r.sp(13))),
                SizedBox(height: r.h(12)),
                ElevatedButton(
                  onPressed: () =>
                      context.read<PrescriptionsCubit>().loadAll(),
                  child: Text(LocaleHelper.tr('retry')),
                ),
              ],
            ),
          );
        }

        if (state is! PrescriptionsLoaded) return const SizedBox();

        final records = state.active;

        if (records.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(r.w(16)),
              child: Text(
                LocaleHelper.tr('noActivePrescriptions'),
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: r.sp(14), color: Colors.grey.shade600),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(r.w(16)),
          itemCount: records.length,
          itemBuilder: (_, i) => PrescriptionCard(record: records[i]),
        );
      },
    );
  }
}

