
class AppLookupTables {

  // REASONS FOR VISIT
  static const Map<String, Map<String, String>> reasons = {
    "follow_up": {
      "en": "Follow-up",
      "ar": "متابعة",
    },
    "routine_checkup": {
      "en": "Routine Check-up",
      "ar": "فحص دوري",
    },
    "consultation": {
      "en": "Consultation",
      "ar": "استشارة",
    },
    "lab_results_review": {
      "en": "Lab Results Review",
      "ar": "مراجعة نتائج التحاليل",
    },
  };

  // SPECIALTIES
  static const Map<String, Map<String, String>> specialties = {
    "general_practitioner_gp": {
      "en": "General Practitioner (GP)",
      "ar": "طبيب عام (GP)",
    },
    "pediatrics_specialist": {
      "en": "Pediatrics Specialist",
      "ar": "أخصائي طب الأطفال",
    },
    "pediatric_surgery_specialist": {
      "en": "Pediatric Surgery Specialist",
      "ar": "أخصائي جراحة الأطفال",
    },
    "general_surgery_specialist": {
      "en": "General Surgery Specialist",
      "ar": "أخصائي الجراحة العامة",
    },
    "obstetrics_gynecology_specialist": {
      "en": "Obstetrics and Gynecology Specialist",
      "ar": "أخصائي نساء وتوليد",
    },
    "cardiology_specialist": {
      "en": "Cardiology Specialist",
      "ar": "أخصائي قلب",
    },
    "neurology_specialist": {
      "en": "Neurology Specialist",
      "ar": "أخصائي أعصاب",
    },
    "vascular_specialist": {
      "en": "Vascular Specialist",
      "ar": "أخصائي الأوعية الدموية",
    },
    "chest_specialist_pulmonology": {
      "en": "Chest Specialist (Pulmonology)",
      "ar": "أخصائي صدر (جهاز تنفسي)",
    },
    "orthopedic_specialist": {
      "en": "Orthopedic Specialist",
      "ar": "أخصائي عظام",
    },
    "dermatology_specialist": {
      "en": "Dermatology Specialist",
      "ar": "أخصائي جلدية",
    },
    "internal_medicine_specialist": {
      "en": "Internal Medicine Specialist",
      "ar": "أخصائي الباطنة",
    },
    "dentist": {
      "en": "Dentist",
      "ar": "طبيب أسنان",
    },
    "ent_specialist": {
      "en": "ENT Specialist",
      "ar": "أخصائي أنف وأذن وحنجرة",
    },
    "urology_specialist": {
      "en": "Urology Specialist",
      "ar": "أخصائي مسالك بولية",
    },
    "ophthalmology_specialist": {
      "en": "Ophthalmology Specialist",
      "ar": "أخصائي عيون",
    },
    "rheumatology_specialist": {
      "en": "Rheumatology Specialist",
      "ar": "أخصائي الروماتيزم",
    },
  };

  // AREAS
  static const Map<String, Map<String, String>> areas = {
    "cairo": {
      "en": "Cairo",
      "ar": "القاهرة",
    },
    "giza": {
      "en": "Giza",
      "ar": "الجيزة",
    },
    "alexandria": {
      "en": "Alexandria",
      "ar": "الإسكندرية",
    },
    "aswan": {
      "en": "Aswan",
      "ar": "أسوان",
    },
    "asyut": {
      "en": "Asyut",
      "ar": "أسيوط",
    },
    "beheira": {
      "en": "Beheira",
      "ar": "البحيرة",
    },
    "beni_suef": {
      "en": "Beni Suef",
      "ar": "بني سويف",
    },
    "dakahlia": {
      "en": "Dakahlia",
      "ar": "الدقهلية",
    },
    "damietta": {
      "en": "Damietta",
      "ar": "دمياط",
    },
    "faiyum": {
      "en": "Faiyum",
      "ar": "الفيوم",
    },
    "sharqia": {
      "en": "Sharqia",
      "ar": "الشرقية",
    },
    "gharbia": {
      "en": "Gharbia",
      "ar": "الغربية",
    },
    "ismailia": {
      "en": "Ismailia",
      "ar": "الإسماعيلية",
    },
    "kafr_el_sheikh": {
      "en": "Kafr El Sheikh",
      "ar": "كفر الشيخ",
    },
    "luxor": {
      "en": "Luxor",
      "ar": "الأقصر",
    },
    "matruh": {
      "en": "Matruh",
      "ar": "مطروح",
    },
    "minya": {
      "en": "Minya",
      "ar": "المنيا",
    },
    "monufia": {
      "en": "Monufia",
      "ar": "المنوفية",
    },
    "new_valley": {
      "en": "New Valley",
      "ar": "الوادي الجديد",
    },
    "north_sinai": {
      "en": "North Sinai",
      "ar": "شمال سيناء",
    },
    "port_said": {
      "en": "Port Said",
      "ar": "بورسعيد",
    },
    "qalyubia": {
      "en": "Qalyubia",
      "ar": "القليوبية",
    },
    "qena": {
      "en": "Qena",
      "ar": "قنا",
    },
    "red_sea": {
      "en": "Red Sea",
      "ar": "البحر الأحمر",
    },
    "sohag": {
      "en": "Sohag",
      "ar": "سوهاج",
    },
    "south_sinai": {
      "en": "South Sinai",
      "ar": "جنوب سيناء",
    },
    "suez": {
      "en": "Suez",
      "ar": "السويس",
    },
  };

