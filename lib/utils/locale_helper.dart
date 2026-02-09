import 'package:flutter/material.dart';

class LocaleHelper {
  // ================== اللغة الحالية ==================
  // الافتراضي إنجليزي
  static String _currentLanguage = 'en';

  static ValueNotifier<String> languageNotifier =
      ValueNotifier(_currentLanguage);

  // ================== تغيير اللغة ==================
  static void changeLanguage(String lang) {
    if (lang == 'ar' || lang == 'en') {
      _currentLanguage = lang;
      languageNotifier.value = _currentLanguage;
    }
  }

  static void toggleLanguage() {
    _currentLanguage = _currentLanguage == 'ar' ? 'en' : 'ar';
    languageNotifier.value = _currentLanguage;
  }

  // ================== Locale ==================
  static Locale get currentLocale => Locale(_currentLanguage);

  static String get currentLanguage => _currentLanguage;

  // ================== RTL ==================
  static bool isRTL() => _currentLanguage == 'ar';

  static TextDirection getTextDirection() {
    return isRTL() ? TextDirection.rtl : TextDirection.ltr;
  }

  static TextAlign getTextAlign() {
    return isRTL() ? TextAlign.right : TextAlign.left;
  }

  static Alignment getTextAlignment() {
    return isRTL() ? Alignment.centerRight : Alignment.centerLeft;
  }

