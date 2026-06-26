class AppConfig {
  AppConfig._();

  static const String serverUrl = 'http://3.222.131.171';

  static const String baseUrl = '$serverUrl/api';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}

// class AppConfig {
//   AppConfig._();

//   static const String baseUrl = 'http://192.168.1.9:5175/api';

//   static const Duration connectTimeout = Duration(seconds: 15);
//   static const Duration receiveTimeout = Duration(seconds: 15);
// }