  static const List<String> chronicDiseases = [

  "Diabetes - السكري",
  "Hypertension - ارتفاع ضغط الدم",
  "Heart Disease - أمراض القلب",
  "Coronary Artery Disease - مرض الشرايين التاجية",
  "Heart Failure - فشل القلب",
  "Asthma - الربو",
  "Chronic Obstructive Pulmonary Disease - الانسداد الرئوي المزمن",
  "Chronic Kidney Disease - أمراض الكلى المزمنة",
  "Chronic Liver Disease - أمراض الكبد المزمنة",
  "Liver Cirrhosis - تليف الكبد",
  "Epilepsy - الصرع",
  "Thyroid Disorder - اضطرابات الغدة الدرقية",
  "Hyperthyroidism - فرط نشاط الغدة الدرقية",
  "Hypothyroidism - قصور الغدة الدرقية",
  "Hyperlipidemia - ارتفاع الكوليسترول",
  "Rheumatoid Arthritis - التهاب المفاصل الروماتويدي",
  "Osteoporosis - هشاشة العظام",
  "Depression - الاكتئاب",
  "Anxiety Disorder - اضطراب القلق",
  "Cancer - السرطان",
  "Systemic Lupus Erythematosus - الذئبة الحمراء",
  "Chronic Anemia - فقر الدم المزمن",
  "Parkinson's Disease - مرض باركنسون",
  "Alzheimer's Disease - مرض الزهايمر",
  "Other - أخرى",

];


static const List<String> allergies = [

  "Penicillin Allergy - حساسية البنسلين",
  "Antibiotics Allergy - حساسية المضادات الحيوية",
  "Aspirin Allergy - حساسية الأسبرين",
  "Ibuprofen Allergy - حساسية الإيبوبروفين",
  "Sulfa Drugs Allergy - حساسية أدوية السلفا",
  "Peanut Allergy - حساسية الفول السوداني",
  "Tree Nuts Allergy - حساسية المكسرات",
  "Milk Allergy - حساسية الحليب",
  "Egg Allergy - حساسية البيض",
  "Fish Allergy - حساسية السمك",
  "Shellfish Allergy - حساسية المحار",
  "Wheat Allergy - حساسية القمح",
  "Soy Allergy - حساسية الصويا",
  "Dust Allergy - حساسية الغبار",
  "Pollen Allergy - حساسية حبوب اللقاح",
  "Pet Dander Allergy - حساسية وبر الحيوانات",
  "Mold Allergy - حساسية العفن",
  "Latex Allergy - حساسية اللاتكس",
  "Insect Sting Allergy - حساسية لسعات الحشرات",
  "Sun Allergy - حساسية الشمس",
  "Perfume Allergy - حساسية العطور",
  "Other - أخرى",

];












