import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/empty_list_view.dart';
import '../../../../core/components/message_display_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/booking.dart';
import '../../domain/usecases/get_booking_details.dart';
import '../bloc/ticket_details_bloc/ticket_details_bloc.dart';
import '../bloc/ticket_details_bloc/ticket_details_event.dart';
import '../bloc/ticket_details_bloc/ticket_details_state.dart';
import '../widgets/ticket_details_form.dart';

class MyTicketDetailsPage extends StatefulWidget {
  final Booking booking;
  const MyTicketDetailsPage({super.key, required this.booking});

  @override
  State<MyTicketDetailsPage> createState() => _MyTicketDetailsPageState();
}

class _MyTicketDetailsPageState extends State<MyTicketDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<TicketDetailsBloc>().add(
      FetchTicketDetails(
        params: GetBookingDetailsParams(bookingId: widget.booking.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Ticket Details',
        onBackPressed: () => context.pop(),
      ),
      body: BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
        builder: (context, state) {
          if (state is TicketDetailsLoading || state is TicketDetailsInitial) {
            return Center(child: const CircularProgressIndicator());
          }
          if (state is TicketDetailsError) {
            return MessageDisplayWidget(
              message: state.message,
              onRetry:
                  () => context.read<TicketDetailsBloc>().add(
                    FetchTicketDetails(
                      params: GetBookingDetailsParams(
                        bookingId: widget.booking.id,
                      ),
                    ),
                  ),
              title: 'Ticket',
            );
          }
          if (state is TicketDetailsLoaded) {
            return TicketDetailsForm(booking: state.booking);
          }
          return EmptyListView(name: "Ticket");
        },
      ),
    );
  }
}
