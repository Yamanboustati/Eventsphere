import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class Wallet extends Equatable {
  double balance;
  int loyaltyPoints;

  Wallet({required this.balance, required this.loyaltyPoints});

  @override
  List<Object> get props => [balance, loyaltyPoints];

}
