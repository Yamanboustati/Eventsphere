import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../../my_tickets/domain/usecases/create_booking.dart';
import '../../../my_tickets/presentation/bloc/ticket_purchase_bloc/tickets_purchase_bloc.dart';
import '../../../my_tickets/presentation/bloc/ticket_purchase_bloc/tickets_purchase_event.dart';
import '../../../my_tickets/presentation/bloc/ticket_purchase_bloc/tickets_purchase_state.dart';
import '../widgets/event_header_card.dart';
import '../widgets/ticket_price_details.dart';

class TicketDetailsPage extends StatelessWidget {
  final Event event;
  final List<Map<String, dynamic>> selectedTickets;

  const TicketDetailsPage({
    super.key,
    required this.event,
    required this.selectedTickets,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSurface,
      appBar: AppBarWidget(
        title: "Event Details",
        onBackPressed: () => context.pop(true),
      ),
      body: BlocListener<TicketPurchaseBloc, TicketPurchaseState>(
        listener: (ctx, state) async {
          if (state is TicketPurchaseSuccess) {
            ScaffoldMessenger.of(
              ctx,
            ).showSnackBar(const SnackBar(content: Text('Done!')));
            context.pushReplacement(HomePage());
          }
          if (state is TicketPurchaseError) {
            ScaffoldMessenger.of(
              ctx,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              EventHeaderCard(event: event),
              const SizedBox(height: 24),
              TicketPriceDetails(
                selectedTickets: selectedTickets,
                event: event,
              ),
              const SizedBox(height: 30),
              BuyTicketButton(onPressed: () => _handleBuyTickets(context)),
            ],
          ),
        ),
      ),
    );
  }

  void _handleBuyTickets(BuildContext context) {
    final params = CreateBookingParams(
      eventId: int.tryParse(event.id) ?? 0,
      tickets:
          selectedTickets
              .map(
                (ticket) => TicketParam(
                  ticketId: ticket["ticket_id"] as int,
                  quantity: ticket["quantity"] as int,
                ),
              )
              .toList(),
    );
    if (params.tickets.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No valid tickets selected")),
      );
      return;
    }
    context.read<TicketPurchaseBloc>().add(PurchaseTicket(params));
  }
}
