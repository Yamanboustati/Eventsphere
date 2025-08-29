import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/create_event_repository.dart';

class SendPermissionUseCase extends UseCase<String, SendPermissionParams> {
  final CreateEventRepository repository;

  SendPermissionUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call({
    required SendPermissionParams params,
  }) async {
    return await repository.sendPermission(params);
  }
}

class SendPermissionParams extends Equatable {
  final String permissionType;
  final String personalIdentityCard;

  const SendPermissionParams({
    required this.permissionType,
    required this.personalIdentityCard,
  });

  @override
  List<Object?> get props => [permissionType, personalIdentityCard];
}
