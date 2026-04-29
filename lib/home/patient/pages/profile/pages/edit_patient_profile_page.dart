
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/patient_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/cubits/patient/patient_cubit.dart';
 
class EditPatientProfilePage extends StatefulWidget {
  final String patientId;
  const EditPatientProfilePage({super.key, required this.patientId});
 
  @override
  State<EditPatientProfilePage> createState() => _EditPatientProfilePageState();
}
 
class _EditPatientProfilePageState extends State<EditPatientProfilePage> {
  PatientModel? patientData;
  bool _loading = true;
  String? _errorMessage;
 
  String genderKey = 'male';
  String bloodTypeKey = '';
 
  final List<String> bloodTypes = ['A+','A-','B+','B-','AB+','AB-','O+','O-'];
  final List<String> genders = ['male', 'female']; 
 
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController heightController;
  late TextEditingController weightController;
  late TextEditingController ageController;
  late TextEditingController birthDateController;
  late TextEditingController _patientIdController;
  late TextEditingController _ssnController;
 
  String? emailError;
 
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
    heightController = TextEditingController();
    weightController = TextEditingController();
    ageController = TextEditingController();
    birthDateController = TextEditingController();
    _patientIdController = TextEditingController();
    _ssnController = TextEditingController();
 
    final state = context.read<PatientCubit>().state;
    if (state is PatientLoaded) {
      _initFromPatient(state.patient);
    } else {
      _loadPatient();
    }
  }
 
  void _initFromPatient(PatientModel patient) {
    patientData = patient;
 
    genderKey = patient.gender.toLowerCase();
    if (!genders.contains(genderKey)) genderKey = 'male';
 
    bloodTypeKey = patient.bloodType ?? '';
 
    nameController.text = patient.fullName;
    emailController.text = patient.email;
    phoneController.text = patient.contactNumber ?? '';
    addressController.text = patient.address ?? '';
    heightController.text = patient.heightCm?.toStringAsFixed(0) ?? '';
    weightController.text = patient.weightKg?.toStringAsFixed(0) ?? '';
    ageController.text = patient.age;
    birthDateController.text = patient.birthDate ?? '';
    _patientIdController.text = patient.id.toString();
    _ssnController.text = patient.ssn;
 
    setState(() => _loading = false);
  }
 
  Future<void> _loadPatient() async {
    setState(() => _loading = true);
    try {
      await context.read<PatientCubit>().loadPatient(widget.patientId);
      if (!mounted) return;
      final state = context.read<PatientCubit>().state;
      if (state is PatientLoaded) {
        _initFromPatient(state.patient);
      } else {
        setState(() { _loading = false; _errorMessage = 'Failed to load'; });
      }
    } catch (e) {
      if (mounted) setState(() { _loading = false; _errorMessage = e.toString(); });
    }
  }
 
  @override
  void dispose() {
    for (final c in [nameController, emailController, phoneController,
        addressController, heightController, weightController,
        ageController, birthDateController, _patientIdController, _ssnController]) {
      c.dispose();
    }
    super.dispose();
  }
 
  bool isValidEmail(String email) =>
      RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email);
 
  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();
 
  void _save() {
    if (patientData == null) return;
    final email = emailController.text.trim();
    setState(() => emailError = null);
    if (!isValidEmail(email)) {
      setState(() => emailError = LocaleHelper.tr('invalidEmail'));
      return;
    }
    final updated = patientData!.copyWith(
      fullName: nameController.text.trim(),
      gender: _capitalize(genderKey),
      birthDate: birthDateController.text.isEmpty ? null : birthDateController.text,
      bloodType: bloodTypeKey.isEmpty ? null : bloodTypeKey,
      email: email,
      contactNumber: phoneController.text.trim(),
      address: addressController.text.trim(),
      heightCm: double.tryParse(heightController.text),
      weightKg: double.tryParse(weightController.text),
    );
    context.read<PatientCubit>().updatePatientData(updated);
    Navigator.pop(context);
  }
 
  void _updateAgeFromBirthDate(DateTime picked) {
    final today = DateTime.now();
    int age = today.year - picked.year;
    if (today.month < picked.month ||
        (today.month == picked.month && today.day < picked.day)) age--;
    setState(() => ageController.text = age.toString());
  }
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
 
    if (_loading) {
      return Scaffold(
        appBar: AppBar(elevation: 0, centerTitle: true,
            title: Text(LocaleHelper.tr('edit_profile'))),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
 
    if (_errorMessage != null || patientData == null) {
      return Scaffold(
        appBar: AppBar(elevation: 0, centerTitle: true,
            title: Text(LocaleHelper.tr('edit_profile'))),
        body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text(_errorMessage ?? 'Could not load data'),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadPatient, child: const Text('Retry')),
          ],
        )),
      );
    }
 
    return Directionality(
      textDirection: LocaleHelper.isRTL() ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(elevation: 0, centerTitle: true,
          title: Text(LocaleHelper.tr('edit_profile'),
              style: TextStyle(fontSize: r.sp(20)))),
        body: ListView(
          padding: EdgeInsets.fromLTRB(r.w(16), r.h(30), r.w(16), r.h(100)),
          children: [
            _readOnly(LocaleHelper.tr('patient_id'), _patientIdController),
            _readOnly(LocaleHelper.tr('ssn'), _ssnController),
            _field(LocaleHelper.tr('full_name'), nameController),
            _dropdown(LocaleHelper.tr('gender'), genders, genderKey,
                (v) => setState(() => genderKey = v)),
            _dateField(LocaleHelper.tr('date_of_birth'), birthDateController),
            _field(LocaleHelper.tr('email'), emailController, errorText: emailError),
            _field(LocaleHelper.tr('phone'), phoneController),
            _field(LocaleHelper.tr('address'), addressController),
            _dropdown(LocaleHelper.tr('blood_type'), bloodTypes, bloodTypeKey,
                (v) => setState(() => bloodTypeKey = v)),
            _field(LocaleHelper.tr('height_cm'), heightController, numbersOnly: true),
            _field(LocaleHelper.tr('weight_kg'), weightController, numbersOnly: true),
            _readOnly(LocaleHelper.tr('age'), ageController),
            SizedBox(height: r.h(24)),
            _PressableCard(
              onTap: _save,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: r.h(14)),
                decoration: BoxDecoration(
                  // color: Colors.lightBlue,
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(r.w(12)),
                ),
                child: Center(child: Text(LocaleHelper.tr('save'),
                  style: TextStyle(fontSize: r.sp(18),
                      fontWeight: FontWeight.bold, color: Colors.white))),
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _readOnly(String label, TextEditingController ctrl) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextField(readOnly: true, controller: ctrl,
      decoration: InputDecoration(
        filled: true, fillColor: Colors.grey.shade200, labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      )),
  );
 
  Widget _field(String label, TextEditingController ctrl,
      {bool numbersOnly = false, String? errorText}) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextField(controller: ctrl,
      keyboardType: numbersOnly ? TextInputType.number : TextInputType.text,
      inputFormatters: numbersOnly ? [FilteringTextInputFormatter.digitsOnly] : null,
      decoration: InputDecoration(
        filled: true, fillColor: Colors.white, labelText: label,
        errorText: errorText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      )),
  );
 
  Widget _dropdown(String label, List<String> items, String selected,
      Function(String) onChanged) {
    final safeValue = items.contains(selected) ? selected : items.first;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: safeValue,
        items: items.map((e) => DropdownMenuItem(
            value: e, child: Text(LocaleHelper.tr(e)))).toList(),
        onChanged: (val) { if (val != null) onChanged(val); },
        decoration: InputDecoration(
          filled: true, fillColor: Colors.white, labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
 
  Widget _dateField(String label, TextEditingController ctrl) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextField(controller: ctrl, readOnly: true,
      decoration: InputDecoration(
        filled: true, fillColor: Colors.white, labelText: label,
        suffixIcon: const Icon(Icons.calendar_today),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onTap: () async {
        final picked = await showDatePicker(context: context,
          initialDate: DateTime.tryParse(ctrl.text) ?? DateTime(2000),
          firstDate: DateTime(1900), lastDate: DateTime.now());
        if (picked != null) {
          setState(() {
            ctrl.text = picked.toIso8601String().split('T')[0];
            _updateAgeFromBirthDate(picked);
          });
        }
      }),
  );
}
 
class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _PressableCard({required this.child, required this.onTap});
 
  @override
  State<_PressableCard> createState() => _PressableCardState();
}
 
class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 60));
        if (mounted) setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(scale: _pressed ? 0.97 : 1.0,
          duration: const Duration(milliseconds: 60), child: widget.child),
    );
  }
}

