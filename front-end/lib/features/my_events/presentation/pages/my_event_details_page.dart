import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../create_event/presentation/pages/create_tickets_page.dart';
import '../../../create_event/presentation/pages/invitation_page.dart';
import '../../domain/usecases/delete_event.dart';
import '../../domain/usecases/get_one_of_my_events.dart';
import '../bloc/my_event_details_bloc.dart';
import '../bloc/my_event_details_event.dart';
import '../bloc/my_event_details_state.dart';
import '../widgets/my_event_details_form.dart';
import 'edit_event_page.dart';
import 'event_analytics_private_page.dart';
import 'event_analytics_public_page.dart';
import 'my_orders_page.dart';
import 'qr_scanner_page.dart';

class MyEventDetailsPage extends StatefulWidget {
  final int eventId;

  const MyEventDetailsPage({super.key, required this.eventId});

  @override
  State<MyEventDetailsPage> createState() => _MyEventDetailsPageState();
}

class _MyEventDetailsPageState extends State<MyEventDetailsPage> {
  @override
  void initState() {
    super.initState();
    _loadMyEvent();
  }

  void _loadMyEvent() {
    context.read<MyEventDetailsBloc>().add(
      GetMyEventEvent(params: GetOneOfMyEventsParams(eventId: widget.eventId)),
    );
  }

  Future<void> _navigateToEditMyEvent(int eventId) async {
    final result = await context.push(EditEventPage(eventId: eventId));

    if (result == true) {
      _loadMyEvent();
    }
  }

  Future<void> _navigateToScanQrCodePage(String eventId) async {
    final result = await context.push(
      QrScannerPage(eventId: int.tryParse(eventId)!),
    );

    if (result == true) {
      _loadMyEvent();
    }
  }

  void _navigateToMyOrders(String eventId, String type) {
    context.push(MyOrdersPage(eventId: eventId, type: type));
  }

  void _navigateToMyTicketsOrMyInvitations(String eventId, String type) {
    if (type == "public") {
      context.push(CreateTicketsPage(eventId: int.tryParse(eventId)!));
    } else if (type == "private") {
      context.push(InvitationPage(eventId: int.tryParse(eventId)!));
    }
  }

  void _deleteProduct(String eventId) {
    final params = DeleteEventParams(eventId: eventId);
    context.read<MyEventDetailsBloc>().add(DeleteMyEventEvent(params: params));
  }

  Future<void> _navigateToEventAnalyticsPage(
    String eventId,
    String type,
  ) async {
    late bool result = true;
    if (type == "public") {
      result = await context.push(
        EventAnalyticsPublicPage(eventId: int.tryParse(eventId)!),
      );
    } else if (type == "private") {
      result = await context.push(
        EventAnalyticsPrivatePage(eventId: int.tryParse(eventId)!),
      );
    }
    if (result == true) {
      _loadMyEvent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "My Event Details:",
        onBackPressed: () => context.pop(true),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(
              Icons.qr_code,
              color: context.colors.onSecondaryContainer,
            ),
            onPressed:
                () => _navigateToScanQrCodePage(widget.eventId.toString()),
          ),
          IconButton(
            padding: const EdgeInsets.only(right: 12.0, bottom: 12),
            icon: Icon(Icons.edit, color: context.colors.onSecondaryContainer),
            onPressed: () => _navigateToEditMyEvent(widget.eventId),
          ),
        ],
      ),
      body: BlocConsumer<MyEventDetailsBloc, MyEventDetailsState>(
        listener: (context, state) {
          if (state is MyEventDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('The Event has been removed!')),
            );
            context.pop(true);
          } else if (state is MyEventDetailsError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is MyEventDetailsInitial ||
              state is MyEventDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyEventDetailsLoaded) {
            return MyEventDetailsForm(
              event: state.event,
              onMyOrdersPressed: _navigateToMyOrders,
              onDeletePressed: _deleteProduct,
              onTicketOrInvitationPressed: _navigateToMyTicketsOrMyInvitations,
              onEventDetailsPressed: _navigateToEventAnalyticsPage,
            );
          } else if (state is MyEventDetailsError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("No event information available"));
        },
      ),
    );
  }
}
