import 'dart:ui' as ui;
import 'package:dio/dio.dart';
import 'package:ehr_app/core/config/app_config.dart';
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/core/network/api_client.dart';
import 'package:ehr_app/home/patient/pages/appointments/pages/doctor_public_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/core/constants/app_lookup_tables.dart';
import 'package:ehr_app/cubits/appointments/appointments_cubit.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class PatientBookingPage extends StatefulWidget {
  final String patientId;
  const PatientBookingPage({super.key, required this.patientId});

  @override
  State<PatientBookingPage> createState() => _PatientBookingPageState();
}

class _PatientBookingPageState extends State<PatientBookingPage> {
  final Dio _dio = ApiClient.instance;

  List<String> _rawAreas = [];
  List<String> _rawSpecialties = [];
  List<Map<String, dynamic>> doctors = [];

  String? _selectedAreaKey;
  String? _selectedSpecialtyKey;
  Map<String, dynamic>? selectedDoctor;

  DateTime? selectedDate;
  String? selectedReasonKey;

  bool _isLoadingAreas = false;
  bool _isLoadingSpecialties = false;
  bool _isLoadingDoctors = false;
  bool _isSubmitting = false;

  OverlayEntry? _overlay;

  String? get _selectedAreaEn {
    if (_selectedAreaKey == null) return null;
    return AppLookupTables.areas[_selectedAreaKey]?['en'] ?? _selectedAreaKey;
  }

  String? get _selectedSpecialtyEn {
    if (_selectedSpecialtyKey == null) return null;
    return AppLookupTables.specialties[_selectedSpecialtyKey]?['en'] ??
        _selectedSpecialtyKey;
  }

  String? get _selectedAreaDisplay {
    if (_selectedAreaKey == null) return null;
    final entry = AppLookupTables.areas[_selectedAreaKey];
    if (entry == null) return _selectedAreaKey;
    return LocaleHelper.isRTL() ? entry['ar'] : entry['en'];
  }

  String? get _selectedSpecialtyDisplay {
    if (_selectedSpecialtyKey == null) return null;
    final entry = AppLookupTables.specialties[_selectedSpecialtyKey];
    if (entry == null) return _selectedSpecialtyKey;
    return LocaleHelper.isRTL() ? entry['ar'] : entry['en'];
  }

  String _areaEnToKey(String enValue) {
    final found = AppLookupTables.areas.entries.firstWhere(
      (e) => e.value['en']?.toLowerCase() == enValue.toLowerCase(),
      orElse: () => MapEntry(enValue, {'en': enValue, 'ar': enValue}),
    );
    return found.key;
  }

  String _specialtyEnToKey(String enValue) {
    final found = AppLookupTables.specialties.entries.firstWhere(
      (e) => e.value['en']?.toLowerCase() == enValue.toLowerCase(),
      orElse: () => MapEntry(enValue, {'en': enValue, 'ar': enValue}),
    );
    return found.key;
  }

  String _localizeAreaText(String enValue) {
    final found = AppLookupTables.areas.entries.firstWhere(
      (e) => e.value['en']?.toLowerCase() == enValue.toLowerCase(),
      orElse: () => MapEntry('', {'en': enValue, 'ar': enValue}),
    );
    return LocaleHelper.isRTL()
        ? (found.value['ar'] ?? enValue)
        : (found.value['en'] ?? enValue);
  }

  String? _buildPictureUrl(dynamic raw) {
    if (raw == null) return null;
    final str = raw.toString().trim();
    if (str.isEmpty) return null;
    if (str.startsWith('http://') || str.startsWith('https://')) return str;
    if (str.startsWith('/')) return '${AppConfig.serverUrl}$str';
    return null;
  }

  @override
  void initState() {
    super.initState();
    _loadAreas();
  }

  @override
  void dispose() {
    _overlay?.remove();
    _overlay = null;
    super.dispose();
  }

