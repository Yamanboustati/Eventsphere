import 'package:eventsphere/features/review/presentation/bloc/review_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/config/injection_container.dart' as di;
import 'core/theme/theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/widgets/auth_gate.dart';
import 'features/create_event/presentation/bloc/create_event_bloc.dart';
import 'features/create_event/presentation/bloc/invite_bloc.dart';
import 'features/create_event/presentation/bloc/ticket_owner_bloc.dart';
import 'features/event_details/presentation/bloc/event_details_bloc.dart';
import 'features/favorite/presentation/bloc/favorite_action_bloc/favorite_action_bloc.dart';
import 'features/favorite/presentation/bloc/favorite_bloc/favorite_bloc.dart';
import 'features/friends/presentation/bloc/friends_bloc/friends_bloc.dart';
import 'features/friends/presentation/bloc/user_search_bloc/user_search_bloc.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/home/subfeatures/profile/presentation/bloc/profile_bloc.dart';
import 'features/home/subfeatures/wallet/presentation/bloc/bloc.dart';
import 'features/my_events/presentation/bloc/my_event_details_bloc.dart';
import 'features/my_events/presentation/bloc/my_events_bloc.dart';
import 'features/my_events/presentation/bloc/my_order_bloc.dart';
import 'features/my_events/presentation/bloc/qr_bloc.dart';
import 'features/my_tickets/presentation/bloc/my_tickets_bloc/my_tickets_bloc.dart';
import 'features/my_tickets/presentation/bloc/ticket_details_bloc/ticket_details_bloc.dart';
import 'features/my_tickets/presentation/bloc/ticket_purchase_bloc/tickets_purchase_bloc.dart';
import 'features/search/presentation/bloc/search_bloc.dart';
import 'features/service/presentation/bloc/product_details_bloc/product_details_bloc.dart';
import 'features/service/presentation/bloc/products_bloc/products_bloc.dart';
import 'features/service/presentation/bloc/service_details_bloc/service_details_bloc.dart';
import 'features/service/presentation/bloc/services_bloc/services_bloc.dart';
import 'firebase_options.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.getIt<AuthBloc>()),
        BlocProvider(create: (_) => di.getIt<WalletBloc>()),
        BlocProvider(create: (_) => di.getIt<ProfileBloc>()),
        BlocProvider(create: (_) => di.getIt<ServicesBloc>()),
        BlocProvider(create: (_) => di.getIt<ServiceDetailsBloc>()),
        BlocProvider(create: (_) => di.getIt<ProductsBloc>()),
        BlocProvider(create: (_) => di.getIt<ProductDetailsBloc>()),
        BlocProvider(create: (_) => di.getIt<MyEventsBloc>()),
        BlocProvider(create: (_) => di.getIt<MyEventDetailsBloc>()),
        BlocProvider(create: (_) => di.getIt<MyOrdersBloc>()),
        BlocProvider(create: (_) => di.getIt<HomeBloc>()),
        BlocProvider(create: (_) => di.getIt<SearchBloc>()),
        BlocProvider(create: (_) => di.getIt<EventDetailsBloc>()),
        BlocProvider(create: (_) => di.getIt<FriendsBloc>()),
        BlocProvider(create: (_) => di.getIt<UserSearchBloc>()),
        BlocProvider(create: (_) => di.getIt<MyTicketsBloc>()),
        BlocProvider(create: (_) => di.getIt<TicketDetailsBloc>()),
        BlocProvider(create: (_) => di.getIt<TicketPurchaseBloc>()),
        BlocProvider(create: (_) => di.getIt<CreateEventBloc>()),
        BlocProvider(create: (_) => di.getIt<TicketOwnerBloc>()),
        BlocProvider(create: (_) => di.getIt<InviteBloc>()),
        BlocProvider(create: (_) => di.getIt<FavoriteActionBloc>()),
        BlocProvider(create: (_) => di.getIt<FavoriteBloc>()),
        BlocProvider(create: (_) => di.getIt<QrBloc>()),
        BlocProvider(create: (_) => di.getIt<ReviewBloc>()),
      ],
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        home: const AuthGate(),
      ),
    );
  }
}
