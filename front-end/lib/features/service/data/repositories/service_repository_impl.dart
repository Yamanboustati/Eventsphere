import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/data/datasources/auth_local_data_source.dart';
import '../../domain/entities/orders.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/service.dart';
import '../../domain/entities/service_category.dart';
import '../../domain/repositories/service_repository.dart';
import '../../domain/usecases/accept_order.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/add_service.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/delete_service.dart';
import '../../domain/usecases/get_accepted_reservation.dart';
import '../../domain/usecases/get_one_product.dart';
import '../../domain/usecases/get_one_service.dart';
import '../../domain/usecases/get_pending_reservation.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_rejected_reservation.dart';
import '../../domain/usecases/reject_order.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/update_service.dart';
import '../datasources/service_remote_data_source.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDataSource remote;
  final AuthLocalDataSource localDataSource;

  ServiceRepositoryImpl({required this.remote, required this.localDataSource});

  @override
  Future<Either<Failure, List<ServiceCategory>>> getCategories() async {
    try {
      final token = await localDataSource.getToken();
      final remoteCategories = await remote.getCategories(token!);
      return Right(remoteCategories);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> addService(AddServiceParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteAddService = await remote.addService(params, token!);
      return Right(remoteAddService);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> addProduct(AddProductParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteAddService = await remote.addProduct(params, token!);
      return Right(remoteAddService);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Service>>> getServices() async {
    try {
      final token = await localDataSource.getToken();
      final remoteServices = await remote.getServices(token!);
      return Right(remoteServices);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Service>> getOneService(
    GetOneServiceParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOneService = await remote.getOneService(params, token!);
      return Right(remoteOneService);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> updateService(
    UpdateServiceParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteUpdateService = await remote.updateService(params, token!);
      return Right(remoteUpdateService);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteService(
    DeleteServiceParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteDeleteService = await remote.deleteService(params, token!);
      return Right(remoteDeleteService);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProducts(
    GetProductParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteProducts = await remote.getProducts(params, token!);
      return Right(remoteProducts);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> updateProducts(
    UpdateProductParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteUpdateProduct = await remote.updateProduct(params, token!);
      return Right(remoteUpdateProduct);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteProduct(
    DeleteProductParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteDeleteProduct = await remote.deleteProduct(params, token!);
      return Right(remoteDeleteProduct);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Product>> getOneProduct(
    GetOneProductParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteOneProduct = await remote.getOneProduct(params, token!);
      return Right(remoteOneProduct);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getAcceptedReservation(
    GetAcceptedReservationParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteAcceptedReservation = await remote.getAcceptedReservation(
        params,
        token!,
      );
      return Right(remoteAcceptedReservation);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getPendingReservation(
    GetPendingReservationParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remotePendingReservation = await remote.getPendingReservation(
        params,
        token!,
      );
      return Right(remotePendingReservation);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> acceptOrder(AcceptOrderParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteAcceptOrder = await remote.acceptOrder(params, token!);
      return Right(remoteAcceptOrder);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> rejectOrder(RejectOrderParams params) async {
    try {
      final token = await localDataSource.getToken();
      final remoteRejectOrder = await remote.rejectOrder(params, token!);
      return Right(remoteRejectOrder);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<Orders>>> getRejectedReservation(
    GetRejectedReservationParams params,
  ) async {
    try {
      final token = await localDataSource.getToken();
      final remoteRejectedReservation = await remote.getRejectedReservation(
        params,
        token!,
      );
      return Right(remoteRejectedReservation);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }
}
