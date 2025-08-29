class AppConfig {
  // for emulator
  //static String baseUrl = 'http://10.0.2.2:8000';
  // for real device - use your computer's IP address
  static String baseUrl =
      'http://127.0.0.1:8000'; // Change this to your computer's IP

  // Alternative: Use your computer's actual IP address
  // You can find it by running 'ipconfig' on Windows or 'ifconfig' on Mac/Linux
  // Look for IPv4 Address in your WiFi or Ethernet adapter

  static void setBaseUrl(String url) {
    baseUrl = url;
  }
}
