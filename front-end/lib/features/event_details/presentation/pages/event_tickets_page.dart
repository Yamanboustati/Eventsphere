import 'package:flutter/material.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ticket.dart';
import 'ticket_details_page.dart';

class EventTicketsPage extends StatefulWidget {
  final Event event;
  final List<Ticket> tickets;
  const EventTicketsPage({
    super.key,
    required this.event,
    required this.tickets,
  });

  @override
  State<EventTicketsPage> createState() => _EventTicketsPageState();
}

class _EventTicketsPageState extends State<EventTicketsPage> {
  late List<int> selectedQuantities;

  @override
  void initState() {
    super.initState();
    selectedQuantities = List.filled(widget.tickets.length, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onSurface,
      appBar: AppBarWidget(
        title: "Event Tickets",
        onBackPressed: () => context.pop(true),
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: widget.tickets.length,
              itemBuilder: (BuildContext context, int index) {
                final ticket = widget.tickets[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(2, 2),
                          blurRadius: 5,
                        ),
                        BoxShadow(
                          color: context.colors.primaryContainer,
                          offset: Offset(-2, -2),
                          blurRadius: 5,
                        ),
                      ],
                      color: context.colors.onSurface,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ticket.type,
                                  style: context.textTheme.titleLarge!.copyWith(
                                    color: context.colors.onSecondaryContainer,
                                    fontSize: 17,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "${ticket.price.toString()} \$",
                                      style: context.textTheme.titleLarge!
                                          .copyWith(
                                            color: context.colors.onSecondary,
                                            fontSize: 15,
                                          ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      "${ticket.quantity.toString()} avaliable",
                                      style: context.textTheme.bodyLarge!
                                          .copyWith(
                                            color:
                                                context
                                                    .colors
                                                    .onSecondaryContainer,
                                            fontSize: 15,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                color: context.colors.onSecondary,
                                onPressed: () {
                                  setState(() {
                                    if (selectedQuantities[index] > 0) {
                                      selectedQuantities[index]--;
                                    }
                                  });
                                },
                              ),
                              Text(
                                selectedQuantities[index].toString(),
                                style: context.textTheme.titleMedium?.copyWith(
                                  color: context.colors.onSecondaryContainer,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add),
                                color: context.colors.onSecondary,
                                onPressed: () {
                                  setState(() {
                                    if (selectedQuantities[index] <
                                        ticket.quantity) {
                                      selectedQuantities[index]++;
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              final selectedTickets = <Map<String, dynamic>>[];
              for (int i = 0; i < widget.tickets.length; i++) {
                if (selectedQuantities[i] > 0) {
                  selectedTickets.add({
                    "ticket_id": widget.tickets[i].id,
                    "ticket_type": widget.tickets[i].type,
                    "quantity": selectedQuantities[i],
                    "each_price": widget.tickets[i].price,
                  });
                }
              }
              context.push(
                TicketDetailsPage(
                  event: widget.event,
                  selectedTickets: selectedTickets,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            child: Text(
              'Buy Tickets',
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colors.onPrimary,
              ),
            ),
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}
