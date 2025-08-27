import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/event_list_widget.dart';
import '../widgets/home_loading_widget.dart';
import '../widgets/message_display_widget.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading || state is HomeInitial) {
          return const HomeLoadingWidget();
        }
        if (state is HomeError) {
          return MessageDisplayWidget(
            message: state.message,
            onRetry: () => context.read<HomeBloc>().add(FetchHomeData()),
          );
        }
        if (state is HomeLoaded) {
          return EventListWidget(
            events: state.events,
            categories: state.categories,
            selectedCategoryId: state.selectedCategoryId,
            ads: state.ads,
            isFiltering: state.isFiltering,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class AddTab extends StatelessWidget {
  const AddTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('myEvents.addEvent'.tr()));
  }
}

class TicketTab extends StatelessWidget {
  const TicketTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('tickets.title'.tr()));
  }
}
