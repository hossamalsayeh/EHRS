
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'multi_select_medical_section.dart';

class ChronicDiseasesSection extends StatelessWidget {
  final String? disease;
  final Function(String) onEdit;

  const ChronicDiseasesSection({
    super.key,
    required this.disease,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiSelectMedicalSection(
      title: LocaleHelper.tr('chronic_diseases'),
      emptyText: LocaleHelper.tr('no_chronic_disease'),
      editText: LocaleHelper.tr('edit'),
      value: disease,
      items: AppLookupTables.chronicDiseases,
      onSave: onEdit,
    );
  }
}

