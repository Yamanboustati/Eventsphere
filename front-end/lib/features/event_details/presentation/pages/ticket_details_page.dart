import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../my_events/domain/entities/event.dart';
import '../../domain/entities/ticket.dart';
import '../widgets/info_row_widget.dart';

class TicketDetailsPage extends StatelessWidget {
  final Event event;
  final Ticket ticket;
  const TicketDetailsPage({
    super.key,
    required this.event,
    required this.ticket,
  });

  @override
  Widget build(BuildContext context) {
    final double serviceFee = 9.00;
    final double tax = 1.00;
    final double total = ticket.price + serviceFee + tax;

    return Scaffold(
      backgroundColor: context.colors.onSurface,
      appBar: AppBarWidget(
        title: 'tickets.ticketDetails'.tr(),
        onBackPressed: () => context.pop(true),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Summary Card
            Card(
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  if (event.photo != null)
                    Image.network(
                      event.photo!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withAlpha(179),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          event.title,
                          style: context.textTheme.titleLarge!.copyWith(
                            color: context.colors.onTertiary,
                          ),
                        ),
                        Text(
                          DateFormat(
                            'yyyy-M-d \'at\' HH:mm',
                          ).format(event.startDatetime),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.onTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: -50,
                    top: 50,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: context.colors.onSurface,
                    ),
                  ),
                  Positioned(
                    left: 325,
                    top: 50,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: context.colors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Details Section
            Container(
              decoration: BoxDecoration(
                color: context.colors.tertiary,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: context.colors.primaryContainer.withAlpha(77),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    InfoRowWidget(
                      icon: Icons.calendar_today_rounded,
                      text: DateFormat(
                        'yyyy-M-d \'at\' HH:mm',
                      ).format(event.startDatetime),
                    ),
                    InfoRowWidget(
                      icon: Icons.person_rounded,
                      text: "${event.ownerFirstName} ${event.ownerLastName}",
                    ),
                    Divider(height: 48, color: context.colors.onSecondary),
                    Text(
                      'tickets.price'.tr(),
                      style: context.textTheme.headlineMedium?.copyWith(
                        color: context.colors.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildPriceRow(
                      context,
                      'tickets.ticketPrice'.tr(),
                      ticket.price,
                    ),
                    _buildPriceRow(
                      context,
                      'tickets.serviceFee'.tr(),
                      serviceFee,
                    ),
                    _buildPriceRow(context, 'tickets.tax'.tr(), tax),
                    Divider(height: 48, color: context.colors.onSecondary),
                    _buildPriceRow(
                      context,
                      'tickets.total'.tr(),
                      total,
                      isTotal: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 15,
                ),
              ),
              child: Text(
                'Buy Ticket',
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colors.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    double amount, {
    bool isTotal = false,
  }) {
    final style =
        isTotal
            ? context.textTheme.headlineSmall?.copyWith(
              color: context.colors.onSecondaryContainer,
              fontWeight: FontWeight.bold,
            )
            : context.textTheme.bodyLarge?.copyWith(
              color: context.colors.onSecondaryContainer.withAlpha(204),
            );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('\$${amount.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
