
import 'package:flutter/material.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/services/doctor/fake_doctors_service.dart';
import 'package:ehr_app/core/models/doctor_model.dart';

class EditDoctorProfilePage extends StatefulWidget {
  final String doctorId;

  const EditDoctorProfilePage({super.key, required this.doctorId});

  @override
  State<EditDoctorProfilePage> createState() =>
      _EditDoctorProfilePageState();
}

class _EditDoctorProfilePageState extends State<EditDoctorProfilePage> {
  late TextEditingController nameCtrl;
  late TextEditingController licenseCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController hospitalCtrl;
  late TextEditingController aboutCtrl;

  DoctorModel? doctor;

  Map<String, String>? selectedSpecialty;
  Map<String, String>? selectedGovernorate;

  bool emailValid = true;
  bool emailExists = false;

  late Responsive r;

  @override
  void initState() {
    super.initState();
    _loadDoctor();
  }

  void _loadDoctor() {
    doctor = FakeDoctorsService.getDoctorById(widget.doctorId);

    if (doctor == null) return;

    String nameWithoutPrefix = doctor!.name;

    if (nameWithoutPrefix.startsWith('DR ')) {
      nameWithoutPrefix = nameWithoutPrefix.substring(3);
    } else if (nameWithoutPrefix.startsWith('د ') ||
        nameWithoutPrefix.startsWith('د.')) {
      nameWithoutPrefix = nameWithoutPrefix.substring(2);
    }

    licenseCtrl =
        TextEditingController(text: doctor!.medicalLicense);
    nameCtrl = TextEditingController(text: nameWithoutPrefix);
    emailCtrl = TextEditingController(text: doctor!.email);
    phoneCtrl = TextEditingController(text: doctor!.phone);
    hospitalCtrl = TextEditingController(text: doctor!.hospital);
    aboutCtrl = TextEditingController(text: doctor!.about);

    selectedSpecialty = AppLookupTables.specialties.entries
        .firstWhere(
          (e) =>
              e.value['en'] == doctor!.specialty ||
              e.value['ar'] == doctor!.specialty,
          orElse: () => MapEntry('', {'en': '', 'ar': ''}),
        )
        .value;

    selectedGovernorate = AppLookupTables.areas.entries
        .firstWhere(
          (e) =>
              e.value['en'] == doctor!.area ||
              e.value['ar'] == doctor!.area,
          orElse: () => MapEntry('', {'en': '', 'ar': ''}),
        )
        .value;
  }

  bool containsArabic(String text) =>
      RegExp(r'[\u0600-\u06FF]').hasMatch(text);

  void _save() {
    final email = emailCtrl.text.trim();

    final emailReg =
        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailReg.hasMatch(email)) {
      setState(() {
        emailValid = false;
        emailExists = false;
      });
      return;
    }

    setState(() => emailValid = true);

    final emailTaken = FakeDoctorsService.getAllDoctors().any(
      (d) =>
          d.email == email && d.id != widget.doctorId,
    );

    if (emailTaken) {
      setState(() => emailExists = true);
      return;
    }

    setState(() => emailExists = false);

    String name = nameCtrl.text.trim();

    if (name.startsWith('DR ')) {
      name = name.substring(3);
    } else if (name.startsWith('د ') ||
        name.startsWith('د.')) {
      name = name.substring(2);
    }

    final prefix = containsArabic(name) ? 'د.' : 'DR';
    final fullName = '$prefix $name';

