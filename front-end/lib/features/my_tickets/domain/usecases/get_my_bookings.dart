import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/booking.dart';
import '../repositories/my_ticket_repository.dart';

class GetMyBookingsUseCase extends UseCase<List<Booking>, UseCaseNoParams> {
  final MyTicketsRepository repository;

  GetMyBookingsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<Booking>>> call({
    required UseCaseNoParams params,
  }) async {
    return await repository.getMyBookings();
  }
}
