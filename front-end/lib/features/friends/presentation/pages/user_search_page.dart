import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/search_users.dart';
import '../bloc/user_search_bloc/user_search_bloc.dart';
import '../bloc/user_search_bloc/user_search_event.dart';
import '../bloc/user_search_bloc/user_search_state.dart';
import '../widgets/user_search_list_item.dart';

class UserSearchPage extends StatefulWidget {
  const UserSearchPage({super.key});

  @override
  State<UserSearchPage> createState() => _UserSearchPageState();
}

class _UserSearchPageState extends State<UserSearchPage> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<UserSearchBloc>();
    // ignore: invalid_use_of_visible_for_testing_member
    bloc.emit(UserSearchInitial());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSurface,
      appBar: AppBarWidget(
        title: 'friends.searchFriends'.tr(),
        onBackPressed: () => context.pop(true),
      ),
      body: BlocListener<UserSearchBloc, UserSearchState>(
        listener: (context, state) {
          if (state is SendRequestFailure) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('${'common.error'.tr()}: ${state.message}'),
                ),
              );
          }
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Builder(
                builder: (context) {
                  return Container(
                    decoration: BoxDecoration(
                      color: context.colors.tertiary,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: context.colors.primaryContainer.withAlpha(77),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      onChanged: (query) {
                        context.read<UserSearchBloc>().add(
                          SearchUsersEvent(
                            params: SearchUsersParams(query: query),
                          ),
                        );
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: 'friends.searchHint'.tr(),
                        hintStyle: TextStyle(color: context.colors.onTertiary),
                        filled: true,
                        fillColor: Colors.transparent,
                        suffixIcon: Icon(
                          Icons.search,
                          color: context.colors.onTertiary,
                          size: 3,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<UserSearchBloc, UserSearchState>(
                builder: (context, state) {
                  if (state is UserSearchInitial) {
                    return _buildInfoView(
                      message: 'friends.startTypingToFindUsers'.tr(),
                    );
                  }
                  if (state is UserSearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is UserSearchError) {
                    return _buildInfoView(message: state.message);
                  }
                  if (state is UserSearchLoaded) {
                    if (state.users.isEmpty) {
                      return EmptyListView(name: 'friends.users'.tr());
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      itemCount: state.users.length,
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        final isRequested = state.requestedUserIds.contains(
                          user.id,
                        );
                        return UserSearchListItem(
                          user: user,
                          isRequested: isRequested,
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoView({required String message}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}