  // // CHRONIC DISEASES
  // static const Map<String, Map<String, String>> chronicDiseases = {
  //   "diabetes": {
  //     "en": "Diabetes",
  //     "ar": "السكري",
  //   },
  //   "hypertension": {
  //     "en": "Hypertension",
  //     "ar": "ارتفاع ضغط الدم",
  //   },
  //   "heart_disease": {
  //     "en": "Heart Disease",
  //     "ar": "أمراض القلب",
  //   },
  //   "coronary_artery_disease": {
  //     "en": "Coronary Artery Disease",
  //     "ar": "مرض الشرايين التاجية",
  //   },
  //   "heart_failure": {
  //     "en": "Heart Failure",
  //     "ar": "فشل القلب",
  //   },
  //   "asthma": {
  //     "en": "Asthma",
  //     "ar": "الربو",
  //   },
  //   "copd": {
  //     "en": "Chronic Obstructive Pulmonary Disease",
  //     "ar": "الانسداد الرئوي المزمن",
  //   },
  //   "chronic_kidney_disease": {
  //     "en": "Chronic Kidney Disease",
  //     "ar": "أمراض الكلى المزمنة",
  //   },
  //   "chronic_liver_disease": {
  //     "en": "Chronic Liver Disease",
  //     "ar": "أمراض الكبد المزمنة",
  //   },
  //   "liver_cirrhosis": {
  //     "en": "Liver Cirrhosis",
  //     "ar": "تليف الكبد",
  //   },
  //   "epilepsy": {
  //     "en": "Epilepsy",
  //     "ar": "الصرع",
  //   },
  //   "thyroid_disorder": {
  //     "en": "Thyroid Disorder",
  //     "ar": "اضطرابات الغدة الدرقية",
  //   },
  //   "hyperthyroidism": {
  //     "en": "Hyperthyroidism",
  //     "ar": "فرط نشاط الغدة الدرقية",
  //   },
  //   "hypothyroidism": {
  //     "en": "Hypothyroidism",
  //     "ar": "قصور الغدة الدرقية",
  //   },
  //   "hyperlipidemia": {
  //     "en": "Hyperlipidemia",
  //     "ar": "ارتفاع الكوليسترول",
  //   },
  //   "rheumatoid_arthritis": {
  //     "en": "Rheumatoid Arthritis",
  //     "ar": "التهاب المفاصل الروماتويدي",
  //   },
  //   "osteoporosis": {
  //     "en": "Osteoporosis",
  //     "ar": "هشاشة العظام",
  //   },
  //   "depression": {
  //     "en": "Depression",
  //     "ar": "الاكتئاب",
  //   },
  //   "anxiety_disorder": {
  //     "en": "Anxiety Disorder",
  //     "ar": "اضطراب القلق",
  //   },
  //   "cancer": {
  //     "en": "Cancer",
  //     "ar": "السرطان",
  //   },
  //   "lupus": {
  //     "en": "Systemic Lupus Erythematosus",
  //     "ar": "الذئبة الحمراء",
  //   },
  //   "chronic_anemia": {
  //     "en": "Chronic Anemia",
  //     "ar": "فقر الدم المزمن",
  //   },
  //   "parkinsons": {
  //     "en": "Parkinson's Disease",
  //     "ar": "مرض باركنسون",
  //   },
  //   "alzheimers": {
  //     "en": "Alzheimer's Disease",
  //     "ar": "مرض الزهايمر",
  //   },
  //   "other": {
  //     "en": "Other",
  //     "ar": "أخرى",
  //   },
  // };

