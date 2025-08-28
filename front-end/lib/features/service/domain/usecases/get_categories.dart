import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/service_category.dart';
import '../repositories/service_repository.dart';

class GetCategoriesUseCase
    extends UseCase<List<ServiceCategory>, UseCaseNoParams> {
  final ServiceRepository repository;

  GetCategoriesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ServiceCategory>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getCategories();
  }
}
