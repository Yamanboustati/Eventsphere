import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/event.dart';

class MyEventsForm extends StatelessWidget {
  final List<Event> events;
  final Function(int eventId) onEventTap;

  const MyEventsForm({
    super.key,
    required this.events,
    required this.onEventTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          child: InkWell(
            onTap: () => onEventTap(int.parse(event.id)),
            child: Stack(
              children: [
                Container(
                  height: 210,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: context.colors.tertiary,
                  ),
                  child:
                      event.photo != null && event.photo!.isNotEmpty
                          ? ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              event.photo!,
                              width: 370,
                              height: 210,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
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
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.colors.tertiary,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(50),
                              child: Image.asset(
                                color: context.colors.primaryContainer,
                                Res.logo(context),
                                width: 370,
                                height: 210,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 200 / 3,
                    decoration: BoxDecoration(
                      color: context.colors.primaryContainer,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: context.textTheme.titleLarge!.copyWith(
                                  color: context.colors.onTertiary,
                                ),
                              ),
                              Text(
                                '${DateFormat.yMMMEd().format(event.startDatetime)} - ${DateFormat.jm().format(event.startDatetime)}',
                                style: context.textTheme.titleSmall!.copyWith(
                                  color: context.colors.onTertiary,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: context.colors.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 3,
                              ),
                              child: Text(
                                event.type,
                                style: context.textTheme.labelSmall!.copyWith(
                                  color: context.colors.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
