class AppConfig {
  // for emulator
  static String baseUrl = 'http://10.242.253.197:8000';
  // for real device
  // static String baseUrl = 'http://127.0.0.1:8000';

  static void setBaseUrl(String url) {
    baseUrl = url;
  }
}
