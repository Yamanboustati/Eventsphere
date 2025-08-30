import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/my_event_repository.dart';

class CheckInUseCase extends UseCase<String, CheckInParams> {
  final MyEventRepository repository;

  CheckInUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({required CheckInParams params}) async {
    return await repository.checkIn(params);
  }
}

class CheckInParams extends Equatable {
  final String token;
  final int eventId;

  const CheckInParams({required this.token, required this.eventId});

  @override
  List<Object?> get props => [token, eventId];
}
