import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/friends_bloc/friends_bloc.dart';
import '../bloc/friends_bloc/friends_event.dart';
import '../bloc/friends_bloc/friends_state.dart';
import '../widgets/friend_list_item.dart';
import '../widgets/friend_request_list_item.dart';
import '../widgets/friends_tap_app_bar.dart';
import 'user_search_page.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadFriends();
  }

  void _loadFriends() {
    context.read<FriendsBloc>().add(FetchFriendsData());
  }

  Future<void> _navigateToSearchUserPage() async {
    final result = await context.push(UserSearchPage());

    if (result == true) {
      _loadFriends();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: context.colors.onSurface,
        appBar: FriendsTapAppBar(
          title: 'friends.myFriends'.tr(),
          onBackPressed: () => context.pop(true),
          tabController: _tabController,
          onSearchPressed: _navigateToSearchUserPage,
          tabTitles: [
            'friends.myFriends'.tr(),
            'friends.friendsInvitations'.tr(),
          ],
        ),
        body: BlocListener<FriendsBloc, FriendsState>(
          listener: (context, state) {
            if (state is FriendActionFailure) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: BlocBuilder<FriendsBloc, FriendsState>(
            builder: (context, state) {
              if (state is FriendsLoading || state is FriendsInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is FriendsLoaded ||
                  state is FriendActionSuccess ||
                  state is FriendActionFailure) {
                List friends = (state is FriendsLoaded) ? state.friends : [];
                List requests = (state is FriendsLoaded) ? state.requests : [];

                return TabBarView(
                  controller: _tabController,
                  children: [
                    friends.isEmpty
                        ? EmptyListView(name: 'friends.friends'.tr())
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          itemCount: friends.length,
                          itemBuilder:
                              (context, index) =>
                                  FriendListItem(user: friends[index]),
                        ),
                    requests.isEmpty
                        ? EmptyListView(name: 'friends.friendsInvitations'.tr())
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          itemCount: requests.length,
                          itemBuilder:
                              (context, index) =>
                                  FriendRequestListItem(user: requests[index]),
                        ),
                  ],
                );
              }
              if (state is FriendsError) {
                return EmptyListView(name: "Friends");
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
