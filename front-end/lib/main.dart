import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import 'core/config/injection_container.dart' as di;
import 'core/theme/theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/widgets/auth_gate.dart';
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
import 'features/search/presentation/bloc/search_bloc.dart';
import 'features/service/presentation/bloc/product_details_bloc/product_details_bloc.dart';
import 'features/service/presentation/bloc/products_bloc/products_bloc.dart';
import 'features/service/presentation/bloc/service_details_bloc/service_details_bloc.dart';
import 'features/service/presentation/bloc/services_bloc/services_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await di.init();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: Builder(
        builder: (context) {
          final easyLocalization = EasyLocalization.of(context);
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
              BlocProvider(create: (_) => di.getIt<FavoriteBloc>()),
              BlocProvider(create: (_) => di.getIt<FavoriteActionBloc>()),
            ],
            child: MaterialApp(
              localizationsDelegates: easyLocalization?.delegates ?? [],
              supportedLocales:
                  easyLocalization?.supportedLocales ?? const [Locale('en')],
              locale: easyLocalization?.locale ?? const Locale('en'),
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.system,
              debugShowCheckedModeBanner: false,
              home: const AuthGate(),
            ),
          );
        },
      ),
    ),
  );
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
        BlocProvider(create: (_) => di.getIt<FavoriteBloc>()),
        BlocProvider(create: (_) => di.getIt<FavoriteActionBloc>()),
      ],
      child: MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        home: const AuthGate(),
      ),
    );
  }
}
