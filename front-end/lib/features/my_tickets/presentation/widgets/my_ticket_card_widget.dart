import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../domain/entities/booking.dart';
import '../pages/my_ticket_details_page.dart';

class MyTicketCardWidget extends StatelessWidget {
  final Booking booking;
  const MyTicketCardWidget({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final imageUrl = booking.event!.photo;

    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            context.push(MyTicketDetailsPage(booking: booking));
          },
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            clipBehavior: Clip.antiAlias,
            color: context.colors.tertiary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                imageUrl != null && imageUrl.isNotEmpty
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        imageUrl,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.colors.tertiary,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(30),
                              child: Image.asset(
                                color: context.colors.primaryContainer,
                                Res.logo(context),
                                width: double.infinity,
                                height: 120,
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
                        padding: EdgeInsets.all(30),
                        child: Image.asset(
                          color: context.colors.primaryContainer,
                          Res.logo(context),
                          width: double.infinity,
                          height: 120,
                          fit: BoxFit.contain,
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
                        horizontal: 40,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            booking.event!.title,
                            style: context.textTheme.headlineSmall?.copyWith(
                              color: context.colors.onTertiary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat.yMMMEd().format(
                              booking.event!.startDatetime,
                            ),
                            style: context.textTheme.bodyMedium?.copyWith(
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
        ),
        Positioned(
          left: -60,
          top: 40,
          child: CircleAvatar(
            radius: 60,
            backgroundColor: context.colors.onSurface,
          ),
        ),
        Positioned(
          right: -60,
          top: 40,
          child: CircleAvatar(
            radius: 60,
            backgroundColor: context.colors.onSurface,
          ),
        ),
      ],
    );
  }
}
