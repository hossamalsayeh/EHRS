
import 'package:ehr_app/auth/base/register_base_page.dart';
import 'package:ehr_app/core/session/auth_session.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class PatientRegisterPage extends StatefulWidget {
  const PatientRegisterPage({super.key});

  @override
  State<PatientRegisterPage> createState() => _PatientRegisterPageState();
}

class _PatientRegisterPageState extends State<PatientRegisterPage> {
  final TextEditingController nationalIdController = TextEditingController();

  String gender = "Male";
  DateTime? birthDate;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return RegisterBasePage(
      title: LocaleHelper.tr('registerPatientTitle'),
      extraFieldHint: LocaleHelper.tr('nationalId'),
      extraController: nationalIdController,
      extraLength: 14,
      extraErrorKey: 'nationalIdMustBe14Digits',
      role: UserRole.patient,
      getGender: () => gender,
      getBirthDate: () => birthDate,
      extraSection: Column(
        children: [
          SizedBox(height: responsive.h(12)),
          DropdownButtonFormField<String>(
            value: gender,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: responsive.w(14),
                vertical: responsive.h(18),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(responsive.w(10)),
              ),
            ),
            items: [
              DropdownMenuItem(
                value: "Male",
                child: Text(LocaleHelper.tr('male')),
              ),
              DropdownMenuItem(
                value: "Female",
                child: Text(LocaleHelper.tr('female')),
              ),
            ],
            onChanged: (v) => setState(() => gender = v!),
          ),
          SizedBox(height: responsive.h(15)),
          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime(2000),
                firstDate: DateTime(1950),
                lastDate: DateTime.now(),
                locale: Locale(LocaleHelper.currentLanguage),
              );
              if (picked != null) {
                setState(() => birthDate = picked);
              }
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: responsive.w(14),
                vertical: responsive.h(18),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(responsive.w(10)),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    birthDate == null
                        ? LocaleHelper.tr('selectBirthDate')
                        : birthDate!.toIso8601String().split('T')[0],
                  ),
                  const Icon(Icons.calendar_today),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