  // ================== الترجمات ==================
  static Map<String, Map<String, String>> translations = {
    'ar': {
      // ============= الصفحة الرئيسية =============
      'chooseLanguage': 'أختر اللغة',
      'appTitle': 'نظام السجلات الصحية الإلكترونية',
      'electronicHealthRecords': 'نظام السجلات الصحية الالكترونية',
      'digitalHealthcare': 'الرعاية الصحية الرقمية في متناول يدك',
      'chooseUserType': 'اختر نوع المستخدم للمتابعة',
      'systemAdmin': 'مسؤول النظام',
      'admin': 'مسؤول النظام',
      'doctor': 'طبيب',
      'patient': 'مريض',
      'adminDescription':
          'إعدادات النظام.  ادارة المستخدمين. \nتقارير التشغيل.',
      'patientDescription': 'الوصول للسجل.  نتائج الفحوصات . \nادارة المواعيد.',
      'doctorDescription': 'سجل المرضى.  جداول المواعيد. \nوصفات طبية.',

      // ============= تسجيل الدخول =============
      'login': 'تسجيل الدخول',
      'logout': 'تسجيل الخروج',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة السر',
      'rememberMe': 'تذكرني',
      'forgotPassword': 'هل نسيت كلمة السر؟',
      'createNewAccount': 'إنشاء حساب جديد',
      'fillAllFields': 'من فضلك املأ كل البيانات',
      'loginError': 'بيانات الدخول غير صحيحة',
      'loginSuccess': 'تم تسجيل الدخول بنجاح',

      // ============= التسجيل =============
      'register': 'إنشاء حساب',
      'name': 'الاسم',
      'confirmPassword': 'تأكيد كلمة السر',
      'nationalId': 'الرقم القومي',
      'doctorId': 'رقم عضوية الدكتور',
      'adminCode': 'رقم قيد مسؤول النظام',
      'submit': 'إرسال',
      'createAccount': 'إنشاء الحساب',
      'completeAllFields': 'اكمل كل الحقول',
      'passwordMismatch': 'كلمة السر غير متطابقة',
      'adminCodeInvalid': 'رقم القيد غير مسجل',
      'doctorIdInvalid': 'كود الطبيب غير مسجل',
      'nationalIdInvalid': 'الرقم القومي غير مسجل',
      'accountCreated': 'تم إنشاء الحساب بنجاح',
      'doctorAccountCreated': 'تم إنشاء حساب الطبيب بنجاح',
      'patientAccountCreated': 'تم إنشاء حساب المريض بنجاح',

      // ============= نسيان كلمة السر =============
      'send': 'إرسال',
      'verify': 'تحقق',
      'verifyCode': 'أدخل كود التحقق',
      'reset': 'تغيير',
      'resetPassword': 'تغيير كلمة السر',
      'changePassword': 'تغيير كلمة السر',
      'enterEmail': 'من فضلك أدخل البريد الإلكتروني',
      'enterCode': 'من فضلك أدخل كود التحقق',
      'completeFields': 'من فضلك أكمل كل الحقول',
      'invalidCode': 'كود التحقق غير صحيح',
      'codeSent': 'تم إرسال كود التحقق',
      'passwordChanged': 'تم تغيير كلمة السر',

      // ============= عناوين الصفحات =============
      'loginAdminTitle': 'تسجيل دخول مسؤول النظام',
      'loginDoctorTitle': 'تسجيل دخول الطبيب',
      'loginPatientTitle': 'تسجيل دخول المريض',
      'registerAdminTitle': 'إنشاء حساب مسؤول نظام',
      'registerDoctorTitle': 'إنشاء حساب طبيب',
      'registerPatientTitle': 'إنشاء حساب مريض',
      'forgotPasswordTitle': 'نسيت كلمة السر؟',
      'verifyCodeTitle': 'أدخل كود التحقق',
      'resetPasswordTitle': 'تغيير كلمة السر',

      // ============= رسائل عامة =============
      'success': 'نجاح',
      'error': 'خطأ',
      'warning': 'تحذير',
      'loading': 'جاري التحميل...',
      'tryAgain': 'حاول مرة أخرى',
      'cancel': 'إلغاء',
      'save': 'حفظ',
      'delete': 'حذف',
      'edit': 'تعديل',
      'search': 'بحث',
      'back': 'رجوع',
      'next': 'التالي',
      'done': 'تم',

      // ============= صفحات المريض =============
      'dashboard': 'الرئيسية ',
      'personal_information': 'المعلومات الشخصية',
      'medical_history': 'التاريخ الطبي',
      'welcome': 'مرحباً',
      'vital_signs': 'العلامات الحيوية',
      'temperature': 'درجة الحرارة',
      'heart_rate': 'معدل ضربات القلب',
      'blood_pressure': 'ضغط الدم',
      'oxygen_saturation': 'تشبع الأكسجين',
      'weight_measurements': 'الوزن والقياسات',
      'weight': 'الوزن',
      'height': 'الطول',
      'bmi': 'مؤشر كتلة الجسم',
      'add_new_vital': 'إضافة علامة حيوية جديدة',
      'upcoming_appointment': 'الموعد القادم',
      'recent_visits': 'الزيارات الأخيرة',
      'date': 'التاريخ',
      'diagnosis': 'التشخيص',
      'notes': 'ملاحظات',
      'patient_id': 'رقم المريض',
      'full_name': 'الاسم الكامل',
      'gender': 'الجنس',
      'date_of_birth': 'تاريخ الميلاد',
      'age': 'العمر',
      'address': 'العنوان',
      'phone': 'الهاتف',
      'emergency_contact': 'جهة الاتصال للطوارئ',
      'relationship': 'العلاقة',
      'medical_summary': 'ملخص طبي',
      'chronic_diseases': 'الأمراض المزمنة',
      'surgeries': 'العمليات الجراحية',
      'allergies': 'الحساسية',
      'medications': 'الأدوية',
      'lab_results': 'نتائج المختبر',
      'drug_name': 'اسم الدواء',
      'dosage': 'الجرعة',
      'frequency': 'التكرار',
      'start_end_date': 'تاريخ البدء/الانتهاء',
      'status': 'الحالة',
      'test': 'الفحص',
      'result': 'النتيجة',
      'unit': 'الوحدة',
      'normal_range': 'المعدل الطبيعي',
      'active': 'نشط',
      'completed': 'مكتمل',
      'normal': 'طبيعي',
      'abnormal': 'غير طبيعي',
      'scan_type': 'نوع الفحص',
      'findings': 'النتائج',
      'detailed_report': 'التقرير التفصيلي',
      'radiologist': 'أخصائي الأشعة',
      'download_pdf': 'تحميل PDF',
      'search_images': 'ابحث في الصور أو التقارير...',
      'find_tools': 'ابحث عن أدوات',
      'ask_ai': 'اسأل الذكاء الاصطناعي',
      'share': 'مشاركة',
      'download': 'تحميل',
      // ===== Profile =====
      'profile': 'الملف الشخصي',
      'editProfile': 'تعديل الملف الشخصي',
      'fullName': 'الاسم كاملًا',
      'dateOfBirth': 'تاريخ الميلاد',
      // ===== Profile =====
      'edit_profile': 'تعديل الملف الشخصي',
      'personal_info': 'البيانات الشخصية',
      'save_changes': 'حفظ التعديلات',
      'medical': 'الخدمات الطبية',
      'more': 'المزيد',
      'male': 'ذكر',
      'female': 'أنثى',
      'imaging_radiology': 'الأشعة والتصوير',
      'view_report': 'عرض التقرير',
      'close': 'إغلاق',
      'chest_xray': 'أشعة على الصدر',
      'abdominal_ct': 'أشعة مقطعية على البطن',
      'normal_report': 'النتيجة طبيعية ولا توجد ملاحظات.',
      'ct_report': 'الفحص سليم ولا توجد كتل.',
      // ============= Radiology =============
      'radiology': 'الأشعة',
      'radiologyReport': 'تقرير الأشعة',
      'viewReport': 'عرض التقرير',
      'reportDetails': 'تفاصيل التقرير',
      'scanName': 'اسم الأشعة',
      'scanDate': 'تاريخ الأشعة',
      'noReport': 'لا يوجد تقرير متاح',
      'downloadImage': 'تحميل الصورة',
      'viewImage': 'عرض الصورة',
      "appointments": "المواعيد",
      "book_appointment": "حجز موعد",
      "select_doctor": "اختيار الطبيب",
      "select_date": "اختيار التاريخ",
      "select_time": "اختيار الوقت",
      "confirm_booking": "تأكيد الحجز",

      "no_appointments": "لا يوجد مواعيد حالياً",

      "time": "الوقت",
      "search_doctor": "ابحث عن طبيب",
      "booking_hint": "اختر بيانات الحجز المناسبة لك",
      "booking_subtitle": "اختر الطبيب والتاريخ والوقت لإتمام الحجز",
      "medicalRecords": "السجلات الطبية",
      "medicalRecordsDesc": "كل التقارير والزيارات",
      "radiologyDesc": "الأشعات والتقارير",
      "prescriptionsDesc": "الأدوية الموصوفة",
      "medicalRecord": "التقرير الطبي",
      "patientInfo": "بيانات المريض",
      "prescription": "الروشتة",
      "viewRadiology": "عرض الأشعة",
      "medicalHistory": "السجل المرضي",
      "imagingRadiology": "الأشعة",
      "prescriptions": "الروشتات الطبية",
      "report": "التقرير",
      "radiologyImages": "عرض الأشعة",
      "prescriptionImages": "عرض الروشتة",
      "add_chronic_disease": "إضافة مرض مزمن",
      "enter_disease": "اكتب اسم المرض",
      "add_allergy": "إضافة حساسية",
      "enter_allergy": "اكتب نوع الحساسية",
      "add": "إضافة",
      "surgery_history": "العمليات الجراحية",
      "add_surgery": "إضافة عملية",
      "surgery_name": "اسم العملية",
  "ssn": "الرقم القومي",
  "blood_type": "فصيلة الدم",
  "height_cm": "الطول (سم)",
  "weight_kg": "الوزن (كجم)",
  "select_area": "اختر المحافظة",
  "select_specialty": "اختر التخصص",
  "reason_for_visit": "سبب الزيارة",
  "follow_up": "متابعة",
  "routine_checkup": "فحص دوري",
  "consultation": "استشارة",
  "lab_results_review": "مراجعة نتائج التحاليل",
  "waiting": "قيد الانتظار",
   "cairo": "القاهرة",
  "giza": "الجيزة",
  "alexandria": "الإسكندرية",
  "dakahlia": "الدقهلية",
  "sharqia": "الشرقية",
  "gharbia": "الغربية",
  "menoufia": "المنوفية",
  "beheira": "البحيرة",
  "kafr_el_sheikh": "كفر الشيخ",
  "damietta": "دمياط",
  "port_said": "بورسعيد",
  "ismailia": "الإسماعيلية",
  "suez": "السويس",
  "fayoum": "الفيوم",
  "beni_suef": "بني سويف",
  "minya": "المنيا",
  "assiut": "أسيوط",
  "sohag": "سوهاج",
  "qena": "قنا",
  "luxor": "الأقصر",
  "aswan": "أسوان",
  "red_sea": "البحر الأحمر",
  "new_valley": "الوادي الجديد",
  "matrouh": "مطروح",
  "north_sinai": "شمال سيناء",
  "south_sinai": "جنوب سيناء",
   "booking": "الحجز",
  "book_new_appointment": "حجز موعد جديد",
 

  "search_area": "ابحث عن المحافظة",
  "search_specialty": "ابحث عن التخصص",


  "today": "اليوم",
  "cardiology": "أمراض القلب",
  "dermatology": "الجلدية",
  "neurology": "المخ والأعصاب",
  "orthopedic": "العظام",
  "pediatrics": "الأطفال",
  "ent": "أنف وأذن وحنجرة",
  "dentistry": "الأسنان",
  "psychiatry": "الطب النفسي",
  "no_upcoming_appointments": "لا توجد مواعيد قادمة",
  "view_all_appointments": "عرض كل المواعيد",
  "edit_chronic_diseases":"تعديل الأمراض المزمنة",
   "edit_allergies":"تعديل الحساسية",
   "edit_surgeries":"تعديل العمليات الجراحية",


  "doctorDashboard": "الرئيسية",
  "doctorAppointments": "الحجوزات",
  "doctorPatients": "المرضى",
  "doctorMore": "المزيد",
   "medical_license": "الرخصة الطبية",
  "specialty": "التخصص",
  "affiliatedhospital": "المستشفى التابع له",
  "area": "المنطقة",
  "about": "عن الطبيب",
  "medical_records": "السجلات الطبية"

    },
   'en': {
//       // ============= Home Page =============
      'chooseLanguage': 'Choose Language',
      'appTitle': 'Electronic Health Records System',
      'electronicHealthRecords': 'Electronic Health Records System',
      'digitalHealthcare': 'Digital healthcare at your fingertips',
      'chooseUserType': 'Choose User Type to continue',
      'systemAdmin': 'Administrator',
      'admin': 'Administrator',
      'doctor': 'Doctor',
      'patient': 'Patient',
      'adminDescription':
          'User Management. System Settings\nOperational Reports ',
      'patientDescription':
          'Access to Records. Test Results.\nAppointment Management',
      'doctorDescription':
          'Patient Records. Medical Prescriptions.\nAppointment Schedules.',

      // ============= Login =============
      'login': 'Login',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'rememberMe': 'Remember Me',
      'forgotPassword': 'Forgot Password?',
      'createNewAccount': 'Create New Account',
      'fillAllFields': 'Please fill all fields',
      'loginError': 'Invalid login credentials',
      'loginSuccess': 'Login successful',

      // ============= Register =============
      'register': 'Register',
      'name': 'Name',
      'confirmPassword': 'Confirm Password',
      'nationalId': 'National ID',
      'doctorId': 'Doctor ID',
      'adminCode': 'Admin Code',
      'submit': 'Submit',
      'createAccount': 'Create Account',
      'completeAllFields': 'Please complete all fields',
      'passwordMismatch': 'Passwords do not match',
      'adminCodeInvalid': 'Admin code not registered',
      'doctorIdInvalid': 'Doctor ID not registered',
      'nationalIdInvalid': 'National ID not registered',
      'accountCreated': 'Account created successfully',
      'doctorAccountCreated': 'Doctor account created successfully',
      'patientAccountCreated': 'Patient account created successfully',

      // ============= Forgot Password =============
      'send': 'Send',
      'verify': 'Verify',
      'verifyCode': 'Enter verification code',
      'reset': 'Reset',
      'resetPassword': 'Reset Password',
      'changePassword': 'Change Password',
      'enterEmail': 'Please enter email address',
      'enterCode': 'Please enter verification code',
      'completeFields': 'Please complete all fields',
      'invalidCode': 'Invalid verification code',
      'codeSent': 'Verification code sent',
      'passwordChanged': 'Password changed successfully',

      // ============= Page Titles =============
      'loginAdminTitle': 'System Admin Login',
      'loginDoctorTitle': 'Doctor Login',
      'loginPatientTitle': 'Patient Login',
      'registerAdminTitle': 'Create Admin Account',
      'registerDoctorTitle': 'Create Doctor Account',
      'registerPatientTitle': 'Create Patient Account',
      'forgotPasswordTitle': 'Forgot Password?',
      'verifyCodeTitle': 'Enter Verification Code',
      'resetPasswordTitle': 'Reset Password',

      // ============= General Messages =============
      'success': 'Success',
      'error': 'Error',
      'warning': 'Warning',
      'loading': 'Loading...',
      'tryAgain': 'Try Again',
      'cancel': 'Cancel',
      'save': 'Save',
      'delete': 'Delete',
      'edit': 'Edit',
      'search': 'Search',
      'back': 'Back',
      'next': 'Next',
      'done': 'Done',

      // ============= Patient Pages =============
      'dashboard': 'Home',
      'personal_information': 'Personal Information',
      'medical_history': 'Medical History',
      'welcome': 'Welcome',
      'vital_signs': 'Vital Signs',
      'temperature': 'Temperature',
      'heart_rate': 'Heart Rate',
      'blood_pressure': 'Blood Pressure',
      'oxygen_saturation': 'Oxygen Saturation',
      'weight_measurements': 'Weight & Measurements',
      'weight': 'Weight',
      'height': 'Height',
      'bmi': 'BMI',
      'add_new_vital': 'Add New Vital',
      'upcoming_appointment': 'Upcoming Appointment',
      'recent_visits': 'Recent Visits',
      'date': 'Date',
      'diagnosis': 'Diagnosis',
      'notes': 'Notes',
      'patient_id': 'Patient ID',
      'full_name': 'Full Name',
      'gender': 'Gender',
      'date_of_birth': 'Date of Birth',
      'age': 'Age',
      'address': 'Address',
      'phone': 'Phone',
      'emergency_contact': 'Emergency Contact',
      'relationship': 'Relationship',
      'medical_summary': 'Medical Summary',
      'chronic_diseases': 'Chronic Diseases',
      'surgeries': 'Surgeries',
      'allergies': 'Allergies',
      'medications': 'Medications',
      'lab_results': 'Lab Results',
      'drug_name': 'Drug Name',
      'dosage': 'Dosage',
      'frequency': 'Frequency',
      'start_end_date': 'Start/End Date',
      'status': 'Status',
      'test': 'Test',
      'result': 'Result',
      'unit': 'Unit',
      'normal_range': 'Normal Range',
      'active': 'Active',
      'completed': 'Completed',
      'normal': 'Normal',
      'abnormal': 'Abnormal',
      'scan_type': 'Scan Type',
      'findings': 'Findings',
      'detailed_report': 'Detailed Report',
      'radiologist': 'Radiologist',
      'download_pdf': 'Download PDF',
      'search_images': 'Search images or reports...',
      'find_tools': 'Find Tools',
      'ask_ai': 'Ask AI',
      'share': 'Share',
      'download': 'Download',
      // ===== Profile =====
      'profile': 'Profile',
      'editProfile': 'Edit Profile',
      'fullName': 'Full Name',
      'dateOfBirth': 'Date of Birth',
      // ===== Profile =====
      'edit_profile': 'Edit Profile',
      'personal_info': 'Personal Information',
      'save_changes': 'Save Changes',
      'medical': 'Medical',
      'more': 'More',
      'male': 'Male',
      'female': 'Female',
      'imaging_radiology': 'Imaging & Radiology',
      'view_report': 'View Report',
      'close': 'Close',
      'chest_xray': 'Chest X-ray',
      'abdominal_ct': 'Abdominal CT Scan',
      'normal_report': 'Normal, no abnormalities detected.',
      'ct_report': 'Scan is normal, no masses detected.',
      // ============= Radiology =============
      'radiology': 'Radiology',
      'radiologyReport': 'Radiology Report',
      'viewReport': 'View Report',
      'reportDetails': 'Report Details',
      'scanName': 'Scan Name',
      'scanDate': 'Scan Date',
      'noReport': 'No report available',
      'downloadImage': 'Download Image',
      'viewImage': 'View Image',
      "appointments": "Appointments",

      "book_appointment": "Book Appointment",
      "select_doctor": "Select Doctor",
      "select_date": "Select Date",
      "select_time": "Select Time",
      "confirm_booking": " Book Appointment",

      "no_appointments": "No appointments yet",

      "time": "Time",
      "search_doctor": "Search doctor",
      "booking_hint": "Select the appointment details that suit you",

      "booking_subtitle":
          "Choose doctor, date and time to book your appointment",
      "medicalRecords": "Medical Records",
      "medicalRecordsDesc": "All visits and reports",
      "radiologyDesc": "Radiology and imaging",
      "prescriptionsDesc": "Prescribed medications",
      "medicalRecord": "Medical Record",
      "patientInfo": "Patient Information",
      "prescription": "Prescription",
      "viewRadiology": "Radiology Image",
      "medicalHistory": "Medical History",
      "imagingRadiology": "Radiology",
      "prescriptions": "Prescriptions",
      "report": "Report",
      "radiologyImages": "Radiology Images",
      "prescriptionImages": "Prescription Images",
      "add_chronic_disease": "Add Chronic Disease",
      "enter_disease": "Enter disease name",
      "add_allergy": "Add Allergy",
      "enter_allergy": "Enter allergy",
      "add": "Add",
      "surgery_history": "Surgical History",
      "add_surgery": "Add Surgery",
      "surgery_name": "Surgery name",
  "ssn": "SSN",
  "blood_type": "Blood Type",
  "height_cm": "Height (cm)",
  "weight_kg": "Weight (kg)",
  "select_area": "Select Area",
  "select_specialty": "Select Specialty",
  "reason_for_visit": "Reason for Visit",
  "follow_up": "Follow-up",
  "routine_checkup": "Routine Check-up",
  "consultation": "Consultation",
  "lab_results_review": "Lab Results Review",
  "waiting": "Waiting",
  "cairo": "Cairo",
  "giza": "Giza",
  "alexandria": "Alexandria",
  "dakahlia": "Dakahlia",
  "sharqia": "Sharqia",
  "gharbia": "Gharbia",
  "menoufia": "Menoufia",
  "beheira": "Beheira",
  "kafr_el_sheikh": "Kafr El Sheikh",
  "damietta": "Damietta",
  "port_said": "Port Said",
  "ismailia": "Ismailia",
  "suez": "Suez",
  "fayoum": "Fayoum",
  "beni_suef": "Beni Suef",
  "minya": "Minya",
  "assiut": "Assiut",
  "sohag": "Sohag",
  "qena": "Qena",
  "luxor": "Luxor",
  "aswan": "Aswan",
  "red_sea": "Red Sea",
  "new_valley": "New Valley",
  "matrouh": "Matrouh",
  "north_sinai": "North Sinai",
  "south_sinai": "South Sinai",
  "booking": "Booking",
  "book_new_appointment": "Book a New Appointment",
  "search_area": "Search area",
  "search_specialty": "Search specialty",
  "today": "Today",
   "cardiology": "Cardiology",
  "dermatology": "Dermatology",
  "neurology": "Neurology",
  "orthopedic": "Orthopedic",
  "pediatrics": "Pediatrics",
  "ent": "ENT",
  "dentistry": "Dentistry",
  "psychiatry": "Psychiatry",
  "no_upcoming_appointments": "No upcoming appointments",
  "view_all_appointments": "View All Appointments",
   "edit_chronic_diseases":"Edit Chronic Diseases",
   "edit_allergies":"Edit Allergies",
   "edit_surgeries":"Edit Surgeries",


  "doctorDashboard": "Dashboard",
  "doctorAppointments": "Appointments",
  "doctorPatients": "Patients",
  "doctorMore": "More",
  "medical_license": "Medical License",
  "specialty": "Specialty",
  "affiliatedhospital": "Affiliated Hospital",
  "area": "Area",
  "about": "About",
  "medical_records": "Medical Records"






    },
  };

