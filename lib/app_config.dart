class AppConfig {
  static const appName = "Open Market hu ha...";
  static const appVersion = "0.0.1";
  static const apiBaseUrl = "http:/127.0.0.1:5000";
  static const apiLogin = "/login";

  static const Map<String, dynamic> values = {
    'features': {'enableLogin': true, 'enableChat': false},
    'theme': {'primaryColor': '#C00000', 'darkMode': true},
  };
}