  // // ALLERGIES
  // static const Map<String, Map<String, String>> allergies = {
  //   "penicillin": {
  //     "en": "Penicillin Allergy",
  //     "ar": "حساسية البنسلين",
  //   },
  //   "antibiotics": {
  //     "en": "Antibiotics Allergy",
  //     "ar": "حساسية المضادات الحيوية",
  //   },
  //   "aspirin": {
  //     "en": "Aspirin Allergy",
  //     "ar": "حساسية الأسبرين",
  //   },
  //   "ibuprofen": {
  //     "en": "Ibuprofen Allergy",
  //     "ar": "حساسية الإيبوبروفين",
  //   },
  //   "sulfa_drugs": {
  //     "en": "Sulfa Drugs Allergy",
  //     "ar": "حساسية أدوية السلفا",
  //   },
  //   "peanuts": {
  //     "en": "Peanut Allergy",
  //     "ar": "حساسية الفول السوداني",
  //   },
  //   "tree_nuts": {
  //     "en": "Tree Nuts Allergy",
  //     "ar": "حساسية المكسرات",
  //   },
  //   "milk": {
  //     "en": "Milk Allergy",
  //     "ar": "حساسية الحليب",
  //   },
  //   "eggs": {
  //     "en": "Egg Allergy",
  //     "ar": "حساسية البيض",
  //   },
  //   "fish": {
  //     "en": "Fish Allergy",
  //     "ar": "حساسية السمك",
  //   },
  //   "shellfish": {
  //     "en": "Shellfish Allergy",
  //     "ar": "حساسية المحار",
  //   },
  //   "wheat": {
  //     "en": "Wheat Allergy",
  //     "ar": "حساسية القمح",
  //   },
  //   "soy": {
  //     "en": "Soy Allergy",
  //     "ar": "حساسية الصويا",
  //   },
  //   "dust": {
  //     "en": "Dust Allergy",
  //     "ar": "حساسية الغبار",
  //   },
  //   "pollen": {
  //     "en": "Pollen Allergy",
  //     "ar": "حساسية حبوب اللقاح",
  //   },
  //   "pet_dander": {
  //     "en": "Pet Dander Allergy",
  //     "ar": "حساسية وبر الحيوانات",
  //   },
  //   "mold": {
  //     "en": "Mold Allergy",
  //     "ar": "حساسية العفن",
  //   },
  //   "latex": {
  //     "en": "Latex Allergy",
  //     "ar": "حساسية اللاتكس",
  //   },
  //   "insect_stings": {
  //     "en": "Insect Sting Allergy",
  //     "ar": "حساسية لسعات الحشرات",
  //   },
  //   "sun": {
  //     "en": "Sun Allergy",
  //     "ar": "حساسية الشمس",
  //   },
  //   "perfume": {
  //     "en": "Perfume Allergy",
  //     "ar": "حساسية العطور",
  //   },
  //   "other": {
  //     "en": "Other",
  //     "ar": "أخرى",
  //   },
  // };

}














// class AppLookupTables {
//   //  REASONS FOR VISIT
//   static const Map<String, Map<String, String>> reasons = {
//     "follow_up": {
//       "en": "Follow-up",
//       "ar": "متابعة"
//       },
//     "routine_checkup": {"en": "Routine Check-up", "ar": "فحص دوري"},
//     "consultation": {"en": "Consultation", "ar": "استشارة"},
//     "lab_results_review": {
//       "en": "Lab Results Review",
//       "ar": "مراجعة نتائج التحاليل",
//     },
//   };

//   //  SPECIALTIES
//   static const Map<String, Map<String, String>> specialties = {
//     "general_practitioner_gp": {
//       "en": "General Practitioner (GP)",
//       "ar": "طبيب عام (GP)",
//     },
//     "pediatrics_specialist": {
//       "en": "Pediatrics Specialist",
//       "ar": "أخصائي طب الأطفال",
//     },
//     "pediatric_surgery_specialist": {
//       "en": "Pediatric Surgery Specialist",
//       "ar": "أخصائي جراحة الأطفال",
//     },
//     "general_surgery_specialist": {
//       "en": "General Surgery Specialist",
//       "ar": "أخصائي الجراحة العامة",
//     },
//     "obstetrics_gynecology_specialist": {
//       "en": "Obstetrics and Gynecology Specialist",
//       "ar": "أخصائي نساء وتوليد",
//     },
//     "cardiology_specialist": {
//       "en": "Cardiology Specialist",
//       "ar": "أخصائي قلب",
//     },
//     "neurology_specialist": {
//       "en": "Neurology Specialist",
//       "ar": "أخصائي أعصاب",
//     },
//     "vascular_specialist": {
//       "en": "Vascular Specialist",
//       "ar": "أخصائي الأوعية الدموية",
//     },
//     "chest_specialist_pulmonology": {
//       "en": "Chest Specialist (Pulmonology)",
//       "ar": "أخصائي صدر (جهاز تنفسي)",
//     },
//     "orthopedic_specialist": {
//       "en": "Orthopedic Specialist",
//       "ar": "أخصائي عظام",
//     },
//     "dermatology_specialist": {
//       "en": "Dermatology Specialist",
//       "ar": "أخصائي جلدية",
//     },
//     "internal_medicine_specialist": {
//       "en": "Internal Medicine Specialist",
//       "ar": "أخصائي الباطنة",
//     },
//     "dentist": {"en": "Dentist", "ar": "طبيب أسنان"},
//     "ent_specialist": {"en": "ENT Specialist", "ar": "أخصائي أنف وأذن وحنجرة"},
//     "urology_specialist": {
//       "en": "Urology Specialist",
//       "ar": "أخصائي مسالك بولية",
//     },
//     "ophthalmology_specialist": {
//       "en": "Ophthalmology Specialist",
//       "ar": "أخصائي عيون",
//     },
//     "rheumatology_specialist": {
//       "en": "Rheumatology Specialist",
//       "ar": "أخصائي الروماتيزم",
//     },
//   };

