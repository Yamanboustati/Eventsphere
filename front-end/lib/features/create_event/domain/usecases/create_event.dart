import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class CreateEventUseCase extends UseCase<String, CreateEventParams> {
  final CreateEventRepository repository;

  CreateEventUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required CreateEventParams params,
  }) async {
    return await repository.createEvent(params);
  }
}

class CreateEventParams extends Equatable {
  final int categoryId;
  final String type;
  final String title;
  final String startDatetime;
  final String endDatetime;
  final String? description;
  final double? latitude;
  final double? longitude;
  final String? bannerImage;

  const CreateEventParams({
    required this.categoryId,
    required this.type,
    required this.title,
    required this.startDatetime,
    required this.endDatetime,
    this.description,
    this.latitude,
    this.longitude,
    this.bannerImage,
  });

  @override
  List<Object?> get props => [
    categoryId,
    type,
    title,
    startDatetime,
    endDatetime,
    description,
    latitude,
    longitude,
    bannerImage,
  ];
}
