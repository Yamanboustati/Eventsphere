import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event_category.dart';
import '../repositories/home_repository.dart';

class GetCategories extends UseCase<List<EventCategory>, UseCaseNoParams> {
  final HomeRepository repository;

  GetCategories({required this.repository});

  @override
  Future<Either<Failure, List<EventCategory>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getCategories();
  }
}
