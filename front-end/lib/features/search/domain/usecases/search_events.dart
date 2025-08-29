import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../my_events/domain/entities/event.dart';
import '../repositories/search_repository.dart';

class SearchEvents extends UseCase<List<Event>, SearchEventsParams> {
  final SearchRepository repository;
  SearchEvents({required this.repository});

  @override
  Future<Either<Failure, List<Event>>> call({
    required SearchEventsParams params,
  }) async {
    if (params.query.isEmpty) {
      return const Right([]);
    }
    return await repository.searchEvents(params);
  }
}

class SearchEventsParams extends Equatable {
  final String query;

  const SearchEventsParams({required this.query});

  @override
  List<Object?> get props => [query];
}
