import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../favorite/domain/usecases/add_favorite.dart';
import '../../../favorite/presentation/bloc/favorite_action_bloc/favorite_action_bloc.dart';
import '../../../favorite/presentation/bloc/favorite_action_bloc/favorite_action_event.dart';
import '../../domain/usecases/get_event_details.dart';
import '../bloc/event_details_bloc.dart';
import '../bloc/event_details_event.dart';
import '../bloc/event_details_state.dart';
import '../widgets/info_row_widget.dart';
import 'event_tickets_page.dart';

class EventDetailsPage extends StatefulWidget {
  final int eventId;
  const EventDetailsPage({super.key, required this.eventId});

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<EventDetailsBloc>().add(
      FetchEventDetails(params: GetEventDetailsParams(eventId: widget.eventId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Event Details",
        onBackPressed: () => context.pop(true),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(
              Icons.bookmark_border,
              color: context.colors.onSecondaryContainer,
            ),
            onPressed: () {
              context.read<FavoriteActionBloc>().add(
                AddItemToFavorite(
                  params: FavoriteParams(type: "event", itemId: widget.eventId),
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: context.colors.onSurface,
      body: BlocBuilder<EventDetailsBloc, EventDetailsState>(
        builder: (context, state) {
          if (state is EventDetailsLoading || state is EventDetailsInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is EventDetailsError) {
            return Center(child: Text(state.message));
          }
          if (state is EventDetailsLoaded) {
            final event = state.event;
            return ListView(
              children: [
                event.photo != null && event.photo!.isNotEmpty
                    ? ClipRRect(
                      child: Image.network(
                        event.photo!,
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: context.colors.tertiary,
                            child: Padding(
                              padding: EdgeInsets.all(50),
                              child: Image.asset(
                                color: context.colors.primaryContainer,
                                Res.logo(context),
                                width: double.infinity,
                                height: 150,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                    : Container(
                      color: context.colors.tertiary,
                      child: Padding(
                        padding: EdgeInsets.all(50),
                        child: Image.asset(
                          color: context.colors.primaryContainer,
                          Res.logo(context),
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          event.title,
                          style: context.textTheme.titleLarge!.copyWith(
                            color: context.colors.onSecondaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      InfoRowWidget(
                        icon: Icons.calendar_today_rounded,
                        text: DateFormat(
                          'yyyy-M-d \'at\' HH:mm',
                        ).format(event.startDatetime),
                      ),
                      InfoRowWidget(
                        icon: Icons.person_rounded,
                        text: "${event.ownerFirstName} ${event.ownerLastName}",
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "About Event:",
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: context.colors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        event.description ?? 'No description available.',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSecondaryContainer.withAlpha(
                            204,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            if (state.tickets.isNotEmpty) {
                              context.push(
                                EventTicketsPage(
                                  event: event,
                                  tickets: state.tickets,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'No tickets available for this event.',
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 50,
                              vertical: 15,
                            ),
                            textStyle: context.textTheme.titleMedium,
                          ),
                          child: Text(
                            'Buy Tickets',
                            style: TextStyle(color: context.colors.onPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
