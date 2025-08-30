import 'package:dartz/dartz.dart';

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../auth/data/datasources/auth_local_data_source.dart';
import '../../domain/entities/wallet.dart';
import '../../domain/repositories/wallet_repositories.dart';
import '../datasources/wallet_remote_data_source.dart';

class WalletRepositoriesImpl extends WalletRepository {
  final AuthLocalDataSource localDataSource;
  final WalletRemoteDataSource remoteDataSource;

  WalletRepositoriesImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Wallet>> getWallet() async {
    try {
      final token = await localDataSource.getToken();
      final remoteWallet = await remoteDataSource.showWallet(token!);
      return Right(remoteWallet);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Wallet>> convertPoints() async {
    try {
      final token = await localDataSource.getToken();
      final remoteWallet = await remoteDataSource.convertPoints(token!);
      return Right(remoteWallet);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}
