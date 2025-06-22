import '../../domain/entities/wallet.dart';

// ignore: must_be_immutable
class WalletModel extends Wallet {
  WalletModel({required super.balance, required super.loyaltyPoints});

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      balance: double.tryParse(json['balance'].toString()) ?? 0.0,
      loyaltyPoints: int.tryParse(json['loyalty_points'].toString()) ?? 0,
    );
  }
}
