import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../my_events/domain/entities/event.dart';
import '../repositories/home_repository.dart';

class GetAllEvents extends UseCase<List<Event>, GetAllEventsParams> {
  final HomeRepository repository;

  GetAllEvents({required this.repository});

  @override
  Future<Either<Failure, List<Event>>> call({
    required GetAllEventsParams params,
  }) async {
    return await repository.getAllEvents(params);
  }
}

class GetAllEventsParams extends Equatable {
  final int? categoryId;

  const GetAllEventsParams({required this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}
