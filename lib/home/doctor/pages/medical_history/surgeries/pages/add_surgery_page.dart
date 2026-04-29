
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class AddSurgeryPage extends StatefulWidget {
  final String doctorId;
  final SurgeryModel? surgeryToEdit;

  const AddSurgeryPage({
    super.key,
    required this.doctorId,
    this.surgeryToEdit,
  });

  @override
  State<AddSurgeryPage> createState() => _AddSurgeryPageState();
}

class _AddSurgeryPageState extends State<AddSurgeryPage> {
  final _patientIdCtrl = TextEditingController();
  final _surgeryTypeCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime? _surgeryDate;
  bool _isLoading = false;

  OverlayEntry? _overlay;
  bool _disposed = false;

  late Responsive resp;

  @override
  void initState() {
    super.initState();
    if (widget.surgeryToEdit != null) {
      _patientIdCtrl.text = widget.surgeryToEdit!.patientIdInt.toString();
      _surgeryTypeCtrl.text = widget.surgeryToEdit!.surgeryType;
      _notesCtrl.text = widget.surgeryToEdit!.notes;
      _surgeryDate = widget.surgeryToEdit!.date;
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _overlay?.remove();
    _overlay = null;
    _patientIdCtrl.dispose();
    _surgeryTypeCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void showMessage(String text) {
    if (!mounted || _disposed) return;
    _overlay?.remove();

    final isArabic = LocaleHelper.currentLanguage == 'ar';
    final dir = LocaleHelper.getTextDirection();

    _overlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          left: 16,
          right: 16,
          child: Directionality(
            textDirection: dir,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline,
                        color: Color(0xffFF4D4F), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        textAlign: isArabic
                            ? TextAlign.right
                            : TextAlign.left,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context, rootOverlay: true).insert(_overlay!);

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted || _disposed) return;
      _overlay?.remove();
      _overlay = null;
    });
  }









  Future<void> _submit() async {
  final patientIdText = _patientIdCtrl.text.trim();
  final surgeryType = _surgeryTypeCtrl.text.trim();
  final notes = _notesCtrl.text.trim();

  if (patientIdText.isEmpty ||
      surgeryType.isEmpty ||
      _surgeryDate == null) {
    showMessage(LocaleHelper.tr('complete_all_fields'));
    return;
  }

  final patientId = int.tryParse(patientIdText);
  if (patientId == null) {
    showMessage(LocaleHelper.tr('patientNotRegistered'));
    return;
  }

  setState(() => _isLoading = true);

  try {
    final cubit = context.read<SurgeriesCubit>();

    if (widget.surgeryToEdit != null) {
      await cubit.updateSurgery(
        surgeryId: widget.surgeryToEdit!.surgeryId,
        patientId: patientId,
        surgeryType: surgeryType,
        date: _surgeryDate!,
        notes: notes,
      );
    } else {
      await cubit.addSurgery(
        patientId: patientId,
        surgeryType: surgeryType,
        date: _surgeryDate!,
        notes: notes,
      );
    }
  } finally {
    if (mounted) setState(() => _isLoading = false);
  }
}


  Widget _buildInput(String label, TextEditingController controller,
      {int maxLines = 1, TextInputType? keyboardType}) {
    return Container(
      margin: EdgeInsets.only(bottom: resp.h(16)),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: TextStyle(fontSize: resp.sp(14)),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(
              horizontal: resp.w(12), vertical: resp.h(14)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(resp.w(14)),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return Container(
      margin: EdgeInsets.only(bottom: resp.h(16)),
      child: InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: _surgeryDate ?? DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            locale: LocaleHelper.currentLocale,
          );
          if (date != null) {
            setState(() => _surgeryDate = date);
          }
        },
        child: Container(
          padding: EdgeInsets.all(resp.w(12)),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(resp.w(14)),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              const Icon(Icons.calendar_today),
              SizedBox(width: resp.w(8)),
              Text(
                _surgeryDate == null
                    ? LocaleHelper.tr('select_surgery_date')
                    : DateFormat('dd/MM/yyyy',
                            LocaleHelper.currentLanguage)
                        .format(_surgeryDate!),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    resp = Responsive(context);

    return BlocListener<SurgeriesCubit, SurgeriesState>(
      listener: (context, state) {
        if (!mounted) return;

        if (state is SurgeriesError) {
          showMessage(state.message);
        }

        if (state is SurgeryActionSuccess) {
          showMessage(LocaleHelper.tr('success'));
          Future.delayed(const Duration(milliseconds: 800), () {
            if (mounted) Navigator.pop(context); // ✅ يطلع بس لو النجاح
          });
        }
      },
      child: Directionality(
        textDirection: LocaleHelper.getTextDirection(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              widget.surgeryToEdit != null
                  ? LocaleHelper.tr('edit_surgery')
                  : LocaleHelper.tr('add_surgery'),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(resp.w(16)),
            child: Column(
              children: [
                _buildInput(
                  LocaleHelper.tr('patient_id'),
                  _patientIdCtrl,
                  keyboardType: TextInputType.number,
                ),
                _buildInput(
                    LocaleHelper.tr('surgery_type'), _surgeryTypeCtrl),
                _buildInput(LocaleHelper.tr('notes'), _notesCtrl,
                    maxLines: 3),
                _buildDatePicker(),
                SizedBox(height: resp.h(16)),
                SizedBox(
                  width: double.infinity,
                  height: resp.h(52),
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: resp.h(14),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(resp.w(14)),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white)
                        : Text(
                            LocaleHelper.tr('addSurgeryButton'),
                            style: TextStyle(fontSize: resp.sp(16)),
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
}

