import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/util/app_context.dart';
import '../../../../core/constants/res.dart';
import '../../../event_details/presentation/pages/event_details_page.dart';
import '../../../my_events/domain/entities/event.dart';

class EventCardWidget extends StatelessWidget {
  final Event event;

  const EventCardWidget({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      child: InkWell(
        onTap:
            () => context.push(EventDetailsPage(eventId: int.parse(event.id))),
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
                          width: double.infinity,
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
                            width: double.infinity,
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: context.colors.onTertiary,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${DateFormat.yMMMEd().format(event.startDatetime)} - ${DateFormat.jm().format(event.startDatetime)}',
                        style: context.textTheme.titleSmall?.copyWith(
                          color: context.colors.onTertiary,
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
  }
}
