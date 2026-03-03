class FakeAdminsService {
  static final List<Map<String, dynamic>> _admins = [
    {
      "id": "ADMIN-1",
      "name": "Ali Hassan",
      "email": "admin1@ehr.com",
      "password": "admin123",
    },
    {
      "id": "ADMIN-2",
      "name": "Mona Samir",
      "email": "admin2@ehr.com",
      "password": "admin456",
    },
  ];

  static Map<String, dynamic>? getAdminById(String id) {
    try {
      return _admins.firstWhere((a) => a["id"] == id);
    } catch (e) {
      return null;
    }
  }

  static List<Map<String, dynamic>> getAllAdmins() {
    return _admins;
  }

  static Map<String, dynamic> getFirstAdmin() {
    return _admins.first;
  }

  static void updateAdmin(String id, Map<String, dynamic> newData) {
    final index = _admins.indexWhere((a) => a["id"] == id);
    if (index != -1) {
      _admins[index] = {..._admins[index], ...newData};
    }
  }

  static void addAdmin(Map<String, dynamic> admin) {
    _admins.add(admin);
  }
}
