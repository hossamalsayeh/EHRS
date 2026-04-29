class AppConfig {
  AppConfig._();

  static const String baseUrl = 'http://192.168.1.17:5175/api';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}