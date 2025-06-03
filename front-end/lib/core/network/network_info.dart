import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

/// this class to test if there is an internet connection or not:
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

abstract class InternetChecker {
  Future<List<InternetAddress>> lookup(String host);
}

class InternetCheckerImpl implements InternetChecker {
  @override
  Future<List<InternetAddress>> lookup(String host) {
    return InternetAddress.lookup(host);
  }
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;
  final InternetChecker internetChecker;
  NetworkInfoImpl(this.connectivity, this.internetChecker);

  @override
  Future<bool> get isConnected async {
    final List<ConnectivityResult> connectivityResult =
        await connectivity.checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none) ||
        connectivityResult.isEmpty) {
      return false;
    }

    /// check actual internet access
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } catch (_) {
      return false;
    }
    return false;
  }
}
