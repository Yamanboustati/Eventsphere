import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/accept_order.dart';
import '../../../domain/usecases/add_product.dart';
import '../../../domain/usecases/add_service.dart';
import '../../../domain/usecases/delete_service.dart';
import '../../../domain/usecases/get_accepted_reservation.dart';
import '../../../domain/usecases/get_categories.dart';
import '../../../domain/usecases/get_one_service.dart';
import '../../../domain/usecases/get_pending_reservation.dart';
import '../../../domain/usecases/get_rejected_reservation.dart';
import '../../../domain/usecases/reject_order.dart';
import '../../../domain/usecases/update_service.dart';
import 'service_details_event.dart';
import 'service_details_state.dart';

class ServiceDetailsBloc
    extends Bloc<ServiceDetailsEvent, ServiceDetailsState> {
  final GetCategoriesUseCase getCategories;
  final AddServiceUseCase addService;
  final AddProductUseCase addProduct;
  final GetOneServiceUseCase getOneService;
  final GetPendingReservationUseCase getPendingOrders;
  final GetAcceptedReservationUseCase getAcceptedOrders;
  final GetRejectedReservationUseCase getRejectedOrders;
  final AcceptOrderUseCase acceptOrder;
  final RejectOrderUseCase rejectOrder;
  final UpdateServiceUseCase updateService;
  final DeleteServiceUseCase deleteService;

  ServiceDetailsBloc({
    required this.getCategories,
    required this.addService,
    required this.addProduct,
    required this.getOneService,
    required this.getPendingOrders,
    required this.getAcceptedOrders,
    required this.getRejectedOrders,
    required this.acceptOrder,
    required this.rejectOrder,
    required this.updateService,
    required this.deleteService,
  }) : super(ServiceDetailsInitial()) {
    on<GetCategoriesEvent>(_onGetCategories);
    on<AddServiceEvent>(_onAddService);
    on<AddProductEvent>(_onAddProduct);
    on<GetOneServiceEvent>(_onGetOneService);
    on<GetPendingOrdersEvent>(_onGetPendingOrders);
    on<GetAcceptedOrdersEvent>(_onGetAcceptedOrders);
    on<GetRejectedOrdersEvent>(_onGetRejectedOrders);
    on<AcceptOrderEvent>(_onAcceptOrder);
    on<RejectOrderEvent>(_onRejectOrder);
    on<UpdateServiceEvent>(_onUpdateService);
    on<DeleteServiceEvent>(_onDeleteService);
  }

  Future<void> _onGetCategories(
    GetCategoriesEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await getCategories(params: UseCaseNoParams());
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (categories) => emit(CategoriesLoaded(categories)),
    );
  }

  Future<void> _onAddService(
    AddServiceEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await addService(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (serviceId) => emit(ServiceAdded(serviceId)),
    );
  }

  Future<void> _onAddProduct(
    AddProductEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await addProduct(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (productId) => emit(ProductAdded(productId)),
    );
  }

  Future<void> _onGetOneService(
    GetOneServiceEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await getOneService(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (service) => emit(ServiceDetailsLoaded(service)),
    );
  }

  Future<void> _onGetPendingOrders(
    GetPendingOrdersEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await getPendingOrders(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (orders) => emit(PendingTabLoaded(orders)),
    );
  }

  Future<void> _onGetAcceptedOrders(
    GetAcceptedOrdersEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await getAcceptedOrders(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (orders) => emit(AcceptedTabLoaded(orders)),
    );
  }

  Future<void> _onGetRejectedOrders(
    GetRejectedOrdersEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await getRejectedOrders(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (orders) => emit(RejectedTabLoaded(orders)),
    );
  }

  Future<void> _onAcceptOrder(
    AcceptOrderEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await acceptOrder(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(OrderAccepted(message)),
    );
  }

  Future<void> _onRejectOrder(
    RejectOrderEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await rejectOrder(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(OrderRejected(message)),
    );
  }

  Future<void> _onUpdateService(
    UpdateServiceEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await updateService(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(ServiceUpdated(message)),
    );
  }

  Future<void> _onDeleteService(
    DeleteServiceEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    emit(ServiceDetailsLoading());
    final result = await deleteService(params: event.params);
    result.fold(
      (failure) => emit(ServiceDetailsError(_mapFailureToMessage(failure))),
      (message) => emit(ServiceDeleted(message)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return failure.message;
    return "Unexpected error";
  }
}