  // ================== ترجمة ==================
  static String tr(String key) {
    return translations[_currentLanguage]?[key] ?? key;
  }
}

















// import 'package:flutter/material.dart';

// class LocaleHelper {
//   // اللغة الحالية
//   static String _currentLanguage = 'ar';

//   // ValueNotifier لتتبع تغييرات اللغة
//   static ValueNotifier<String> languageNotifier = ValueNotifier(
//     _currentLanguage,
//   );

//   // دالة تبديل اللغة
//   static void toggleLanguage() {
//     _currentLanguage = _currentLanguage == 'ar' ? 'en' : 'ar';
//     languageNotifier.value = _currentLanguage; // تحدث كل المستمعين
//   }

//   // دالة الحصول على اتجاه النص
//   static TextDirection getTextDirection() {
//     return _currentLanguage == 'ar' ? TextDirection.rtl : TextDirection.ltr;
//   }

//   // دالة الحصول على محاذاة النص
//   static TextAlign getTextAlign() {
//     return _currentLanguage == 'ar' ? TextAlign.right : TextAlign.left;
//   }

//   // دالة الحصول على محاذاة العناصر
//   static Alignment getTextAlignment() {
//     return _currentLanguage == 'ar'
//         ? Alignment.centerRight
//         : Alignment.centerLeft;
//   }

