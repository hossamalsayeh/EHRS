
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/doctor/doctor_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditDoctorProfilePage extends StatefulWidget {
  final String doctorId;
  const EditDoctorProfilePage({super.key, required this.doctorId});

  @override
  State<EditDoctorProfilePage> createState() => _EditDoctorProfilePageState();
}

class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
  late Responsive resp;

  late TextEditingController nameCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController hospitalCtrl;
  late TextEditingController aboutCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController birthDateCtrl;
  late TextEditingController ageCtrl;

  Map<String, String>? selectedSpecialty;
  Map<String, String>? selectedArea;

  String? emailError;
  bool _saving = false;

  String _removePrefix(String name) {
    return name.replaceFirst(RegExp(r'^(د\.|DR)\s*'), '').trim();
  }

  bool _containsArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  String _formatDoctorName(String name) {
    final clean = name.trim();
    final prefix = _containsArabic(clean) ? 'د.' : 'DR';
    return '$prefix $clean';
  }

  void _updateAgeFromBirthDate(DateTime picked) {
    final today = DateTime.now();
    int age = today.year - picked.year;
    if (today.month < picked.month ||
        (today.month == picked.month && today.day < picked.day)) age--;
    setState(() => ageCtrl.text = age.toString());
  }

  @override
  void initState() {
    super.initState();
    final doctor = context.read<DoctorCubit>().currentDoctor;

    nameCtrl = TextEditingController(
      text: _removePrefix(doctor?.name ?? ''),
    );
    phoneCtrl = TextEditingController(text: doctor?.phone ?? '');
    hospitalCtrl = TextEditingController(text: doctor?.hospital ?? '');
    aboutCtrl = TextEditingController(text: doctor?.about ?? '');
    emailCtrl = TextEditingController(text: doctor?.email ?? '');
    birthDateCtrl =
        TextEditingController(text: doctor?.birthDate ?? '');
    ageCtrl = TextEditingController(
      text: doctor?.age?.toString() ?? '',
    );

    if (doctor?.specialty != null) {
      final match = AppLookupTables.specialties.entries.firstWhere(
        (e) =>
            e.value['en'] == doctor!.specialty ||
            e.value['ar'] == doctor.specialty,
        orElse: () => MapEntry(
            '', {'en': doctor!.specialty, 'ar': doctor.specialty}),
      );
      selectedSpecialty = {'en': match.value['en']!, 'ar': match.value['ar']!};
    }

    if (doctor?.area != null && doctor!.area!.isNotEmpty) {
      final match = AppLookupTables.areas.entries.firstWhere(
        (e) =>
            e.value['en'] == doctor.area ||
            e.value['ar'] == doctor.area,
        orElse: () =>
            MapEntry('', {'en': doctor.area!, 'ar': doctor.area!}),
      );
      selectedArea = {'en': match.value['en']!, 'ar': match.value['ar']!};
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    hospitalCtrl.dispose();
    aboutCtrl.dispose();
    emailCtrl.dispose();
    birthDateCtrl.dispose();
    ageCtrl.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  String _localizedSpecialty(Map<String, String>? s) {
    if (s == null) return LocaleHelper.tr('specialty');
    return LocaleHelper.isRTL() ? s['ar']! : s['en']!;
  }

  String _localizedArea(Map<String, String>? a) {
    if (a == null) return LocaleHelper.tr('area');
    return LocaleHelper.isRTL() ? a['ar']! : a['en']!;
  }

  Future<void> _save() async {
    final email = emailCtrl.text.trim();

    setState(() => emailError = null);

    if (!_isValidEmail(email)) {
      setState(() => emailError = LocaleHelper.tr('invalidEmail'));
      return;
    }

    setState(() => _saving = true);

    await context.read<DoctorCubit>().updateDoctor(
      widget.doctorId,
      {
        'name': _formatDoctorName(nameCtrl.text),
        'phone': phoneCtrl.text.trim(),
        'email': email,
        'hospital': hospitalCtrl.text.trim(),
        'about': aboutCtrl.text.trim(),
        'specialty': selectedSpecialty?['en'],
        'area': selectedArea?['en'],
        if (birthDateCtrl.text.trim().isNotEmpty)
          'birthDate': birthDateCtrl.text.trim(),
      },
    );

    if (mounted) {
      setState(() => _saving = false);
      Navigator.pop(context);
    }
  }

  Future<void> _pickBirthDate() async {
    final initial = DateTime.tryParse(birthDateCtrl.text) ?? DateTime(1990);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: LocaleHelper.currentLocale,
    );
    if (picked != null) {
      setState(() {
        birthDateCtrl.text = picked.toIso8601String().split('T')[0];
        _updateAgeFromBirthDate(picked);
      });
    }
  }

  void _showSpecialtySheet() {
    final r = Responsive(context);
    List<Map<String, String>> items = AppLookupTables.specialties.entries
        .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
        .toList();
    List<Map<String, String>> filtered = List.from(items);
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) {
        return GestureDetector(
          onTap: () => Navigator.pop(context),
          behavior: HitTestBehavior.opaque,
          child: StatefulBuilder(
            builder: (context, setModal) {
              final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
              return Directionality(
                textDirection: LocaleHelper.getTextDirection(),
                child: GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.only(bottom: bottomPadding),
                    child: DraggableScrollableSheet(
                      initialChildSize: 0.55,
                      minChildSize: 0.3,
                      maxChildSize: 0.9,
                      builder: (_, controller) => Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                              top: Radius.circular(r.w(20))),
                        ),
                        padding: EdgeInsets.all(r.w(16)),
                        child: Column(
                          children: [
                            _sheetHandle(r),
                            SizedBox(height: r.h(12)),
                            Text(
                              LocaleHelper.tr('chooseSpecialty'),
                              style: TextStyle(
                                  fontSize: r.sp(18),
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: r.h(12)),
                            _searchField(r, searchCtrl, (value) {
                              setModal(() {
                                filtered = items.where((s) {
                                  final text = LocaleHelper.isRTL()
                                      ? s['ar']!
                                      : s['en']!;
                                  return text
                                      .toLowerCase()
                                      .contains(value.toLowerCase());
                                }).toList();
                              });
                            }),
                            SizedBox(height: r.h(12)),
                            Expanded(
                              child: ListView.separated(
                                controller: controller,
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    Divider(color: Colors.grey.shade300),
                                itemBuilder: (_, i) {
                                  final s = filtered[i];
                                  final isSelected =
                                      s['en'] == selectedSpecialty?['en'];
                                  return ListTile(
                                    title: Text(LocaleHelper.isRTL()
                                        ? s['ar']!
                                        : s['en']!),
                                    trailing: isSelected
                                        ? const Icon(Icons.check,
                                            color: Colors.blue)
                                        : null,
                                    onTap: () {
                                      setState(() => selectedSpecialty = s);
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showAreaSheet() {
    final r = Responsive(context);
    List<Map<String, String>> items = AppLookupTables.areas.entries
        .map((e) => {'en': e.value['en']!, 'ar': e.value['ar']!})
        .toList();
    List<Map<String, String>> filtered = List.from(items);
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) {
        return GestureDetector(
          onTap: () => Navigator.pop(context),
          behavior: HitTestBehavior.opaque,
          child: StatefulBuilder(
            builder: (context, setModal) {
              final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
              return Directionality(
                textDirection: LocaleHelper.getTextDirection(),
                child: GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.only(bottom: bottomPadding),
                    child: DraggableScrollableSheet(
                      initialChildSize: 0.55,
                      minChildSize: 0.3,
                      maxChildSize: 0.9,
                      builder: (_, controller) => Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                              top: Radius.circular(r.w(20))),
                        ),
                        padding: EdgeInsets.all(r.w(16)),
                        child: Column(
                          children: [
                            _sheetHandle(r),
                            SizedBox(height: r.h(12)),
                            Text(
                              LocaleHelper.tr('chooseArea'),
                              style: TextStyle(
                                  fontSize: r.sp(18),
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: r.h(12)),
                            _searchField(r, searchCtrl, (value) {
                              setModal(() {
                                filtered = items.where((a) {
                                  final text = LocaleHelper.isRTL()
                                      ? a['ar']!
                                      : a['en']!;
                                  return text
                                      .toLowerCase()
                                      .contains(value.toLowerCase());
                                }).toList();
                              });
                            }),
                            SizedBox(height: r.h(12)),
                            Expanded(
                              child: ListView.separated(
                                controller: controller,
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    Divider(color: Colors.grey.shade300),
                                itemBuilder: (_, i) {
                                  final a = filtered[i];
                                  final isSelected =
                                      a['en'] == selectedArea?['en'];
                                  return ListTile(
                                    title: Text(LocaleHelper.isRTL()
                                        ? a['ar']!
                                        : a['en']!),
                                    trailing: isSelected
                                        ? const Icon(Icons.check,
                                            color: Colors.blue)
                                        : null,
                                    onTap: () {
                                      setState(() => selectedArea = a);
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _sheetHandle(Responsive r) => Container(
        width: r.w(50),
        height: r.h(5),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
      );

  Widget _searchField(
      Responsive r, TextEditingController ctrl, void Function(String) onChanged) {
    return TextField(
      controller: ctrl,
      textAlign:
          LocaleHelper.isRTL() ? TextAlign.right : TextAlign.left,
      decoration: InputDecoration(
        hintText: LocaleHelper.tr('search'),
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.w(12))),
      ),
      onChanged: onChanged,
    );
  }

  Widget _buildTextField(
    TextEditingController ctrl,
    String label, {
    String? errorText,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
    bool readOnly = false,
    Color? filledColor,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: resp.h(12)),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboardType,
        maxLines: maxLines,
        readOnly: readOnly,
        inputFormatters: inputFormatters,
        textAlign: LocaleHelper.getTextAlign(),
        style: TextStyle(fontSize: resp.sp(14)),
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: resp.w(14),
            vertical: resp.h(18),
          ),
          filled: true,
          fillColor: filledColor ?? Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return Padding(
      padding: EdgeInsets.only(bottom: resp.h(12)),
      child: TextField(
        controller: birthDateCtrl,
        readOnly: true,
        textAlign: LocaleHelper.getTextAlign(),
        style: TextStyle(fontSize: resp.sp(14)),
        onTap: _pickBirthDate,
        decoration: InputDecoration(
          labelText: LocaleHelper.tr('date_of_birth'),
          suffixIcon: const Icon(Icons.calendar_today),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: resp.w(14),
            vertical: resp.h(18),
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(10)),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownTile({
    required String label,
    required bool hasValue,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: resp.h(12)),
        padding: EdgeInsets.symmetric(
          horizontal: resp.w(12),
          vertical: resp.h(14),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(resp.w(12)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: hasValue ? Colors.black : Colors.grey,
                fontSize: resp.sp(14),
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          centerTitle: true,
          title: Text(LocaleHelper.tr('edit_profile')),
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: resp.w(20),
              vertical: resp.h(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextField(nameCtrl, LocaleHelper.tr('name')),

                _buildTextField(
                  emailCtrl,
                  LocaleHelper.tr('email'),
                  errorText: emailError,
                  keyboardType: TextInputType.emailAddress,
                ),

                _buildTextField(
                  phoneCtrl,
                  LocaleHelper.tr('phone'),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),

                _buildTextField(
                    hospitalCtrl, LocaleHelper.tr('affiliatedhospital')),

                _buildDropdownTile(
                  label: _localizedSpecialty(selectedSpecialty),
                  hasValue: selectedSpecialty != null,
                  onTap: _showSpecialtySheet,
                ),

                _buildDropdownTile(
                  label: _localizedArea(selectedArea),
                  hasValue: selectedArea != null,
                  onTap: _showAreaSheet,
                ),

                // تاريخ الميلاد - بيختار منه والعمر بيتحسب تلقائي
                _buildDateField(),

                // العمر - read only بيتحسب من تاريخ الميلاد
                _buildTextField(
                  ageCtrl,
                  LocaleHelper.tr('age'),
                  readOnly: true,
                  filledColor: Colors.grey.shade200,
                ),

                _buildTextField(
                  aboutCtrl,
                  LocaleHelper.tr('about'),
                  maxLines: 4,
                ),

                SizedBox(height: resp.h(30)),

                SizedBox(
                  width: double.infinity,
                  height: resp.h(50),
                  child: ElevatedButton(
                    onPressed: _saving ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(resp.w(12)),
                      ),
                    ),
                    child: _saving
                        ? SizedBox(
                            height: resp.sp(18),
                            width: resp.sp(18),
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            LocaleHelper.tr('save'),
                            style: TextStyle(
                              fontSize: resp.sp(18),
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: resp.h(20)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}















