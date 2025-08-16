import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event.dart';
import '../repositories/my_event_repository.dart';

class GetMyEventsUseCase extends UseCase<List<Event>, UseCaseNoParams> {
  final MyEventRepository repository;

  GetMyEventsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Event>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getMyEvents();
  }
}