//   // التراجم
//   static Map<String, Map<String, String>> translations = {
//     'ar': {
//       // ============= الصفحة الرئيسية =============
//       'chooseLanguage': 'أختر اللغة',
//       'appTitle': 'نظام السجلات الصحية الإلكترونية',
//       'electronicHealthRecords': 'نظام السجلات الصحية الالكترونية',
//       'digitalHealthcare': 'الرعاية الصحية الرقمية في متناول يدك',
//       'chooseUserType': 'اختر نوع المستخدم للمتابعة',
//       'systemAdmin': 'مسؤول النظام',
//       'admin': 'مسؤول النظام',
//       'doctor': 'طبيب',
//       'patient': 'مريض',
//       'adminDescription':
//           'إعدادات النظام.  ادارة المستخدمين. \nتقارير التشغيل.',
//       'patientDescription': 'الوصول للسجل.  نتائج الفحوصات . \nادارة المواعيد.',
//       'doctorDescription': 'سجل المرضى.  جداول المواعيد. \nوصفات طبية.',

//       // ============= تسجيل الدخول =============
//       'login': 'تسجيل الدخول',
//       'logout': 'تسجيل الخروج',
//       'email': 'البريد الإلكتروني',
//       'password': 'كلمة السر',
//       'rememberMe': 'تذكرني',
//       'forgotPassword': 'هل نسيت كلمة السر؟',
//       'createNewAccount': 'إنشاء حساب جديد',
//       'fillAllFields': 'من فضلك املأ كل البيانات',
//       'loginError': 'بيانات الدخول غير صحيحة',
//       'loginSuccess': 'تم تسجيل الدخول بنجاح',

