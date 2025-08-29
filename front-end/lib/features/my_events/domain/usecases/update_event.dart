import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/my_event_repository.dart';

class UpdateEventUseCase extends UseCase<String, UpdateEventParams> {
  final MyEventRepository repository;

  UpdateEventUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required UpdateEventParams params,
  }) async {
    return await repository.updateEvent(params);
  }
}

class UpdateEventParams extends Equatable {
  final String eventId;
  final String? title;
  final String? startDatetime;
  final String? endDatetime;
  final String? description;
  final String? bannerImage;
  final double? latitude;
  final double? longitude;

  const UpdateEventParams({
    required this.eventId,
    this.title,
    this.startDatetime,
    this.endDatetime,
    this.description,
    this.bannerImage,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
    eventId,
    title,
    startDatetime,
    endDatetime,
    description,
    bannerImage,
    latitude,
    longitude,
  ];
}
