import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/get_event_details.dart';
import '../bloc/event_details_bloc.dart';
import '../bloc/event_details_event.dart';
import '../bloc/event_details_state.dart';
import '../widgets/info_row_widget.dart';
import 'ticket_details_page.dart';
import '../../../favorite/presentation/bloc/favorite_action_bloc/favorite_action_bloc.dart';
import '../../../favorite/presentation/bloc/favorite_action_bloc/favorite_action_event.dart';
import '../../../favorite/presentation/bloc/favorite_action_bloc/favorite_action_state.dart';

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
        title: 'events.eventDetails'.tr(),
        onBackPressed: () => context.pop(true),
      ),
      backgroundColor: context.colors.onSurface,
      body: BlocListener<FavoriteActionBloc, FavoriteActionState>(
        listener: (context, state) {
          if (state is FavoriteActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('favorites.addedSuccessfully'.tr()),
                duration: const Duration(seconds: 2),
              ),
            );
          } else if (state is FavoriteActionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        child: BlocBuilder<EventDetailsBloc, EventDetailsState>(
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
                  event.photo != null
                      ? SizedBox(
                        height: 250,
                        child: Image.network(
                          event.photo!,
                          fit: BoxFit.cover,
                          color: Colors.black.withAlpha(77),
                          colorBlendMode: BlendMode.darken,
                        ),
                      )
                      : const SizedBox(),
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
                          text:
                              "${event.ownerFirstName} ${event.ownerLastName}",
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'events.aboutEvent'.tr(),
                          style: context.textTheme.headlineMedium?.copyWith(
                            color: context.colors.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.description ?? 'No description available.',
                          style: context.textTheme.bodyLarge?.copyWith(
                            color: context.colors.onSecondaryContainer
                                .withAlpha(204),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<FavoriteActionBloc>().add(
                                  AddItemToFavorite(
                                    type: 'event',
                                    itemId: int.parse(event.id),
                                  ),
                                );
                              },
                              style: IconButton.styleFrom(
                                backgroundColor: context.colors.secondary,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: Icon(
                                Icons.favorite_border,
                                color: context.colors.onSecondary,
                                size: 28,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if (state.tickets.isNotEmpty) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => TicketDetailsPage(
                                            event: event,
                                            ticket: state.tickets.first,
                                          ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'tickets.noTicketsAvailable'.tr(),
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
                                'tickets.buyTicket'.tr(),
                                style: TextStyle(
                                  color: context.colors.onPrimary,
                                ),
                              ),
                            ),
                          ],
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
      ),
    );
  }
}
