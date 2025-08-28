import 'package:dartz/dartz.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../entities/wallet.dart';
import '../repositories/wallet_repositories.dart';

class GetWalletUsecase extends UseCase<Wallet, UseCaseNoParams> {
  final WalletRepository repository;

  GetWalletUsecase({required this.repository});

  @override
  Future<Either<Failure, Wallet>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getWallet();
  }
}