//       // ============= التسجيل =============
//       'register': 'إنشاء حساب',
//       'name': 'الاسم',
//       'confirmPassword': 'تأكيد كلمة السر',
//       'nationalId': 'الرقم القومي',
//       'doctorId': 'رقم عضوية الدكتور',
//       'adminCode': 'رقم قيد مسؤول النظام',
//       'submit': 'إرسال',
//       'createAccount': 'إنشاء الحساب',
//       'completeAllFields': 'اكمل كل الحقول',
//       'passwordMismatch': 'كلمة السر غير متطابقة',
//       'adminCodeInvalid': 'رقم القيد غير مسجل',
//       'doctorIdInvalid': 'كود الطبيب غير مسجل',
//       'nationalIdInvalid': 'الرقم القومي غير مسجل',
//       'accountCreated': 'تم إنشاء الحساب بنجاح',
//       'doctorAccountCreated': 'تم إنشاء حساب الطبيب بنجاح',
//       'patientAccountCreated': 'تم إنشاء حساب المريض بنجاح',

//       // ============= نسيان كلمة السر =============
//       'send': 'إرسال',
//       'verify': 'تحقق',
//       'verifyCode': 'أدخل كود التحقق',
//       'reset': 'تغيير',
//       'resetPassword': 'تغيير كلمة السر',
//       'changePassword': 'تغيير كلمة السر',
//       'enterEmail': 'من فضلك أدخل البريد الإلكتروني',
//       'enterCode': 'من فضلك أدخل كود التحقق',
//       'completeFields': 'من فضلك أكمل كل الحقول',
//       'invalidCode': 'كود التحقق غير صحيح',
//       'codeSent': 'تم إرسال كود التحقق',
//       'passwordChanged': 'تم تغيير كلمة السر',

//       // ============= عناوين الصفحات =============
//       'loginAdminTitle': 'تسجيل دخول مسؤول النظام',
//       'loginDoctorTitle': 'تسجيل دخول الطبيب',
//       'loginPatientTitle': 'تسجيل دخول المريض',
//       'registerAdminTitle': 'إنشاء حساب مسؤول نظام',
//       'registerDoctorTitle': 'إنشاء حساب طبيب',
//       'registerPatientTitle': 'إنشاء حساب مريض',
//       'forgotPasswordTitle': 'نسيت كلمة السر؟',
//       'verifyCodeTitle': 'أدخل كود التحقق',
//       'resetPasswordTitle': 'تغيير كلمة السر',

//       // ============= رسائل عامة =============
//       'success': 'نجاح',
//       'error': 'خطأ',
//       'warning': 'تحذير',
//       'loading': 'جاري التحميل...',
//       'tryAgain': 'حاول مرة أخرى',
//       'cancel': 'إلغاء',
//       'save': 'حفظ',
//       'delete': 'حذف',
//       'edit': 'تعديل',
//       'search': 'بحث',
//       'back': 'رجوع',
//       'next': 'التالي',
//       'done': 'تم',

