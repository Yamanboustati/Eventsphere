import 'package:equatable/equatable.dart';

import '../../domain/entities/wallet.dart';

abstract class WalletState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletSuccess extends WalletState {
  final Wallet wallet;
  WalletSuccess({required this.wallet});
  @override
  List<Object?> get props => [wallet];
}

class WalletError extends WalletState {
  final String message;
  WalletError({required this.message});
  @override
  List<Object?> get props => [message];
}
