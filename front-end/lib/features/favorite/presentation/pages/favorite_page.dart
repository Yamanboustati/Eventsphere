import 'package:eventsphere/core/util/app_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/config/injection_container.dart';
import '../bloc/favorite_action_bloc/favorite_action_bloc.dart';
import '../bloc/favorite_action_bloc/favorite_action_event.dart';
import '../bloc/favorite_action_bloc/favorite_action_state.dart';
import '../bloc/favorite_bloc/favorite_bloc.dart';
import '../bloc/favorite_bloc/favorite_event.dart';
import '../bloc/favorite_bloc/favorite_state.dart';
import '../widgets/favorite_list_item.dart';
import '../widgets/favorite_tap_app_bar.dart';

class FavoritePageProvider extends StatelessWidget {
  const FavoritePageProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<FavoriteBloc>()),
        BlocProvider(create: (context) => getIt<FavoriteActionBloc>()),
      ],
      child: const FavoritePage(),
    );
  }
}

class FavoritePage extends StatefulWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late List<String> _tabs;

  @override
  void initState() {
    super.initState();
    _updateTabTitles();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_onTabChanged);

    context.read<FavoriteBloc>().add(const LoadFavorites(type: 'event'));
  }

  void _updateTabTitles() {
    _tabs = ['favorites.events'.tr(), 'favorites.services'.tr()];
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final type = _tabController.index == 0 ? 'event' : 'service';
    context.read<FavoriteBloc>().add(LoadFavorites(type: type));
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildFavoritesList(List<dynamic> favorites, BuildContext context) {
    if (favorites.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 64,
              color: context.colors.onSurface.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'favorites.noFavorites'.tr(),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'favorites.addToFavorites'.tr(),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 80, top: 8),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final favorite = favorites[index];
        return FavoriteListItemWidget(
          favorite: favorite,
          onRemove: () {
            context.read<FavoriteActionBloc>().add(
              RemoveItemFromFavorite(
                type: favorite.type,
                itemId: favorite.item.id,
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: context.colors.onSurface,
        appBar: FavoriteTapAppBar(
          title: 'favorites.title'.tr(),
          onBackPressed: () => context.pop(true),
          tabController: _tabController,
          tabTitles: _tabs,
        ),
        body: BlocListener<FavoriteActionBloc, FavoriteActionState>(
          listener: (context, state) {
            if (state is FavoriteActionSuccess) {
              _onTabChanged();
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text('favorites.removedSuccessfully'.tr()),
                    duration: const Duration(seconds: 1),
                  ),
                );
            } else if (state is FavoriteActionError) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: BlocBuilder<FavoriteBloc, FavoriteState>(
            builder: (context, state) {
              if (state is FavoriteLoading) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 16),
                      Text('favorites.loading'.tr()),
                    ],
                  ),
                );
              }
              if (state is FavoriteError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: context.colors.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'favorites.error'.tr(),
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.message,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          final type =
                              _tabController.index == 0 ? 'event' : 'service';
                          context.read<FavoriteBloc>().add(
                            LoadFavorites(type: type),
                          );
                        },
                        child: Text('common.retry'.tr()),
                      ),
                    ],
                  ),
                );
              }
              if (state is FavoriteLoaded) {
                return TabBarView(
                  controller: _tabController,
                  children: [
                    _buildFavoritesList(
                      state.favorites.where((f) => f.type == 'event').toList(),
                      context,
                    ),
                    _buildFavoritesList(
                      state.favorites
                          .where((f) => f.type == 'service')
                          .toList(),
                      context,
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
