import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:eventsphere/features/review/data/datasources/review_remote_data_source.dart';
import 'package:eventsphere/features/review/data/repositories/review_repository_impl.dart';
import 'package:eventsphere/features/review/domain/repositories/review_repository.dart';
import 'package:eventsphere/features/review/domain/usecases/add_reply_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/add_review_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/delete_reply_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/delete_review_part_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/edit_reply_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/get_comments_usecase.dart';
import 'package:eventsphere/features/review/domain/usecases/get_replies_usecase.dart';
import 'package:eventsphere/features/review/presentation/bloc/review_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repositories_impl.dart';
import '../../features/auth/domain/repositories/auth_repositories.dart';
import '../../features/auth/domain/usecases/check_auth_state.dart';
import '../../features/auth/domain/usecases/login.dart';
import '../../features/auth/domain/usecases/logout.dart';
import '../../features/auth/domain/usecases/register.dart';
import '../../features/auth/domain/usecases/request_password_reset.dart';
import '../../features/auth/domain/usecases/resend_otp.dart';
import '../../features/auth/domain/usecases/reset_password.dart';
import '../../features/auth/domain/usecases/verify_otp.dart';
import '../../features/auth/domain/usecases/verify_reset_otp.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/create_event/data/datasources/create_event_remote_data_source.dart';
import '../../features/create_event/data/repositories/create_event_repository_impl.dart';
import '../../features/create_event/domain/repositories/create_event_repository.dart';
import '../../features/create_event/domain/usecases/create_event.dart';
import '../../features/create_event/domain/usecases/create_order.dart';
import '../../features/create_event/domain/usecases/create_ticket.dart';
import '../../features/create_event/domain/usecases/delete_ticket.dart';
import '../../features/create_event/domain/usecases/edit_ticket.dart';
import '../../features/create_event/domain/usecases/get_event_categories.dart';
import '../../features/create_event/domain/usecases/get_services.dart';
import '../../features/create_event/domain/usecases/get_tickets_owner.dart';
import '../../features/create_event/domain/usecases/send_invitation_in.dart';
import '../../features/create_event/domain/usecases/send_invitation_out.dart';
import '../../features/create_event/domain/usecases/send_permission.dart';
import '../../features/create_event/presentation/bloc/create_event_bloc.dart';
import '../../features/create_event/presentation/bloc/invite_bloc.dart';
import '../../features/create_event/presentation/bloc/ticket_owner_bloc.dart';
import '../../features/event_details/data/datasource/event_details_remote_data_source.dart';
import '../../features/event_details/data/repositories/event_details_repository_impl.dart';
import '../../features/event_details/domain/repositories/event_details_repository.dart';
import '../../features/event_details/domain/usecases/get_event_details.dart';
import '../../features/event_details/domain/usecases/get_event_tickets.dart';
import '../../features/event_details/presentation/bloc/event_details_bloc.dart';
import '../../features/favorite/data/datasources/favorite_remote_data_source.dart';
import '../../features/favorite/data/repositories/favorite_repository_impl.dart';
import '../../features/favorite/domain/repositories/favorite_repository.dart';
import '../../features/favorite/domain/usecases/add_favorite.dart';
import '../../features/favorite/domain/usecases/get_favorites.dart';
import '../../features/favorite/domain/usecases/remove_favorite.dart';
import '../../features/favorite/presentation/bloc/favorite_action_bloc/favorite_action_bloc.dart';
import '../../features/favorite/presentation/bloc/favorite_bloc/favorite_bloc.dart';
import '../../features/friends/data/datasource/friends_remote_data_source.dart';
import '../../features/friends/data/repositories/friends_repository_impl.dart';
import '../../features/friends/domain/repositories/friends_repository.dart';
import '../../features/friends/domain/usecases/accept_friend_request.dart';
import '../../features/friends/domain/usecases/get_friends.dart';
import '../../features/friends/domain/usecases/get_friends_requests.dart';
import '../../features/friends/domain/usecases/reject_friends_request.dart';
import '../../features/friends/domain/usecases/search_users.dart';
import '../../features/friends/domain/usecases/send_friend_request.dart';
import '../../features/friends/presentation/bloc/friends_bloc/friends_bloc.dart';
import '../../features/friends/presentation/bloc/user_search_bloc/user_search_bloc.dart';
import '../../features/home/data/datasource/home_remote_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/usecases/get_ads.dart';
import '../../features/home/domain/usecases/get_all_events.dart';
import '../../features/home/domain/usecases/get_categories.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
import '../../features/home/subfeatures/profile/data/datasources/profile_remote_data_source.dart';
import '../../features/home/subfeatures/profile/data/repositories/profile_repositories_impl.dart';
import '../../features/home/subfeatures/profile/domain/repositories/profile_repository.dart';
import '../../features/home/subfeatures/profile/domain/usecases/delete_profile.dart';
import '../../features/home/subfeatures/profile/domain/usecases/get_profile.dart';
import '../../features/home/subfeatures/profile/domain/usecases/update_profile.dart';
import '../../features/home/subfeatures/profile/presentation/bloc/profile_bloc.dart';
import '../../features/home/subfeatures/wallet/data/datasources/wallet_remote_data_source.dart';
import '../../features/home/subfeatures/wallet/data/repositories/wallet_repositories_impl.dart';
import '../../features/home/subfeatures/wallet/domain/repositories/wallet_repositories.dart';
import '../../features/home/subfeatures/wallet/domain/usecases/get_wallet.dart';
import '../../features/home/subfeatures/wallet/presentation/bloc/bloc.dart';
import '../../features/my_events/data/datasources/my_event_remote_data_source.dart';
import '../../features/my_events/data/repositories/my_event_repository_impl.dart';
import '../../features/my_events/domain/repositories/my_event_repository.dart';
import '../../features/my_events/domain/usecases/check_in.dart';
import '../../features/my_events/domain/usecases/delete_event.dart';
import '../../features/my_events/domain/usecases/event_analytics_private.dart';
import '../../features/my_events/domain/usecases/event_analytics_public.dart';
import '../../features/my_events/domain/usecases/get_accepted_orders.dart';
import '../../features/my_events/domain/usecases/get_my_events.dart';
import '../../features/my_events/domain/usecases/get_one_of_my_events.dart';
import '../../features/my_events/domain/usecases/get_pending_orders.dart';
import '../../features/my_events/domain/usecases/get_rejected_orders.dart';
import '../../features/my_events/domain/usecases/update_event.dart';
import '../../features/my_events/presentation/bloc/my_event_details_bloc.dart';
import '../../features/my_events/presentation/bloc/my_events_bloc.dart';
import '../../features/my_events/presentation/bloc/my_order_bloc.dart';
import '../../features/my_events/presentation/bloc/qr_bloc.dart';
import '../../features/my_tickets/data/datasources/my_tickets_remote_data_source.dart';
import '../../features/my_tickets/data/repositories/my_tickets_repository_impl.dart';
import '../../features/my_tickets/domain/repositories/my_ticket_repository.dart';
import '../../features/my_tickets/domain/usecases/create_booking.dart';
import '../../features/my_tickets/domain/usecases/get_booking_details.dart';
import '../../features/my_tickets/domain/usecases/get_my_bookings.dart';
import '../../features/my_tickets/presentation/bloc/my_tickets_bloc/my_tickets_bloc.dart';
import '../../features/my_tickets/presentation/bloc/ticket_details_bloc/ticket_details_bloc.dart';
import '../../features/my_tickets/presentation/bloc/ticket_purchase_bloc/tickets_purchase_bloc.dart';
import '../../features/search/data/datasource/search_remote_data_source.dart';
import '../../features/search/data/repositories/search_repository_impl.dart';
import '../../features/search/domain/repositories/search_repository.dart';
import '../../features/search/domain/usecases/search_events.dart';
import '../../features/search/presentation/bloc/search_bloc.dart';
import '../../features/service/data/datasources/service_remote_data_source.dart';
import '../../features/service/data/repositories/service_repository_impl.dart';
import '../../features/service/domain/repositories/service_repository.dart';
import '../../features/service/domain/usecases/accept_order.dart';
import '../../features/service/domain/usecases/add_product.dart';
import '../../features/service/domain/usecases/add_service.dart';
import '../../features/service/domain/usecases/delete_product.dart';
import '../../features/service/domain/usecases/delete_service.dart';
import '../../features/service/domain/usecases/get_accepted_reservation.dart';
import '../../features/service/domain/usecases/get_categories.dart';
import '../../features/service/domain/usecases/get_one_product.dart';
import '../../features/service/domain/usecases/get_one_service.dart';
import '../../features/service/domain/usecases/get_pending_reservation.dart';
import '../../features/service/domain/usecases/get_products.dart';
import '../../features/service/domain/usecases/get_rejected_reservation.dart';
import '../../features/service/domain/usecases/get_services.dart';
import '../../features/service/domain/usecases/reject_order.dart';
import '../../features/service/domain/usecases/update_product.dart';
import '../../features/service/domain/usecases/update_service.dart';
import '../../features/service/presentation/bloc/product_details_bloc/product_details_bloc.dart';
import '../../features/service/presentation/bloc/products_bloc/products_bloc.dart';
import '../../features/service/presentation/bloc/service_details_bloc/service_details_bloc.dart';
import '../../features/service/presentation/bloc/services_bloc/services_bloc.dart';
import '../network/network_info.dart';
import 'app_config.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  getIt.registerLazySingleton(() => http.Client());
  getIt.registerLazySingleton(() => Connectivity());
  getIt.registerLazySingleton<InternetChecker>(() => InternetCheckerImpl());

  //! Core
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt(), getIt()),
  );

  //! Features - Auth
  // bloc
  getIt.registerFactory(
    () => AuthBloc(
      register: getIt(),
      resendOtp: getIt(),
      verifyOtp: getIt(),
      login: getIt(),
      requestPasswordReset: getIt(),
      verifyResetOtp: getIt(),
      resetPassword: getIt(),
      checkAuthStatus: getIt(),
      logout: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => Register(repository: getIt()));
  getIt.registerLazySingleton(() => ResendOtp(repository: getIt()));
  getIt.registerLazySingleton(() => VerifyOtp(repository: getIt()));
  getIt.registerLazySingleton(() => Login(repository: getIt()));
  getIt.registerLazySingleton(() => RequestPasswordReset(repository: getIt()));
  getIt.registerLazySingleton(() => VerifyResetOtp(repository: getIt()));
  getIt.registerLazySingleton(() => ResetPassword(repository: getIt()));
  getIt.registerLazySingleton(() => CheckAuthStatus(repository: getIt()));
  getIt.registerLazySingleton(() => Logout(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoriesImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
    ),
  );
  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  //! Features - Home

  //! subfeatures - wallet
  // bloc
  getIt.registerFactory(() => WalletBloc(getWalletUsecase: getIt()));
  // Use cases
  getIt.registerLazySingleton(() => GetWalletUsecase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<WalletRepository>(
    () => WalletRepositoriesImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<WalletRemoteDataSource>(
    () =>
        WalletRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );

  //! subfeatures - profile
  // bloc
  getIt.registerFactory(
    () => ProfileBloc(
      getProfile: getIt(),
      updateProfile: getIt(),
      deleteProfile: getIt(),
      logout: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetProfileUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateProfileUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteProfileUseCase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - Home
  // blocs
  getIt.registerFactory(
    () => HomeBloc(
      getAllEvents: getIt(),
      getCategories: getIt(),
      getAds: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetCategories(repository: getIt()));
  getIt.registerLazySingleton(() => GetAllEvents(repository: getIt()));
  getIt.registerLazySingleton(() => GetAds(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      remote: getIt(),
      localDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );

  //! Features - Event Details
  // blocs
  getIt.registerFactory(
    () => EventDetailsBloc(getEventDetails: getIt(), getEventTickets: getIt()),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetEventDetails(repository: getIt()));
  getIt.registerLazySingleton(() => GetEventTickets(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<EventDetailsRepository>(
    () => EventDetailsRepositoryImpl(
      networkInfo: getIt(),
      remoteDataSource: getIt(),
      authLocalDataSource: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<EventDetailsRemoteDataSource>(
    () => EventDetailsRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - Search
  // blocs
  getIt.registerFactory(
    () => SearchBloc(getAllEvents: getIt(), searchEvents: getIt()),
  );
  // Use cases
  getIt.registerLazySingleton(() => SearchEvents(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(
      remoteDataSource: getIt(),
      authLocalDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<SearchRemoteDataSource>(
    () =>
        SearchRemoteDataSourceImpl(client: getIt(), baseUrl: AppConfig.baseUrl),
  );

  //! Features - Service
  // blocs
  getIt.registerFactory(
    () => ServicesBloc(
      getServices: getIt(),
      sendPermission: getIt(),
      getProfile: getIt(),
    ),
  );
  getIt.registerFactory(
    () => ServiceDetailsBloc(
      getOneService: getIt(),
      updateService: getIt(),
      deleteService: getIt(),
      getCategories: getIt(),
      addService: getIt(),
      addProduct: getIt(),
      getPendingOrders: getIt(),
      getAcceptedOrders: getIt(),
      getRejectedOrders: getIt(),
      acceptOrder: getIt(),
      rejectOrder: getIt(),
    ),
  );
  getIt.registerFactory(() => ProductsBloc(getProducts: getIt()));
  getIt.registerFactory(
    () => ProductDetailsBloc(
      getOneProduct: getIt(),
      updateProduct: getIt(),
      deleteProduct: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetCategoriesUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => AddServiceUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => AddProductUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetMyServicesUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetOneServiceUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetPendingReservationUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetAcceptedReservationUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetRejectedReservationUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => AcceptOrderUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => RejectOrderUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteServiceUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateServiceUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetProductsUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteProductUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetOneProductUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => UpdateProductUseCase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<ServiceRepository>(
    () => ServiceRepositoryImpl(remote: getIt(), localDataSource: getIt()),
  );
  // Data source
  getIt.registerLazySingleton<ServiceRemoteDataSource>(
    () => ServiceRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - MyEvent
  // blocs
  getIt.registerFactory(() => MyEventsBloc(getMyEvents: getIt()));
  getIt.registerFactory(
    () => MyEventDetailsBloc(
      getMyEvent: getIt(),
      updateMyEvent: getIt(),
      deleteMyEvent: getIt(),
      eventAnalyticsPublic: getIt(),
      eventAnalyticsPrivate: getIt(),
    ),
  );
  getIt.registerFactory(
    () => MyOrdersBloc(
      getPendingOrders: getIt(),
      getAcceptedOrders: getIt(),
      getRejectedOrders: getIt(),
    ),
  );
  getIt.registerFactory(() => QrBloc(checkIn: getIt()));
  // Use cases
  getIt.registerLazySingleton(() => GetMyEventsUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetOneOfMyEventsUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => UpdateEventUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteEventUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetPendingOrdersUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetAcceptedOrdersUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetRejectedOrdersUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CheckInUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => EventAnalyticsPublicUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => EventAnalyticsPrivateUseCase(repository: getIt()),
  );
  // Repository
  getIt.registerLazySingleton<MyEventRepository>(
    () => MyEventRepositoryImpl(remote: getIt(), localDataSource: getIt()),
  );
  // Data source
  getIt.registerLazySingleton<MyEventRemoteDataSource>(
    () => MyEventRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - Create Event
  // blocs
  getIt.registerFactory(
    () => CreateEventBloc(
      getEventCategories: getIt(),
      createEvent: getIt(),
      createOrder: getIt(),
      getServices: getIt(),
      sendPermission: getIt(),
      getProfile: getIt(),
    ),
  );
  getIt.registerFactory(
    () => TicketOwnerBloc(
      createTicket: getIt(),
      getTicketsOwner: getIt(),
      editTicket: getIt(),
      deleteTicket: getIt(),
    ),
  );
  getIt.registerFactory(
    () => InviteBloc(
      inviteByEmail: getIt(),
      inviteById: getIt(),
      getFriends: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(
    () => GetEventCategoriesUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CreateEventUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => CreateOrderUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetServicesUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetTicketsOwnerUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => CreateTicketUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => EditTicketUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteTicketUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => SendInvitationInUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => SendInvitationOutUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => SendPermissionUseCase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<CreateEventRepository>(
    () => CreateEventRepositoryImpl(remote: getIt(), localDataSource: getIt()),
  );
  // Data source
  getIt.registerLazySingleton<CreateEventRemoteDataSource>(
    () => CreateEventRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - MyTicket
  // blocs
  getIt.registerFactory(() => MyTicketsBloc(getMyBookings: getIt()));
  getIt.registerFactory(() => TicketDetailsBloc(getBookingDetails: getIt()));
  getIt.registerFactory(() => TicketPurchaseBloc(createBooking: getIt()));
  // Use cases
  getIt.registerLazySingleton(() => GetMyBookingsUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => CreateBookingUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetBookingDetailsUseCase(repository: getIt()),
  );
  // Repository
  getIt.registerLazySingleton<MyTicketsRepository>(
    () => MyTicketsRepositoryImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<MyTicketsRemoteDataSource>(
    () => MyTicketsRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - Favorite
  // blocs
  getIt.registerFactory(() => FavoriteBloc(getFavorites: getIt()));
  getIt.registerFactory(
    () => FavoriteActionBloc(addFavorite: getIt(), removeFavorite: getIt()),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetFavoritesUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => AddFavoriteUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => RemoveFavoriteUseCase(repository: getIt()));
  // Repository
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(
      remoteDataSource: getIt(),
      authLocalDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<FavoriteRemoteDataSource>(
    () => FavoriteRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );

  //! Features - Review
  // blocs
  getIt.registerFactory(
    () => ReviewBloc(
      getComments: getIt(),
      addReview: getIt(),
      addReply: getIt(),
      getReplies: getIt(),
      editReply: getIt(),
      deleteReply: getIt(),
      deleteReviewPart: getIt(),
    ),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetCommentsUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => AddReviewUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => AddReplyUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => GetRepliesUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => EditReplyUseCase(repository: getIt()));
  getIt.registerLazySingleton(() => DeleteReplyUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => DeleteReviewPartUseCase(repository: getIt()),
  );
  // Repository
  getIt.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(remoteDataSource: getIt(), networkInfo: getIt()),
  );
  // Data source
  getIt.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
      authLocalDataSource: getIt(),
    ),
  );

  //! Features - Friends
  // blocs
  getIt.registerFactory(
    () => FriendsBloc(
      getFriends: getIt(),
      getFriendRequests: getIt(),
      acceptFriendRequest: getIt(),
      rejectFriendRequest: getIt(),
    ),
  );
  getIt.registerFactory(
    () => UserSearchBloc(searchUsers: getIt(), sendFriendRequest: getIt()),
  );
  // Use cases
  getIt.registerLazySingleton(() => GetFriendsUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => GetFriendRequestsUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => AcceptFriendRequestUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(
    () => RejectFriendRequestUseCase(repository: getIt()),
  );
  getIt.registerLazySingleton(() => SearchUsersUseCase(repository: getIt()));
  getIt.registerLazySingleton(
    () => SendFriendRequestUseCase(repository: getIt()),
  );
  // Repository
  getIt.registerLazySingleton<FriendsRepository>(
    () => FriendsRepositoryImpl(
      remoteDataSource: getIt(),
      authLocalDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );
  // Data source
  getIt.registerLazySingleton<FriendsRemoteDataSource>(
    () => FriendsRemoteDataSourceImpl(
      client: getIt(),
      baseUrl: AppConfig.baseUrl,
    ),
  );
}
