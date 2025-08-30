import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../../../core/error/exceptions.dart';
import '../models/wallet_model.dart';

abstract class WalletRemoteDataSource {
  /// get the Wallet of the User using the provided [token] and returns a [WalletModel].
  ///
  /// Throws a [ServerException] on error.
  Future<WalletModel> showWallet(String token);

  /// Convert loyalty points to balance using the provided [token] and returns a [WalletModel].
  ///
  /// Throws a [ServerException] on error.
  Future<WalletModel> convertPoints(String token);
}

class WalletRemoteDataSourceImpl extends WalletRemoteDataSource {
  late http.Client client;
  final String baseUrl;
  WalletRemoteDataSourceImpl({required this.client, required this.baseUrl});

  @override
  Future<WalletModel> showWallet(String token) async {
    final response = await client.get(
      Uri.parse('$baseUrl/api/getwallet'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WalletModel.fromJson(data["wallet"]);
    } else {
      throw ServerException(
        message: jsonDecode(response.body)['message'] ?? 'Unknown server error',
      );
    }
  }

  @override
  Future<WalletModel> convertPoints(String token) async {
    final response = await client.post(
      Uri.parse('$baseUrl/api/pointsconvert'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WalletModel.fromJson(data["wallet"]);
    } else {
      throw ServerException(
        message:
            jsonDecode(response.body)['message'] ?? 'Failed to convert points',
      );
    }
  }
}
