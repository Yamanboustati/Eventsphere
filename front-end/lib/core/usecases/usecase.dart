import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failures.dart';

abstract class UseCase<Type, Params> extends Equatable {
  Future<Either<Failure, Type>> call({required Params params});
  @override
  List<Object?> get props => [Params];
}

class UseCaseNoParams extends Equatable {
  @override
  List<Object?> get props => [];
}

abstract class UseCaseNoFuture<Type, Params> extends Equatable {
  Either<Failure, Type> call({required Params param});
  @override
  List<Object?> get props => [Params];
}

class UseCaseNoParamNoFuture extends Equatable {
  @override
  List<Object?> get props => [];
}