  void _showMessage(String text) {
    _overlay?.remove();

    _overlay = OverlayEntry(
      builder: (context) {
        final isArabic = LocaleHelper.currentLanguage == 'ar';
        final textDirection =
            isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr;

        return Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          left: 16,
          right: 16,
          child: Directionality(
            textDirection: textDirection,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4))
                  ],
                ),
                child: Row(
                  textDirection: textDirection,
                  children: [
                    const Icon(Icons.info_outline,
                        color: Color(0xffFF4D4F), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        textAlign: isArabic ? TextAlign.right : TextAlign.left,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 13),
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

    Overlay.of(context).insert(_overlay!);
    Future.delayed(const Duration(seconds: 3), () {
      _overlay?.remove();
      _overlay = null;
    });
  }

  Future<void> _loadAreas() async {
    setState(() => _isLoadingAreas = true);
    try {
      final response = await _dio.get('/PatientBooking/areas');
      final list = response.data as List;
      setState(() => _rawAreas = list.map((e) => e.toString()).toList());
    } catch (_) {
    } finally {
      setState(() => _isLoadingAreas = false);
    }
  }

  Future<void> _loadSpecialties(String areaEn) async {
    setState(() {
      _isLoadingSpecialties = true;
      _rawSpecialties = [];
      _selectedSpecialtyKey = null;
      doctors = [];
      selectedDoctor = null;
    });
    try {
      final response = await _dio.get('/PatientBooking/specialties',
          queryParameters: {'area': areaEn});
      final list = response.data as List;
      setState(() => _rawSpecialties = list.map((e) => e.toString()).toList());
    } catch (_) {
    } finally {
      setState(() => _isLoadingSpecialties = false);
    }
  }

  Future<void> _loadDoctors(String areaEn, String specialtyEn) async {
    setState(() {
      _isLoadingDoctors = true;
      doctors = [];
      selectedDoctor = null;
    });
    try {
      final response = await _dio.get('/PatientBooking/doctors',
          queryParameters: {'area': areaEn, 'specialty': specialtyEn});
      final list = response.data as List;
      setState(
          () => doctors = list.map((e) => e as Map<String, dynamic>).toList());
    } catch (_) {
    } finally {
      setState(() => _isLoadingDoctors = false);
    }
  }

  bool get _isValid =>
      _selectedAreaKey != null &&
      _selectedSpecialtyKey != null &&
      selectedDoctor != null &&
      selectedDate != null &&
      selectedReasonKey != null;

  String _formatDate(DateTime date) =>
      DateFormat.yMMMMd(LocaleHelper.currentLanguage).format(date);

  String _normalize(String input) {
    return input
        .replaceAll(RegExp(r'[إأآا]'), 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll('ء', '')
        .replaceAll('ـ', '')
        .toLowerCase();
  }

  void _showDoctorsSheet() {
    final r = Responsive(context);
    List<Map<String, dynamic>> filtered = List.from(doctors);
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: StatefulBuilder(
            builder: (ctx, setModal) {
              final bottomPadding = MediaQuery.of(ctx).viewInsets.bottom;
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
                              LocaleHelper.tr('select_doctor'),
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
                                  borderRadius: BorderRadius.circular(r.w(12)),
                                ),
                              ),
                              onChanged: (value) {
                                setModal(() {
                                  filtered = doctors.where((d) {
                                    final name = _normalize(
                                        d['fullName']?.toString() ?? '');
                                    return name.contains(_normalize(value));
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
                                            fontSize: r.sp(14)),
                                      ),
                                    )
                                  : ListView.separated(
                                      controller: controller,
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, __) =>
                                          Divider(color: Colors.grey.shade200),
                                      itemBuilder: (listCtx, index) {
                                        final d = filtered[index];
                                        final picUrl = _buildPictureUrl(
                                            d['profilePicture']);
                                        final name =
                                            d['fullName']?.toString() ?? '';
                                        final hospital = d['affiliatedHospital']
                                                ?.toString() ??
                                            '';

                                        return Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(r.w(12)),
                                            onTap: () {
                                              // Navigator.pop(context);
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      DoctorPublicProfilePage(
                                                          doctor: d),
                                                ),
                                              );
                                            },
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: r.h(8),
                                                  horizontal: r.w(4)),
                                              child: Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: r.sp(24),
                                                    backgroundColor: AppTheme
                                                        .primaryColor
                                                        .withOpacity(0.1),
                                                    backgroundImage: picUrl !=
                                                            null
                                                        ? NetworkImage(picUrl)
                                                            as ImageProvider
                                                        : const AssetImage(
                                                            'images/doctor_avatar.png'),
                                                  ),
                                                  SizedBox(width: r.w(12)),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          name,
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: r.sp(14),
                                                            color:
                                                                Colors.black87,
                                                          ),
                                                        ),
                                                        if (hospital
                                                            .isNotEmpty) ...[
                                                          SizedBox(
                                                              height: r.h(3)),
                                                          Row(
                                                            children: [
                                                              SizedBox(
                                                                  width:
                                                                      r.w(4)),
                                                              Expanded(
                                                                child: Text(
                                                                  hospital,
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          r.sp(
                                                                              12),
                                                                      color: Colors
                                                                          .grey
                                                                          .shade600),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                      setState(() =>
                                                          selectedDoctor = d);
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal:
                                                                  r.w(10),
                                                              vertical: r.h(6)),
                                                      decoration: BoxDecoration(
                                                        color: AppTheme
                                                            .primaryColor
                                                            .withOpacity(0.08),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    r.w(8)),
                                                        border: Border.all(
                                                          color: AppTheme
                                                              .primaryColor
                                                              .withOpacity(0.3),
                                                        ),
                                                      ),
                                                      child: Text(
                                                        LocaleHelper.tr(
                                                            'select'),
                                                        style: TextStyle(
                                                          fontSize: r.sp(11),
                                                          color: AppTheme
                                                              .primaryColor,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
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

  void _showSelectionSheet({
    required String title,
    required List<Map<String, String>> items,
    required Function(Map<String, String>) onSelect,
  }) {
    final r = Responsive(context);
    List<Map<String, String>> filtered = List.from(items);
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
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
                              LocaleHelper.tr(title),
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
                                  borderRadius: BorderRadius.circular(r.w(12)),
                                ),
                              ),
                              onChanged: (value) {
                                setModal(() {
                                  filtered = items.where((e) {
                                    final text = LocaleHelper.isRTL()
                                        ? (e['ar'] ?? e['en'] ?? '')
                                        : (e['en'] ?? e['ar'] ?? '');
                                    return _normalize(text)
                                        .contains(_normalize(value));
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
                                            fontSize: r.sp(14)),
                                      ),
                                    )
                                  : ListView.separated(
                                      controller: controller,
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, __) =>
                                          Divider(color: Colors.grey.shade300),
                                      itemBuilder: (_, index) {
                                        final s = filtered[index];
                                        final displayText = LocaleHelper.isRTL()
                                            ? (s['ar'] ?? s['en'] ?? '')
                                            : (s['en'] ?? s['ar'] ?? '');
                                        return ListTile(
                                          title: Text(displayText),
                                          onTap: () {
                                            Navigator.pop(context);
                                            onSelect(s);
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

  Widget _buildSelectionCard({
    required String title,
    required String? value,
    required VoidCallback? onTap,
    bool isLoading = false,
    String? leadingPicture,
  }) {
    final r = Responsive(context);
    return _PressableCard(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: r.h(10)),
        padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(14)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r.w(12)),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (leadingPicture != null && value != null) ...[
              CircleAvatar(
                radius: r.w(16),
                backgroundImage: NetworkImage(leadingPicture),
                onBackgroundImageError: (_, __) {},
                backgroundColor: Colors.grey.shade200,
              ),
              SizedBox(width: r.w(8)),
            ],
            isLoading
                ? SizedBox(
                    height: r.h(18),
                    width: r.w(18),
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : Expanded(
                    child: Text(
                      value ?? LocaleHelper.tr(title),
                      style: TextStyle(
                        color: value == null ? Colors.grey : Colors.black87,
                        fontSize: r.sp(14),
                      ),
                    ),
                  ),
            const Icon(Icons.arrow_drop_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return ValueListenableBuilder(
      valueListenable: LocaleHelper.languageNotifier,
      builder: (_, __, ___) {
        return Directionality(
          textDirection: LocaleHelper.isRTL()
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                LocaleHelper.tr('book_new_appointment'),
                style: TextStyle(fontSize: r.sp(20)),
              ),
            ),
            body: ListView(
              padding: EdgeInsets.all(r.w(16)),
              children: [
                _buildSelectionCard(
                  title: 'select_area',
                  value: _selectedAreaDisplay,
                  isLoading: _isLoadingAreas,
                  onTap: _rawAreas.isEmpty
                      ? null
                      : () {
                          final items = _rawAreas.map((enValue) {
                            final key = _areaEnToKey(enValue);
                            final entry = AppLookupTables.areas[key];
                            return <String, String>{
                              'key': key,
                              'en': entry?['en'] ?? enValue,
                              'ar': entry?['ar'] ?? enValue,
                            };
                          }).toList();
                          _showSelectionSheet(
                            title: 'select_area',
                            items: items,
                            onSelect: (v) {
                              setState(() => _selectedAreaKey = v['key']);
                              _loadSpecialties(v['en']!);
                            },
                          );
                        },
                ),
                _buildSelectionCard(
                  title: 'select_specialty',
                  value: _selectedSpecialtyDisplay,
                  isLoading: _isLoadingSpecialties,
                  onTap: _selectedAreaKey == null || _rawSpecialties.isEmpty
                      ? null
                      : () {
                          final items = _rawSpecialties.map((enValue) {
                            final key = _specialtyEnToKey(enValue);
                            final entry = AppLookupTables.specialties[key];
                            return <String, String>{
                              'key': key,
                              'en': entry?['en'] ?? enValue,
                              'ar': entry?['ar'] ?? enValue,
                            };
                          }).toList();
                          _showSelectionSheet(
                            title: 'select_specialty',
                            items: items,
                            onSelect: (v) {
                              setState(() => _selectedSpecialtyKey = v['key']);
                              _loadDoctors(_selectedAreaEn!, v['en']!);
                            },
                          );
                        },
                ),
                _buildSelectionCard(
                  title: 'select_doctor',
                  value: selectedDoctor?['fullName'],
                  leadingPicture:
                      _buildPictureUrl(selectedDoctor?['profilePicture']),
                  isLoading: _isLoadingDoctors,
                  onTap: _selectedSpecialtyKey == null || doctors.isEmpty
                      ? null
                      : _showDoctorsSheet,
                ),
                _buildSelectionCard(
                  title: 'select_date',
                  value:
                      selectedDate == null ? null : _formatDate(selectedDate!),
                  onTap: _pickDate,
                ),
                SizedBox(height: r.h(12)),
                Text(
                  LocaleHelper.tr('reason_for_visit'),
                  style: TextStyle(
                    fontSize: r.sp(16),
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: r.h(12)),
                ...AppLookupTables.reasons.entries.map((entry) {
                  final rKey = entry.key;
                  final selected = selectedReasonKey == rKey;
                  final label = LocaleHelper.isRTL()
                      ? entry.value['ar']!
                      : entry.value['en']!;

                  return _PressableCard(
                    onTap: () => setState(() => selectedReasonKey = rKey),
                    child: Container(
                      margin: EdgeInsets.only(bottom: r.h(6)),
                      padding: EdgeInsets.all(r.w(14)),
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(r.w(14)),
                        border: Border.all(color: AppTheme.primaryColor),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: selected ? Colors.white : Colors.grey,
                            size: r.sp(20),
                          ),
                          SizedBox(width: r.w(12)),
                          Expanded(
                            child: Text(
                              label,
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.blue,
                                fontWeight: FontWeight.w600,
                                fontSize: r.sp(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                SizedBox(height: r.h(24)),
                _PressableCard(
                  onTap: (_isValid && !_isSubmitting) ? _confirmBooking : null,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: r.h(14)),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: (_isValid && !_isSubmitting)
                          ? AppTheme.primaryColor
                          : Colors.grey[400],
                      borderRadius: BorderRadius.circular(r.w(14)),
                    ),
                    child: _isSubmitting
                        ? SizedBox(
                            height: r.h(20),
                            width: r.w(20),
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            LocaleHelper.tr('confirm_booking'),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: r.sp(14),
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      locale: LocaleHelper.currentLocale,
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _confirmBooking() async {
    if (!_isValid || _isSubmitting) return;
    setState(() => _isSubmitting = true);

    final reasonEn = AppLookupTables.reasons[selectedReasonKey!]?['en'] ??
        selectedReasonKey!;

    try {
      final data = {
        "doctorId": selectedDoctor!['doctorId'],
        "appointmentDate": selectedDate!.toIso8601String().split('T')[0],
        "reasonForVisit": reasonEn,
        "area": _selectedAreaEn,
        "specialty": _selectedSpecialtyEn,
      };

      await _dio.post('/PatientBooking', data: data);

      if (mounted) {
        context
            .read<AppointmentsCubit>()
            .loadPatientAppointments(widget.patientId);
        Navigator.pop(context);
      }
    } on DioException catch (e) {
      final msg = LocaleHelper.mapApiError(
        e.response?.data is Map<String, dynamic>
            ? e.response?.data as Map<String, dynamic>
            : null,
      );
      if (mounted) _showMessage(msg);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }
}

class _PressableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _PressableCard({required this.child, this.onTap});

  @override
  State<_PressableCard> createState() => _PressableCardState();
}

class _PressableCardState extends State<_PressableCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return GestureDetector(
      onTapDown: (_) {
        if (widget.onTap != null) setState(() => _pressed = true);
      },
      onTapUp: (_) async {
        if (widget.onTap != null) {
          await Future.delayed(const Duration(milliseconds: 40));
          if (mounted) setState(() => _pressed = false);
          widget.onTap!();
        }
      },
      onTapCancel: () {
        if (widget.onTap != null) setState(() => _pressed = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 40),
        transform:
            _pressed ? (Matrix4.identity()..scale(0.97)) : Matrix4.identity(),
        margin: EdgeInsets.only(bottom: r.h(8)),
        child: widget.child,
      ),
    );
  }
}
