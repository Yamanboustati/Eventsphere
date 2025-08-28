import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/util/app_context.dart';
import '../../../my_events/domain/entities/event.dart';
import 'info_row_widget.dart';

class TicketPriceDetails extends StatelessWidget {
  final List<Map<String, dynamic>> selectedTickets;
  final Event event;

  const TicketPriceDetails({
    super.key,
    required this.selectedTickets,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    final totalPrice = selectedTickets.fold<num>(0, (sum, ticket) {
      return sum + (ticket["each_price"] * ticket["quantity"] ?? 0);
    });

    return Container(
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
          crossAxisAlignment: CrossAxisAlignment.start,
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
            const Divider(height: 48, color: Colors.grey),
            Text(
              "Price Details:",
              style: context.textTheme.headlineMedium?.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            ..._buildTicketRows(context),
            const Divider(height: 48, color: Colors.grey),
            _buildTotalRow(context, totalPrice.toString()),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTicketRows(BuildContext context) {
    return selectedTickets
        .map(
          (ticket) => _buildPriceRow(
            context,
            ticket["ticket_type"],
            ticket["quantity"].toString(),
            ticket["each_price"].toString(),
          ),
        )
        .toList();
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    String amount,
    String price,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$amount $label",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.onSecondaryContainer.withAlpha(204),
            ),
          ),
          Text(
            '\$$price',
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.onSecondaryContainer.withAlpha(204),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(BuildContext context, String totalPrice) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Total",
            style: context.textTheme.headlineSmall?.copyWith(
              color: context.colors.onSecondaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '\$$totalPrice',
            style: context.textTheme.headlineSmall?.copyWith(
              color: context.colors.onSecondaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class BuyTicketButton extends StatelessWidget {
  final VoidCallback onPressed;

  const BuyTicketButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      ),
      child: Text(
        'Buy Tickets',
        style: context.textTheme.titleMedium?.copyWith(
          color: context.colors.onPrimary,
        ),
      ),
    );
  }
}
