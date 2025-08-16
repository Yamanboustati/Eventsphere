import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/ad.dart';
import '../repositories/home_repository.dart';

class GetAds extends UseCase<List<Ad>, UseCaseNoParams> {
  final HomeRepository repository;

  GetAds({required this.repository});

  @override
  Future<Either<Failure, List<Ad>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getAds();
  }
}
