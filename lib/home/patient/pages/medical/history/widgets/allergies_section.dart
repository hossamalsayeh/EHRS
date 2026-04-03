
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'multi_select_medical_section.dart';

class AllergiesSection extends StatelessWidget {
  final String? allergy;
  final Function(String) onEdit;

  const AllergiesSection({
    super.key,
    required this.allergy,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return MultiSelectMedicalSection(
      title: LocaleHelper.tr('allergies'),
      emptyText: LocaleHelper.tr('no_allergies'),
      editText: LocaleHelper.tr('edit'),
      value: allergy,
      items: AppLookupTables.allergies,
      onSave: onEdit,
    );
  }
}