//   // AREAS
//   static const Map<String, Map<String, String>> areas = {
//     "cairo": {"en": "Cairo", "ar": "القاهرة"},
//     "giza": {"en": "Giza", "ar": "الجيزة"},
//     "alexandria": {"en": "Alexandria", "ar": "الإسكندرية"},
//     "aswan": {"en": "Aswan", "ar": "أسوان"},
//     "asyut": {"en": "Asyut", "ar": "أسيوط"},
//     "beheira": {"en": "Beheira", "ar": "البحيرة"},
//     "beni_suef": {"en": "Beni Suef", "ar": "بني سويف"},
//     "dakahlia": {"en": "Dakahlia", "ar": "الدقهلية"},
//     "damietta": {"en": "Damietta", "ar": "دمياط"},
//     "faiyum": {"en": "Faiyum", "ar": "الفيوم"},
//     "sharqia": {"en": "Sharqia", "ar": "الشرقية"},
//     "gharbia": {"en": "Gharbia", "ar": "الغربية"},
//     "ismailia": {"en": "Ismailia", "ar": "الإسماعيلية"},
//     "kafr_el_sheikh": {"en": "Kafr El Sheikh", "ar": "كفر الشيخ"},
//     "luxor": {"en": "Luxor", "ar": "الأقصر"},
//     "matruh": {"en": "Matruh", "ar": "مطروح"},
//     "minya": {"en": "Minya", "ar": "المنيا"},
//     "monufia": {"en": "Monufia", "ar": "المنوفية"},
//     "new_valley": {"en": "New Valley", "ar": "الوادي الجديد"},
//     "north_sinai": {"en": "North Sinai", "ar": "شمال سيناء"},
//     "port_said": {"en": "Port Said", "ar": "بورسعيد"},
//     "qalyubia": {"en": "Qalyubia", "ar": "القليوبية"},
//     "qena": {"en": "Qena", "ar": "قنا"},
//     "red_sea": {"en": "Red Sea", "ar": "البحر الأحمر"},
//     "sohag": {"en": "Sohag", "ar": "سوهاج"},
//     "south_sinai": {"en": "South Sinai", "ar": "جنوب سيناء"},
//     "suez": {"en": "Suez", "ar": "السويس"},
//   };