    FakeDoctorsService.updateDoctor(widget.doctorId, {
      "name": fullName,
      "specialty": selectedSpecialty?['en'],
      "email": email,
      "phone": phoneCtrl.text.trim(),
      "hospital": hospitalCtrl.text.trim(),
      "area": selectedGovernorate?['en'],
      "about": aboutCtrl.text.trim(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    r = Responsive(context);

    if (doctor == null) {
      return Scaffold(
        body: Center(
          child: Text(LocaleHelper.tr('doctorNotFound')),
        ),
      );
    }

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) => Directionality(
        textDirection: LocaleHelper.getTextDirection(),
        child: Scaffold(
          backgroundColor: Colors.grey[100],
          appBar: AppBar(
            centerTitle: true,
            elevation: 0,
            title: Text(LocaleHelper.tr('edit_profile')),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(r.w(16)),
            child: Column(
              children: [
                _field(LocaleHelper.tr('medical_license'),
                    licenseCtrl,
                    readOnly: true,
                    filledColor: Colors.grey.shade200),

                _field(LocaleHelper.tr('name'), nameCtrl),

                GestureDetector(
                  onTap: () => _pickFromList(
                    items: AppLookupTables.specialties.entries
                        .map((e) => e.value)
                        .toList(),
                    selected: selectedSpecialty,
                    onSelect: (s) =>
                        setState(() => selectedSpecialty = s),
                    title: LocaleHelper.tr('chooseSpecialty'),
                  ),
                  child: _customSelector(
                    label: LocaleHelper.tr('specialty'),
                    value: localizedText(selectedSpecialty),
                  ),
                ),

                GestureDetector(
                  onTap: () => _pickFromList(
                    items: AppLookupTables.areas.entries
                        .map((e) => e.value)
                        .toList(),
                    selected: selectedGovernorate,
                    onSelect: (g) =>
                        setState(() => selectedGovernorate = g),
                    title: LocaleHelper.tr('chooseGovernorate'),
                  ),
                  child: _customSelector(
                    label: LocaleHelper.tr('area'),
                    value: localizedText(selectedGovernorate),
                  ),
                ),

                _field(
                  LocaleHelper.tr('email'),
                  emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  validatorMessage: emailValid
                      ? (emailExists
                          ? LocaleHelper.tr('emailExists')
                          : null)
                      : LocaleHelper.tr('invalidEmail'),
                ),

                _field(LocaleHelper.tr('phone'), phoneCtrl),

                _field(LocaleHelper.tr('affiliatedhospital'),
                    hospitalCtrl),

                _field(LocaleHelper.tr('about'), aboutCtrl,
                    maxLines: 4),

                SizedBox(height: r.h(20)),

                GestureDetector(
                  onTap: _save,
                  child: Container(
                    width: double.infinity,
                    padding:
                        EdgeInsets.symmetric(vertical: r.h(12)),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius:
                          BorderRadius.circular(r.w(14)),
                    ),
                    child: Center(
                      child: Text(
                        LocaleHelper.tr('save'),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: r.sp(16),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController ctrl, {
    int maxLines = 1,
    bool readOnly = false,
    Color? filledColor,
    TextInputType? keyboardType,
    String? validatorMessage,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: r.h(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: ctrl,
            maxLines: maxLines,
            readOnly: readOnly,
            keyboardType: keyboardType ?? TextInputType.text,
            decoration: InputDecoration(
              labelText: label,
              filled: true,
              fillColor: filledColor ?? Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(r.w(14)),
              ),
            ),
            style: TextStyle(fontSize: r.sp(13)),
          ),
          if (validatorMessage != null)
            Padding(
              padding: EdgeInsets.only(top: r.h(4)),
              child: Text(
                validatorMessage,
                style: TextStyle(
                  color: Colors.red,
                  fontSize: r.sp(12),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _customSelector({
    required String label,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: r.w(12),
        vertical: r.h(14),
      ),
      margin: EdgeInsets.only(bottom: r.h(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(r.w(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value.isEmpty ? label : value,
            style: TextStyle(
              color:
                  value.isEmpty ? Colors.grey : Colors.black87,
              fontSize: r.sp(14),
            ),
          ),
          const Icon(Icons.arrow_drop_down,
              color: Colors.grey),
        ],
      ),
    );
  }

  String localizedText(Map<String, String>? data) {
    if (data == null) return '';
    return LocaleHelper.isRTL()
        ? data['ar']!
        : data['en']!;
  }

 

  Future<void> _pickFromList({
  required List<Map<String, String>> items,
  required Map<String, String>? selected,
  required Function(Map<String, String>) onSelect,
  required String title,
}) async {
  TextEditingController searchCtrl = TextEditingController();
  List<Map<String, String>> filtered = List.from(items);

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54, 
    builder: (_) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque, 
        onTap: () => Navigator.pop(context),
        child: StatefulBuilder(
          builder: (context, setModalState) {
            final bottomPadding =
                MediaQuery.of(context).viewInsets.bottom;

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
                          top: Radius.circular(r.w(20)),
                        ),
                      ),
                      padding: EdgeInsets.all(r.w(16)),
                      child: Column(
                        children: [
                          Container(
                            width: r.w(50),
                            height: r.h(5),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          SizedBox(height: r.h(12)),

                          Text(
                            title,
                            style: TextStyle(
                              fontSize: r.sp(18),
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: r.h(12)),

                          TextField(
                            controller: searchCtrl,
                            decoration: InputDecoration(
                              hintText: LocaleHelper.tr('search'),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(r.w(12)),
                              ),
                            ),
                            onChanged: (value) {
                              setModalState(() {
                                filtered = items.where((i) {
                                  final text = LocaleHelper.isRTL()
                                      ? i['ar']!
                                      : i['en']!;

                                  return text
                                      .toLowerCase()
                                      .contains(value.toLowerCase());
                                }).toList();
                              });
                            },
                          ),

                          SizedBox(height: r.h(12)),

                          Expanded(
                            child: filtered.isEmpty
                                ? Center(
                                    child: Text(
                                      LocaleHelper.tr('noResultsFound'),
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: r.sp(14),
                                      ),
                                    ),
                                  )
                                : ListView.separated(
                                    controller: controller,
                                    itemCount: filtered.length,
                                    separatorBuilder: (_, __) =>
                                        Divider(color: Colors.grey.shade300),
                                    itemBuilder: (_, index) {
                                      final i = filtered[index];
                                      final isSelected = i == selected;

                                      return ListTile(
                                        title: Text(
                                          LocaleHelper.isRTL()
                                              ? i['ar']!
                                              : i['en']!,
                                          style: TextStyle(
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: isSelected
                                                ? Colors.blue
                                                : Colors.black,
                                          ),
                                        ),
                                        trailing: isSelected
                                            ? const Icon(Icons.check,
                                                color: Colors.blue)
                                            : null,
                                        onTap: () {
                                          onSelect(i);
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



}













