import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/widgets/event_cart_widget.dart';
import '../../../home/presentation/widgets/home_loading_widget.dart';
import '../../../home/presentation/widgets/message_display_widget.dart';
import '../../domain/usecases/search_events.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _lastQuery = "";

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(FetchInitialEvents());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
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
                    setState(() => _lastQuery = query);
                    if (query.trim().length < 2 && query.trim().isNotEmpty) {
                      return;
                    }
                    context.read<SearchBloc>().add(
                      PerformSearch(SearchEventsParams(query: query)),
                    );
                  },
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: 'search.hintText'.tr(),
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
        // Search Results
        Expanded(
          child: BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              if (state is SearchInitial || state is SearchLoading) {
                return const HomeLoadingWidget();
              }
              if (_lastQuery.trim().length < 2 &&
                  _lastQuery.trim().isNotEmpty) {
                return Center(
                  child: Text(
                    'search.minimumCharacters'.tr(),
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }
              if (state is SearchEmpty) {
                return EmptyListView(name: 'events.title'.tr());
              }
              if (state is SearchError) {
                return MessageDisplayWidget(
                  message: state.message,
                  onRetry:
                      () =>
                          context.read<SearchBloc>().add(FetchInitialEvents()),
                );
              }
              if (state is SearchLoaded) {
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 10),
                  itemCount: state.events.length,
                  itemBuilder: (context, index) {
                    final event = state.events[index];
                    return EventCardWidget(event: event);
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