//   //chronicDiseases
//   static const Map<String, Map<String, String>> chronicDiseases = {
//     "diabetes": {"en": "Diabetes", "ar": "السكري"},
//     "hypertension": {"en": "Hypertension", "ar": "ارتفاع ضغط الدم"},
//     "heart_disease": {"en": "Heart Disease", "ar": "أمراض القلب"},
//     "coronary_artery_disease": {
//       "en": "Coronary Artery Disease",
//       "ar": "مرض الشرايين التاجية",
//     },
//     "heart_failure": {"en": "Heart Failure", "ar": "فشل القلب"},
//     "asthma": {"en": "Asthma", "ar": "الربو"},
//     "copd": {
//       "en": "Chronic Obstructive Pulmonary Disease",
//       "ar": "الانسداد الرئوي المزمن",
//     },
//     "chronic_kidney_disease": {
//       "en": "Chronic Kidney Disease",
//       "ar": "أمراض الكلى المزمنة",
//     },
//     "chronic_liver_disease": {
//       "en": "Chronic Liver Disease",
//       "ar": "أمراض الكبد المزمنة",
//     },
//     "liver_cirrhosis": {"en": "Liver Cirrhosis", "ar": "تليف الكبد"},
//     "epilepsy": {"en": "Epilepsy", "ar": "الصرع"},
//     "thyroid_disorder": {
//       "en": "Thyroid Disorder",
//       "ar": "اضطرابات الغدة الدرقية",
//     },
//     "hyperthyroidism": {
//       "en": "Hyperthyroidism",
//       "ar": "فرط نشاط الغدة الدرقية",
//     },
//     "hypothyroidism": {"en": "Hypothyroidism", "ar": "قصور الغدة الدرقية"},
//     "hyperlipidemia": {"en": "Hyperlipidemia", "ar": "ارتفاع الكوليسترول"},
//     "rheumatoid_arthritis": {
//       "en": "Rheumatoid Arthritis",
//       "ar": "التهاب المفاصل الروماتويدي",
//     },
//     "osteoporosis": {"en": "Osteoporosis", "ar": "هشاشة العظام"},
//     "depression": {"en": "Depression", "ar": "الاكتئاب"},
//     "anxiety_disorder": {"en": "Anxiety Disorder", "ar": "اضطراب القلق"},
//     "cancer": {"en": "Cancer", "ar": "السرطان"},
//     "lupus": {"en": "Systemic Lupus Erythematosus", "ar": "الذئبة الحمراء"},
//     "chronic_anemia": {"en": "Chronic Anemia", "ar": "فقر الدم المزمن"},
//     "parkinsons": {"en": "Parkinson's Disease", "ar": "مرض باركنسون"},
//     "alzheimers": {"en": "Alzheimer's Disease", "ar": "مرض الزهايمر"},
//     "other": {"en": "Other", "ar": "أخرى"},
//   };
//   //allergies
//   static const Map<String, Map<String, String>> allergies = {
//     "penicillin": {"en": "Penicillin Allergy", "ar": "حساسية البنسلين"},
//     "antibiotics": {
//       "en": "Antibiotics Allergy",
//       "ar": "حساسية المضادات الحيوية",
//     },
//     "aspirin": {"en": "Aspirin Allergy", "ar": "حساسية الأسبرين"},
//     "ibuprofen": {"en": "Ibuprofen Allergy", "ar": "حساسية الإيبوبروفين"},
//     "sulfa_drugs": {"en": "Sulfa Drugs Allergy", "ar": "حساسية أدوية السلفا"},
//     "peanuts": {"en": "Peanut Allergy", "ar": "حساسية الفول السوداني"},
//     "tree_nuts": {"en": "Tree Nuts Allergy", "ar": "حساسية المكسرات"},
//     "milk": {"en": "Milk Allergy", "ar": "حساسية الحليب"},
//     "eggs": {"en": "Egg Allergy", "ar": "حساسية البيض"},
//     "fish": {"en": "Fish Allergy", "ar": "حساسية السمك"},
//     "shellfish": {"en": "Shellfish Allergy", "ar": "حساسية المحار"},
//     "wheat": {"en": "Wheat Allergy", "ar": "حساسية القمح"},
//     "soy": {"en": "Soy Allergy", "ar": "حساسية الصويا"},
//     "dust": {"en": "Dust Allergy", "ar": "حساسية الغبار"},
//     "pollen": {"en": "Pollen Allergy", "ar": "حساسية حبوب اللقاح"},
//     "pet_dander": {"en": "Pet Dander Allergy", "ar": "حساسية وبر الحيوانات"},
//     "mold": {"en": "Mold Allergy", "ar": "حساسية العفن"},
//     "latex": {"en": "Latex Allergy", "ar": "حساسية اللاتكس"},
//     "insect_stings": {
//       "en": "Insect Sting Allergy",
//       "ar": "حساسية لسعات الحشرات",
//     },
//     "sun": {"en": "Sun Allergy", "ar": "حساسية الشمس"},
//     "perfume": {"en": "Perfume Allergy", "ar": "حساسية العطور"},
//     "other": {"en": "Other", "ar": "أخرى"},
//   };
// }
