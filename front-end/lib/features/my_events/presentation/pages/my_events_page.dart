import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_list_view.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/my_events_bloc.dart';
import '../bloc/my_events_event.dart';
import '../bloc/my_events_state.dart';
import '../widgets/my_events_form.dart';
import 'my_event_details_page.dart';

class MyEventsPage extends StatefulWidget {
  const MyEventsPage({super.key});

  @override
  State<MyEventsPage> createState() => _MyEventsPageState();
}

class _MyEventsPageState extends State<MyEventsPage> {
  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  void _loadEvents() {
    context.read<MyEventsBloc>().add(GetMyEventsEvent());
  }

  Future<void> _navigateToMyEventDetailsPage(int eventId) async {
    final result = await context.push(MyEventDetailsPage(eventId: eventId));

    if (result == true) {
      _loadEvents();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyEventsBloc, MyEventsState>(
      builder: (context, state) {
        if (state is MyEventsInitial || state is MyEventsLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is MyEventsLoaded) {
          return state.events.isEmpty
              ? const EmptyListView(name: "Events")
              : MyEventsForm(
                events: state.events,
                onEventTap: _navigateToMyEventDetailsPage,
              );
        } else if (state is MyEventsError) {
          return Center(child: Text(state.message));
        }
        return const EmptyListView(name: "Events");
      },
    );
  }
}
