import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/usecases/event_analytics_public.dart';
import '../bloc/my_event_details_bloc.dart';
import '../bloc/my_event_details_event.dart';
import '../bloc/my_event_details_state.dart';

class EventAnalyticsPublicPage extends StatefulWidget {
  final int eventId;

  const EventAnalyticsPublicPage({super.key, required this.eventId});

  @override
  State<EventAnalyticsPublicPage> createState() =>
      _EventAnalyticsPublicPageState();
}

class _EventAnalyticsPublicPageState extends State<EventAnalyticsPublicPage> {
  @override
  void initState() {
    super.initState();
    context.read<MyEventDetailsBloc>().add(
      GetEventAnalyticsPublic(EventAnalyticsParams(eventId: widget.eventId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Event Analytics",
        onBackPressed: () => context.pop(true),
      ),
      body: BlocBuilder<MyEventDetailsBloc, MyEventDetailsState>(
        builder: (context, state) {
          if (state is MyEventDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is EventAnalyticsPublicLoaded) {
            return _buildAnalyticsContent(
              title: state.analytics.title,
              totalTicketsSold: state.analytics.totalTicketsSold,
              totalRevenue: state.analytics.totalRevenue,
              totalCheckins: state.analytics.totalCheckins,
              remainingCapacity: state.analytics.remainingCapacity,
              attendanceRate: state.analytics.attendanceRate,
              type: state.analytics.type,
            );
          } else if (state is MyEventDetailsError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildAnalyticsContent({
    required String title,
    required String type,
    required int totalTicketsSold,
    required int totalRevenue,
    required int totalCheckins,
    required String attendanceRate,
    required int remainingCapacity,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textTheme.titleLarge!.copyWith(
              color: context.colors.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "$type Event",
              style: TextStyle(color: context.colors.onPrimary),
            ),
          ),
          const SizedBox(height: 16),
          // Total Invitations
          _statCard(
            icon: Icons.confirmation_num,
            label: "Total Tickets Sold",
            value: "$totalTicketsSold",
            color: Colors.blue,
          ),
          _statCard(
            icon: Icons.attach_money,
            label: "Total Revenue",
            value: "$totalRevenue",
            color: Colors.green,
          ),
          _statCard(
            icon: Icons.people_alt_outlined,
            label: "Total Check-ins",
            value: "$totalCheckins",
            color: Colors.purple,
          ),
          _statCard(
            icon: Icons.pie_chart_outline,
            label: "Attendance Rate",
            value: attendanceRate,
            color: Colors.indigo,
          ),
          _statCard(
            icon: Icons.cancel_outlined,
            label: "Remaining Capacity",
            value: "$remainingCapacity",
            color: Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      color: context.colors.onSurface,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withAlpha(25),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
