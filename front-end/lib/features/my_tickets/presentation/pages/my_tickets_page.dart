import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/components/message_display_widget.dart';
import '../bloc/my_tickets_bloc/my_tickets_bloc.dart';
import '../bloc/my_tickets_bloc/my_tickets_event.dart';
import '../bloc/my_tickets_bloc/my_tickets_state.dart';
import '../widgets/my_ticket_card_widget.dart';
import '../widgets/ticket_loading_widget.dart';

class MyTicketsPage extends StatefulWidget {
  const MyTicketsPage({super.key});

  @override
  State<MyTicketsPage> createState() => _MyTicketsPageState();
}

class _MyTicketsPageState extends State<MyTicketsPage> {
  @override
  void initState() {
    super.initState();
    context.read<MyTicketsBloc>().add(FetchMyTickets());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyTicketsBloc, MyTicketsState>(
      builder: (context, state) {
        if (state is MyTicketsLoading || state is MyTicketsInitial) {
          return const TicketLoadingWidget();
        }
        if (state is MyTicketsError) {
          return MessageDisplayWidget(
            message: state.message,
            onRetry: () => context.read<MyTicketsBloc>().add(FetchMyTickets()),
            title: 'Tickets',
          );
        }
        if (state is MyTicketsLoaded) {
          if (state.bookings.isEmpty) {
            return EmptyListView(name: "Tickets");
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.bookings.length,
            itemBuilder: (context, index) {
              return MyTicketCardWidget(booking: state.bookings[index]);
            },
          );
        }
        return EmptyListView(name: "Tickets");
      },
    );
  }
}
