import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/event.dart';

class MyEventDetailsForm extends StatelessWidget {
  final Event event;
  final Function(String eventId, String type) onMyOrdersPressed;
  final Function(String eventId) onDeletePressed;
  final Function(String eventId, String type) onTicketOrInvitationPressed;
  final Function(String eventId, String type) onEventDetailsPressed;

  const MyEventDetailsForm({
    super.key,
    required this.event,
    required this.onMyOrdersPressed,
    required this.onDeletePressed,
    required this.onTicketOrInvitationPressed,
    required this.onEventDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 226,
            width: double.infinity,
            decoration: BoxDecoration(color: context.colors.tertiary),
            child:
                event.photo != null && event.photo!.isNotEmpty
                    ? ClipRRect(
                      child: Image.network(
                        event.photo!,
                        height: 193,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              color: context.colors.tertiary,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(50),
                              child: Image.asset(
                                color: context.colors.primaryContainer,
                                Res.logo(context),
                                width: double.infinity,
                                height: 210,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                    : Container(
                      decoration: BoxDecoration(color: context.colors.tertiary),
                      child: Padding(
                        padding: EdgeInsets.all(50),
                        child: Image.asset(
                          color: context.colors.primaryContainer,
                          Res.logo(context),
                          height: 193,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
          ),
          const SizedBox(height: 20),
          Text(
            event.title,
            style: context.textTheme.headlineLarge!.copyWith(fontSize: 25),
          ),
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 45,
                      color: context.colors.primary,
                    ),
                    SizedBox(width: 32),
                    Text(
                      '${DateFormat.yMMMEd().format(event.startDatetime)} - ${DateFormat.jm().format(event.startDatetime)}',
                      style: context.textTheme.headlineSmall,
                    ),
                  ],
                ),
                SizedBox(height: 22),
                Row(
                  children: [
                    Icon(Icons.person, size: 45, color: context.colors.primary),
                    SizedBox(width: 32),
                    Text(
                      "${event.ownerFirstName} ${event.ownerLastName}",
                      style: context.textTheme.headlineSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (event.description != null)
            Padding(
              padding: EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Adout Event:", style: context.textTheme.titleMedium),
                    SizedBox(height: 22),
                    Text(
                      event.description!,
                      style: context.textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 23),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 100,
                width: 80,
                child: ElevatedButton(
                  onPressed: () => onMyOrdersPressed(event.id, event.type),
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(5),
                    backgroundColor: WidgetStateProperty.all(
                      context.colors.onSurface,
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: context.colors.tertiary),
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.real_estate_agent,
                        color: context.colors.onError,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Orders",
                        maxLines: 1,
                        style: context.textTheme.displaySmall!.copyWith(
                          color: context.colors.onError,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                width: 80,
                child: ElevatedButton(
                  onPressed:
                      () => onTicketOrInvitationPressed(event.id, event.type),
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(5),
                    backgroundColor: WidgetStateProperty.all(
                      context.colors.onSurface,
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: context.colors.tertiary),
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.confirmation_num,
                        color: context.colors.onError,
                      ),
                      SizedBox(height: 10),
                      Text(
                        event.type == "private" ? "Invitations" : "Tickets",
                        maxLines: 1,
                        style: context.textTheme.displaySmall!.copyWith(
                          color: context.colors.onError,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                width: 80,
                child: ElevatedButton(
                  onPressed: () => onEventDetailsPressed(event.id, event.type),
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(5),
                    backgroundColor: WidgetStateProperty.all(
                      context.colors.onSurface,
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: context.colors.tertiary),
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.menu, color: context.colors.onError),
                      SizedBox(height: 10),
                      Text(
                        "Details",
                        maxLines: 1,
                        style: context.textTheme.displaySmall!.copyWith(
                          color: context.colors.onError,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                width: 80,
                child: ElevatedButton(
                  onPressed:
                      () => onTicketOrInvitationPressed(event.id, event.type),
                  style: ButtonStyle(
                    elevation: WidgetStateProperty.all(5),
                    backgroundColor: WidgetStateProperty.all(
                      context.colors.onSurface,
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: context.colors.error),
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.delete, color: context.colors.error),
                      SizedBox(height: 10),
                      Text(
                        maxLines: 1,
                        "Delete Event",
                        style: context.textTheme.displaySmall!.copyWith(
                          color: context.colors.error,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