//       // ============= صفحات المريض =============
//       'dashboard': 'الرئيسية ',
//       'personal_information': 'المعلومات الشخصية',
//       'medical_history': 'التاريخ الطبي',
//       'welcome': 'مرحباً',
//       'vital_signs': 'العلامات الحيوية',
//       'temperature': 'درجة الحرارة',
//       'heart_rate': 'معدل ضربات القلب',
//       'blood_pressure': 'ضغط الدم',
//       'oxygen_saturation': 'تشبع الأكسجين',
//       'weight_measurements': 'الوزن والقياسات',
//       'weight': 'الوزن',
//       'height': 'الطول',
//       'bmi': 'مؤشر كتلة الجسم',
//       'add_new_vital': 'إضافة علامة حيوية جديدة',
//       'upcoming_appointment': 'الموعد القادم',
//       'recent_visits': 'الزيارات الأخيرة',
//       'date': 'التاريخ',
//       'diagnosis': 'التشخيص',
//       'notes': 'ملاحظات',
//       'patient_id': 'رقم المريض',
//       'full_name': 'الاسم الكامل',
//       'gender': 'الجنس',
//       'date_of_birth': 'تاريخ الميلاد',
//       'age': 'العمر',
//       'address': 'العنوان',
//       'phone': 'الهاتف',
//       'emergency_contact': 'جهة الاتصال للطوارئ',
//       'relationship': 'العلاقة',
//       'medical_summary': 'ملخص طبي',
//       'chronic_diseases': 'الأمراض المزمنة',
//       'surgeries': 'العمليات الجراحية',
//       'allergies': 'الحساسية',
//       'medications': 'الأدوية',
//       'lab_results': 'نتائج المختبر',
//       'drug_name': 'اسم الدواء',
//       'dosage': 'الجرعة',
//       'frequency': 'التكرار',
//       'start_end_date': 'تاريخ البدء/الانتهاء',
//       'status': 'الحالة',
//       'test': 'الفحص',
//       'result': 'النتيجة',
//       'unit': 'الوحدة',
//       'normal_range': 'المعدل الطبيعي',
//       'active': 'نشط',
//       'completed': 'مكتمل',
//       'normal': 'طبيعي',
//       'abnormal': 'غير طبيعي',
//       'scan_type': 'نوع الفحص',
//       'findings': 'النتائج',
//       'detailed_report': 'التقرير التفصيلي',
//       'radiologist': 'أخصائي الأشعة',
//       'download_pdf': 'تحميل PDF',
//       'search_images': 'ابحث في الصور أو التقارير...',
//       'find_tools': 'ابحث عن أدوات',
//       'ask_ai': 'اسأل الذكاء الاصطناعي',
//       'share': 'مشاركة',
//       'download': 'تحميل',
//       // ===== Profile =====
//       'profile': 'الملف الشخصي',
//       'editProfile': 'تعديل الملف الشخصي',
//       'fullName': 'الاسم كاملًا',
//       'dateOfBirth': 'تاريخ الميلاد',
//       // ===== Profile =====
//       'edit_profile': 'تعديل الملف الشخصي',
//       'personal_info': 'البيانات الشخصية',
//       'save_changes': 'حفظ التعديلات',
//       'medical': 'الخدمات الطبية',
//       'more': 'المزيد',
//       'male': 'ذكر',
//       'female': 'أنثى',
//       'imaging_radiology': 'الأشعة والتصوير',
//       'view_report': 'عرض التقرير',
//       'close': 'إغلاق',
//       'chest_xray': 'أشعة على الصدر',
//       'abdominal_ct': 'أشعة مقطعية على البطن',
//       'normal_report': 'النتيجة طبيعية ولا توجد ملاحظات.',
//       'ct_report': 'الفحص سليم ولا توجد كتل.',
//       // ============= Radiology =============
//       'radiology': 'الأشعة',
//       'radiologyReport': 'تقرير الأشعة',
//       'viewReport': 'عرض التقرير',
//       'reportDetails': 'تفاصيل التقرير',
//       'scanName': 'اسم الأشعة',
//       'scanDate': 'تاريخ الأشعة',
//       'noReport': 'لا يوجد تقرير متاح',
//       'downloadImage': 'تحميل الصورة',
//       'viewImage': 'عرض الصورة',
//       "appointments": "المواعيد",
//       "book_appointment": "حجز موعد",
//       "select_doctor": "اختيار الطبيب",
//       "select_date": "اختيار التاريخ",
//       "select_time": "اختيار الوقت",
//       "confirm_booking": "تأكيد الحجز",

//       "no_appointments": "لا يوجد مواعيد حالياً",

//       "time": "الوقت",
//       "search_doctor": "ابحث عن طبيب",
//       "booking_hint": "اختر بيانات الحجز المناسبة لك",
//       "booking_subtitle": "اختر الطبيب والتاريخ والوقت لإتمام الحجز",
//       "medicalRecords": "السجلات الطبية",
//       "medicalRecordsDesc": "كل التقارير والزيارات",
//       "radiologyDesc": "الأشعات والتقارير",
//       "prescriptionsDesc": "الأدوية الموصوفة",
//       "medicalRecord": "التقرير الطبي",
//       "patientInfo": "بيانات المريض",
//       "prescription": "الروشتة",
//       "viewRadiology": "عرض الأشعة",
//       "medicalHistory": "السجل المرضي",
//       "imagingRadiology": "الأشعة",
//       "prescriptions": "الروشتات الطبية",
//       "report": "التقرير",
//       "radiologyImages": "عرض الأشعة",
//       "prescriptionImages": "عرض الروشتة",
//       "add_chronic_disease": "إضافة مرض مزمن",
//       "enter_disease": "اكتب اسم المرض",
//       "add_allergy": "إضافة حساسية",
//       "enter_allergy": "اكتب نوع الحساسية",
//       "add": "إضافة",
//       "surgery_history": "العمليات الجراحية",
//       "add_surgery": "إضافة عملية",
//       "surgery_name": "اسم العملية",
//   "ssn": "الرقم القومي",
//   "blood_type": "فصيلة الدم",
//   "height_cm": "الطول (سم)",
//   "weight_kg": "الوزن (كجم)",
//   "select_area": "اختر المحافظة",
//   "select_specialty": "اختر التخصص",
//   "reason_for_visit": "سبب الزيارة",
//   "follow_up": "متابعة",
//   "routine_checkup": "فحص دوري",
//   "consultation": "استشارة",
//   "lab_results_review": "مراجعة نتائج التحاليل",
//   "waiting": "قيد الانتظار",
//    "cairo": "القاهرة",
//   "giza": "الجيزة",
//   "alexandria": "الإسكندرية",
//   "dakahlia": "الدقهلية",
//   "sharqia": "الشرقية",
//   "gharbia": "الغربية",
//   "menoufia": "المنوفية",
//   "beheira": "البحيرة",
//   "kafr_el_sheikh": "كفر الشيخ",
//   "damietta": "دمياط",
//   "port_said": "بورسعيد",
//   "ismailia": "الإسماعيلية",
//   "suez": "السويس",
//   "fayoum": "الفيوم",
//   "beni_suef": "بني سويف",
//   "minya": "المنيا",
//   "assiut": "أسيوط",
//   "sohag": "سوهاج",
//   "qena": "قنا",
//   "luxor": "الأقصر",
//   "aswan": "أسوان",
//   "red_sea": "البحر الأحمر",
//   "new_valley": "الوادي الجديد",
//   "matrouh": "مطروح",
//   "north_sinai": "شمال سيناء",
//   "south_sinai": "جنوب سيناء",
//    "booking": "الحجز",
//   "book_new_appointment": "حجز موعد جديد",
 

