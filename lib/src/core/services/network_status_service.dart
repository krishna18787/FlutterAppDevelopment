import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

enum NetworkStatus { online, offline }

final class NetworkStatusService {
  NetworkStatusService._();

  static final Connectivity _connectivity = Connectivity();

  static Future<NetworkStatus> currentStatus() async {
    final result = await _connectivity.checkConnectivity();
    return _map(result);
  }

  static Stream<NetworkStatus> watch() {
    return _connectivity.onConnectivityChanged.map(_map);
  }

  static NetworkStatus _map(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none) || results.isEmpty) {
      return NetworkStatus.offline;
    }

    return NetworkStatus.online;
  }
}
