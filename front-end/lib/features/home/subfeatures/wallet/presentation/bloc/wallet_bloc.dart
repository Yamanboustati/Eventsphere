import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_wallet.dart';
import '../../domain/usecases/convert_points.dart';
import 'wallet_event.dart';
import 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final GetWalletUsecase getWalletUsecase;
  final ConvertPointsUseCase convertPointsUseCase;

  WalletBloc({
    required this.getWalletUsecase,
    required this.convertPointsUseCase,
  }) : super(WalletInitial()) {
    on<GetWallet>(_getWallet);
    on<ConvertPoints>(_convertPoints);
  }

  Future<void> _getWallet(GetWallet event, Emitter<WalletState> emit) async {
    emit(WalletLoading());
    final result = await getWalletUsecase(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(WalletError(message: _mapFailureToMessage(failure))),
      (wallet) => emit(WalletSuccess(wallet: wallet)),
    );
  }

  Future<void> _convertPoints(
    ConvertPoints event,
    Emitter<WalletState> emit,
  ) async {
    emit(WalletLoading());
    final result = await convertPointsUseCase(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(WalletError(message: _mapFailureToMessage(failure))),
      (wallet) => emit(WalletSuccess(wallet: wallet)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    return failure is ServerFailure ? 'Server Error' : 'Unexpected Error';
  }
}
