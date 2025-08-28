import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../home/domain/entities/event_category.dart';
import '../repositories/create_event_repository.dart';

class GetEventCategoriesUseCase
    extends UseCase<List<EventCategory>, UseCaseNoParams> {
  final CreateEventRepository repository;

  GetEventCategoriesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<EventCategory>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getEventCategories();
  }
}
