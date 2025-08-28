import '../../../../core/config/app_config.dart';
import '../../../my_events/data/models/event_model.dart';
import '../../domain/entities/booking.dart';
import 'booking_ticket_model.dart';

class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.status,
    super.qrCodeUrl,
    required super.event,
    required super.bookingTickets,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['qr_code'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return BookingModel(
      id: json['id'],
      status: json['status'],
      qrCodeUrl: fullPhotoUrl,
      event: json['event'] != null ? EventModel.fromJson(json['event']) : null,
      bookingTickets:
          (json['booking_tickets'] as List<dynamic>?)
              ?.map(
                (item) =>
                    BookingTicketModel.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }
}
