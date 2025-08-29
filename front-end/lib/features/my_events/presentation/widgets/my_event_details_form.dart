import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/event.dart';

class MyEventDetailsForm extends StatelessWidget {
  final Event event;
  final Function(String eventId, String type) onMyOrdersPressed;
  final Function(String eventId) onDeletePressed;

  const MyEventDetailsForm({
    super.key,
    required this.event,
    required this.onMyOrdersPressed,
    required this.onDeletePressed,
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
          SizedBox(
            height: 50,
            width: 200,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: ElevatedButton(
                onPressed: () => onMyOrdersPressed(event.id, event.type),
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.colors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  "My Orders",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colors.onPrimary,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            height: 50,
            width: 200,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: ElevatedButton(
                onPressed: () => onDeletePressed(event.id),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    context.colors.error,
                  ),
                ),
                child: Text(
                  "Delete Event",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colors.onError,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 23),
        ],
      ),
    );
  }
}
