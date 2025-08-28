import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import 'event_category_selection_page.dart';
import 'venue_service_page.dart';

class VenueSelectionPage extends StatelessWidget {
  final String type;

  const VenueSelectionPage({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: "Create Event",
        onBackPressed: () => context.pop(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Spacer(),
            Text(
              "Which option would you prefer?",
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
                fontSize: 25,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Do you have a venue for the event or do you want to use the venue service?",
              style: context.textTheme.headlineSmall!.copyWith(fontSize: 17),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                shadowColor: context.colors.primaryContainer,
                minimumSize: Size(double.infinity, 70),
                elevation: 5,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                context.push(
                  EventCategorySelectionPage(
                    type: type,
                    isVenueSelected: false,
                  ),
                );
              },
              child: Text(
                "yes, I have a venue",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.onSurface,
                foregroundColor: context.colors.onSecondaryContainer,
                shadowColor: context.colors.primaryContainer,
                minimumSize: Size(double.infinity, 70),
                elevation: 5,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: context.colors.primaryContainer),
                ),
              ),
              onPressed: () async {
                final result = await context.push(VenueServicePage(type: type));
                if (result == true) {
                  context.read<CreateEventBloc>().add(ResetCreateEvent());
                }
              },
              child: Text(
                "No, I want this service",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