//   "search_area": "ابحث عن المحافظة",
//   "search_specialty": "ابحث عن التخصص",


//   "today": "اليوم",
//   "cardiology": "أمراض القلب",
//   "dermatology": "الجلدية",
//   "neurology": "المخ والأعصاب",
//   "orthopedic": "العظام",
//   "pediatrics": "الأطفال",
//   "ent": "أنف وأذن وحنجرة",
//   "dentistry": "الأسنان",
//   "psychiatry": "الطب النفسي",
//   "no_upcoming_appointments": "لا توجد مواعيد قادمة",
//   "view_all_appointments": "عرض كل المواعيد",
//   "edit_chronic_diseases":"تعديل الأمراض المزمنة",
//    "edit_allergies":"تعديل الحساسية",
//    "edit_surgeries":"تعديل العمليات الجراحية",

//     },
//     'en': {
//       // ============= Home Page =============
//       'chooseLanguage': 'Choose Language',
//       'appTitle': 'Electronic Health Records System',
//       'electronicHealthRecords': 'Electronic Health Records System',
//       'digitalHealthcare': 'Digital healthcare at your fingertips',
//       'chooseUserType': 'Choose User Type to continue',
//       'systemAdmin': 'Administrator',
//       'admin': 'Administrator',
//       'doctor': 'Doctor',
//       'patient': 'Patient',
//       'adminDescription':
//           'User Management. System Settings\nOperational Reports ',
//       'patientDescription':
//           'Access to Records. Test Results.\nAppointment Management',
//       'doctorDescription':
//           'Patient Records. Medical Prescriptions.\nAppointment Schedules.',

//       // ============= Login =============
//       'login': 'Login',
//       'logout': 'Logout',
//       'email': 'Email',
//       'password': 'Password',
//       'rememberMe': 'Remember Me',
//       'forgotPassword': 'Forgot Password?',
//       'createNewAccount': 'Create New Account',
//       'fillAllFields': 'Please fill all fields',
//       'loginError': 'Invalid login credentials',
//       'loginSuccess': 'Login successful',

//       // ============= Register =============
//       'register': 'Register',
//       'name': 'Name',
//       'confirmPassword': 'Confirm Password',
//       'nationalId': 'National ID',
//       'doctorId': 'Doctor ID',
//       'adminCode': 'Admin Code',
//       'submit': 'Submit',
//       'createAccount': 'Create Account',
//       'completeAllFields': 'Please complete all fields',
//       'passwordMismatch': 'Passwords do not match',
//       'adminCodeInvalid': 'Admin code not registered',
//       'doctorIdInvalid': 'Doctor ID not registered',
//       'nationalIdInvalid': 'National ID not registered',
//       'accountCreated': 'Account created successfully',
//       'doctorAccountCreated': 'Doctor account created successfully',
//       'patientAccountCreated': 'Patient account created successfully',

//       // ============= Forgot Password =============
//       'send': 'Send',
//       'verify': 'Verify',
//       'verifyCode': 'Enter verification code',
//       'reset': 'Reset',
//       'resetPassword': 'Reset Password',
//       'changePassword': 'Change Password',
//       'enterEmail': 'Please enter email address',
//       'enterCode': 'Please enter verification code',
//       'completeFields': 'Please complete all fields',
//       'invalidCode': 'Invalid verification code',
//       'codeSent': 'Verification code sent',
//       'passwordChanged': 'Password changed successfully',

//       // ============= Page Titles =============
//       'loginAdminTitle': 'System Admin Login',
//       'loginDoctorTitle': 'Doctor Login',
//       'loginPatientTitle': 'Patient Login',
//       'registerAdminTitle': 'Create Admin Account',
//       'registerDoctorTitle': 'Create Doctor Account',
//       'registerPatientTitle': 'Create Patient Account',
//       'forgotPasswordTitle': 'Forgot Password?',
//       'verifyCodeTitle': 'Enter Verification Code',
//       'resetPasswordTitle': 'Reset Password',

//       // ============= General Messages =============
//       'success': 'Success',
//       'error': 'Error',
//       'warning': 'Warning',
//       'loading': 'Loading...',
//       'tryAgain': 'Try Again',
//       'cancel': 'Cancel',
//       'save': 'Save',
//       'delete': 'Delete',
//       'edit': 'Edit',
//       'search': 'Search',
//       'back': 'Back',
//       'next': 'Next',
//       'done': 'Done',

