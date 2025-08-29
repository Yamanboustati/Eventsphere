import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/res.dart';
import '../../../../core/util/app_context.dart';
import '../../../event_details/presentation/widgets/info_row_widget.dart';
import '../../domain/entities/booking.dart';

class TicketDetailsForm extends StatelessWidget {
  final Booking booking;
  const TicketDetailsForm({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final qrData = booking.qrCodeUrl ?? booking.id.toString();
    final imageUrl = booking.event!.photo;
    String ownerFirstName = booking.event!.ownerFirstName;
    String ownerLastName = booking.event!.ownerLastName;

    if (booking.event!.ownerFirstName == "" &&
        booking.event!.ownerLastName == "") {
      ownerFirstName = "User";
      ownerLastName = "Name";
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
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
                left: -70,
                top: 32,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: context.colors.onSurface,
                ),
              ),
              Positioned(
                right: -70,
                top: 32,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: context.colors.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              booking.event!.title,
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: InfoRowWidget(
              icon: Icons.calendar_today,
              text: DateFormat(
                'yyyy-M-d \'at\' HH:mm',
              ).format(booking.event!.startDatetime),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: InfoRowWidget(
              icon: Icons.person,
              text: "$ownerFirstName $ownerLastName",
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: InfoRowWidget(icon: Icons.public, text: booking.event!.type),
          ),
          const SizedBox(height: 20),
          Center(
            child: QrImageView(
              data: qrData,
              version: QrVersions.auto,
              size: 250.0,
              backgroundColor: context.colors.onSurface,
              eyeStyle: QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: context.colors.onSecondaryContainer,
              ),
              dataModuleStyle: QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: context.colors.onSecondaryContainer,
              ),
              gapless: false,
            ),
          ),
        ],
      ),
    );
  }
}
