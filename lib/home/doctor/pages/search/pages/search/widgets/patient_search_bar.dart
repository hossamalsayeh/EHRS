
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/cubits/search/medical_history_search_cubit.dart';
import 'package:ehr_app/cubits/search/search_ssn_cubit.dart';
import 'package:ehr_app/cubits/search/search_ssn_state.dart';
import 'package:ehr_app/cubits/search/surgery_search_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class PatientSearchBar extends StatefulWidget {
  const PatientSearchBar({super.key});

  @override
  State<PatientSearchBar> createState() => _PatientSearchBarState();
}

class _PatientSearchBarState extends State<PatientSearchBar> {
  final TextEditingController controller = TextEditingController();
  String? error;

  String _cleanInput(String value) {
    return value.replaceAll(RegExp(r'[^0-9]'), '');
  }

  @override
  void initState() {
    super.initState();
    final ssnState = context.read<SearchSsnCubit>().state;
    if (ssnState is SearchSsnSet) {
      controller.text = ssnState.ssn;
    }
  }

  void _handleSearch() {
    final value = _cleanInput(controller.text);

    if (value.length != 14) {
      setState(() => error = LocaleHelper.tr("ssn_must_be_14_digits"));
      return;
    }

    setState(() => error = null);

    context.read<SearchSsnCubit>().setSsn(value);
    context.read<MedicalHistorySearchCubit>().search(value);
    context.read<SurgerySearchCubit>().search(value);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder<String>(  
      valueListenable: LocaleHelper.languageNotifier,
      builder: (context, _, __) {
        return Directionality(
          textDirection: LocaleHelper.getTextDirection(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: r.h(44),
                      padding: EdgeInsets.symmetric(horizontal: r.w(12)),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(r.w(12)),
                      ),
                      child: TextField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          controller.value = controller.value.copyWith(
                            text: _cleanInput(value),
                            selection: TextSelection.collapsed(
                              offset: _cleanInput(value).length,
                            ),
                          );
                        },
                        decoration: InputDecoration(
                          hintText: LocaleHelper.tr("enter_national_id"), 
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: r.w(10)),
                  GestureDetector(
                    onTap: _handleSearch,
                    child: Container(
                      height: r.h(44),
                      padding: EdgeInsets.symmetric(horizontal: r.w(16)),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(r.w(12)),
                      ),
                      child: const Icon(Icons.search, color: Colors.white),
                    ),
                  ),
                ],
              ),
              if (error != null) ...[
                SizedBox(height: r.h(6)),
                Text(
                  error!,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: r.sp(12),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}