//       // ============= Patient Pages =============
//       'dashboard': 'Home',
//       'personal_information': 'Personal Information',
//       'medical_history': 'Medical History',
//       'welcome': 'Welcome',
//       'vital_signs': 'Vital Signs',
//       'temperature': 'Temperature',
//       'heart_rate': 'Heart Rate',
//       'blood_pressure': 'Blood Pressure',
//       'oxygen_saturation': 'Oxygen Saturation',
//       'weight_measurements': 'Weight & Measurements',
//       'weight': 'Weight',
//       'height': 'Height',
//       'bmi': 'BMI',
//       'add_new_vital': 'Add New Vital',
//       'upcoming_appointment': 'Upcoming Appointment',
//       'recent_visits': 'Recent Visits',
//       'date': 'Date',
//       'diagnosis': 'Diagnosis',
//       'notes': 'Notes',
//       'patient_id': 'Patient ID',
//       'full_name': 'Full Name',
//       'gender': 'Gender',
//       'date_of_birth': 'Date of Birth',
//       'age': 'Age',
//       'address': 'Address',
//       'phone': 'Phone',
//       'emergency_contact': 'Emergency Contact',
//       'relationship': 'Relationship',
//       'medical_summary': 'Medical Summary',
//       'chronic_diseases': 'Chronic Diseases',
//       'surgeries': 'Surgeries',
//       'allergies': 'Allergies',
//       'medications': 'Medications',
//       'lab_results': 'Lab Results',
//       'drug_name': 'Drug Name',
//       'dosage': 'Dosage',
//       'frequency': 'Frequency',
//       'start_end_date': 'Start/End Date',
//       'status': 'Status',
//       'test': 'Test',
//       'result': 'Result',
//       'unit': 'Unit',
//       'normal_range': 'Normal Range',
//       'active': 'Active',
//       'completed': 'Completed',
//       'normal': 'Normal',
//       'abnormal': 'Abnormal',
//       'scan_type': 'Scan Type',
//       'findings': 'Findings',
//       'detailed_report': 'Detailed Report',
//       'radiologist': 'Radiologist',
//       'download_pdf': 'Download PDF',
//       'search_images': 'Search images or reports...',
//       'find_tools': 'Find Tools',
//       'ask_ai': 'Ask AI',
//       'share': 'Share',
//       'download': 'Download',
//       // ===== Profile =====
//       'profile': 'Profile',
//       'editProfile': 'Edit Profile',
//       'fullName': 'Full Name',
//       'dateOfBirth': 'Date of Birth',
//       // ===== Profile =====
//       'edit_profile': 'Edit Profile',
//       'personal_info': 'Personal Information',
//       'save_changes': 'Save Changes',
//       'medical': 'Medical',
//       'more': 'More',
//       'male': 'Male',
//       'female': 'Female',
//       'imaging_radiology': 'Imaging & Radiology',
//       'view_report': 'View Report',
//       'close': 'Close',
//       'chest_xray': 'Chest X-ray',
//       'abdominal_ct': 'Abdominal CT Scan',
//       'normal_report': 'Normal, no abnormalities detected.',
//       'ct_report': 'Scan is normal, no masses detected.',
//       // ============= Radiology =============
//       'radiology': 'Radiology',
//       'radiologyReport': 'Radiology Report',
//       'viewReport': 'View Report',
//       'reportDetails': 'Report Details',
//       'scanName': 'Scan Name',
//       'scanDate': 'Scan Date',
//       'noReport': 'No report available',
//       'downloadImage': 'Download Image',
//       'viewImage': 'View Image',
//       "appointments": "Appointments",

//       "book_appointment": "Book Appointment",
//       "select_doctor": "Select Doctor",
//       "select_date": "Select Date",
//       "select_time": "Select Time",
//       "confirm_booking": " Book Appointment",

//       "no_appointments": "No appointments yet",

//       "time": "Time",
//       "search_doctor": "Search doctor",
//       "booking_hint": "Select the appointment details that suit you",

//       "booking_subtitle":
//           "Choose doctor, date and time to book your appointment",
//       "medicalRecords": "Medical Records",
//       "medicalRecordsDesc": "All visits and reports",
//       "radiologyDesc": "Radiology and imaging",
//       "prescriptionsDesc": "Prescribed medications",
//       "medicalRecord": "Medical Record",
//       "patientInfo": "Patient Information",
//       "prescription": "Prescription",
//       "viewRadiology": "Radiology Image",
//       "medicalHistory": "Medical History",
//       "imagingRadiology": "Radiology",
//       "prescriptions": "Prescriptions",
//       "report": "Report",
//       "radiologyImages": "Radiology Images",
//       "prescriptionImages": "Prescription Images",
//       "add_chronic_disease": "Add Chronic Disease",
//       "enter_disease": "Enter disease name",
//       "add_allergy": "Add Allergy",
//       "enter_allergy": "Enter allergy",
//       "add": "Add",
//       "surgery_history": "Surgical History",
//       "add_surgery": "Add Surgery",
//       "surgery_name": "Surgery name",
//   "ssn": "SSN",
//   "blood_type": "Blood Type",
//   "height_cm": "Height (cm)",
//   "weight_kg": "Weight (kg)",
//   "select_area": "Select Area",
//   "select_specialty": "Select Specialty",
//   "reason_for_visit": "Reason for Visit",
//   "follow_up": "Follow-up",
//   "routine_checkup": "Routine Check-up",
//   "consultation": "Consultation",
//   "lab_results_review": "Lab Results Review",
//   "waiting": "Waiting",
//   "cairo": "Cairo",
//   "giza": "Giza",
//   "alexandria": "Alexandria",
//   "dakahlia": "Dakahlia",
//   "sharqia": "Sharqia",
//   "gharbia": "Gharbia",
//   "menoufia": "Menoufia",
//   "beheira": "Beheira",
//   "kafr_el_sheikh": "Kafr El Sheikh",
//   "damietta": "Damietta",
//   "port_said": "Port Said",
//   "ismailia": "Ismailia",
//   "suez": "Suez",
//   "fayoum": "Fayoum",
//   "beni_suef": "Beni Suef",
//   "minya": "Minya",
//   "assiut": "Assiut",
//   "sohag": "Sohag",
//   "qena": "Qena",
//   "luxor": "Luxor",
//   "aswan": "Aswan",
//   "red_sea": "Red Sea",
//   "new_valley": "New Valley",
//   "matrouh": "Matrouh",
//   "north_sinai": "North Sinai",
//   "south_sinai": "South Sinai",
//   "booking": "Booking",
//   "book_new_appointment": "Book a New Appointment",
//   "search_area": "Search area",
//   "search_specialty": "Search specialty",
//   "today": "Today",
//    "cardiology": "Cardiology",
//   "dermatology": "Dermatology",
//   "neurology": "Neurology",
//   "orthopedic": "Orthopedic",
//   "pediatrics": "Pediatrics",
//   "ent": "ENT",
//   "dentistry": "Dentistry",
//   "psychiatry": "Psychiatry",
//   "no_upcoming_appointments": "No upcoming appointments",
//   "view_all_appointments": "View All Appointments",
//    "edit_chronic_diseases":"Edit Chronic Diseases",
//    "edit_allergies":"Edit Allergies",
//    "edit_surgeries":"Edit Surgeries",






//     },
//   };

//   // ترجمة النصوص
//   static String tr(String key) {
//     return translations[_currentLanguage]![key] ?? key;
//   }

//   // تغيير اللغة
//   static void changeLanguage(String lang) {
//     if (['ar', 'en'].contains(lang)) {
//       _currentLanguage = lang;
//       languageNotifier.value = _currentLanguage; // تحدث كل الصفحات فورًا
//     }
//   }

//   // هل اللغة RTL؟
//   static bool isRTL() {
//     return _currentLanguage == 'ar';
//   }

//   // getter جديد لـ Locale
//   static Locale get currentLocale {
//     return Locale(_currentLanguage);
//   }

//   // getter للوصول للغة الحالية
//   static String get currentLanguage => _currentLanguage;
// }
