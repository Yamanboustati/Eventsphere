import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/orders.dart';
import '../entities/product.dart';
import '../entities/service.dart';
import '../entities/service_category.dart';
import '../usecases/accept_order.dart';
import '../usecases/add_product.dart';
import '../usecases/add_service.dart';
import '../usecases/delete_product.dart';
import '../usecases/delete_service.dart';
import '../usecases/get_accepted_reservation.dart';
import '../usecases/get_one_product.dart';
import '../usecases/get_one_service.dart';
import '../usecases/get_pending_reservation.dart';
import '../usecases/get_products.dart';
import '../usecases/get_rejected_reservation.dart';
import '../usecases/reject_order.dart';
import '../usecases/update_product.dart';
import '../usecases/update_service.dart';

abstract class ServiceRepository {
  Future<Either<Failure, List<ServiceCategory>>> getCategories();

  Future<Either<Failure, String>> addService(AddServiceParams params);

  Future<Either<Failure, String>> addProduct(AddProductParams params);

  Future<Either<Failure, List<Service>>> getServices();

  Future<Either<Failure, Service>> getOneService(GetOneServiceParams params);

  Future<Either<Failure, List<Orders>>> getPendingReservation(
    GetPendingReservationParams params,
  );

  Future<Either<Failure, String>> acceptOrder(AcceptOrderParams params);

  Future<Either<Failure, String>> rejectOrder(RejectOrderParams params);

  Future<Either<Failure, List<Orders>>> getAcceptedReservation(
    GetAcceptedReservationParams params,
  );

  Future<Either<Failure, List<Orders>>> getRejectedReservation(
    GetRejectedReservationParams params,
  );

  Future<Either<Failure, String>> updateService(UpdateServiceParams params);

  Future<Either<Failure, String>> deleteService(DeleteServiceParams params);

  Future<Either<Failure, List<Product>>> getProducts(GetProductParams params);

  Future<Either<Failure, String>> updateProducts(UpdateProductParams params);

  Future<Either<Failure, String>> deleteProduct(DeleteProductParams params);

  Future<Either<Failure, Product>> getOneProduct(GetOneProductParams params);
}
