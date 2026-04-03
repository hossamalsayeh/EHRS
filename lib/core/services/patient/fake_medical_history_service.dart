
class FakeMedicalHistoryService {
  static final Map<String, String> _chronicDiseases = {};
  static final Map<String, String> _allergies = {};

  static String getChronicDiseases(String patientId) =>
      _chronicDiseases[patientId] ?? "";

  static void setChronicDiseases(String patientId, String value) {
    _chronicDiseases[patientId] = value;
  }

  static String getAllergies(String patientId) =>
      _allergies[patientId] ?? "";

  static void setAllergies(String patientId, String value) {
    _allergies[patientId] = value;
  }
}





