import '../../domain/entities/event_favorite_entity.dart';

class EventFavoriteModel extends EventFavoriteEntity {
  const EventFavoriteModel({
    required super.id,
    required super.title,
    required super.startDatetime,
    super.imageUrl,
    super.price,
  });

  factory EventFavoriteModel.fromJson(Map<String, dynamic> json) {
    String? price;

    // التحقق من وجود التذاكر وأخذ أول سعر متاح
    if (json['tickets'] != null &&
        json['tickets'] is List &&
        (json['tickets'] as List).isNotEmpty) {
      final firstTicket = (json['tickets'] as List).first;
      if (firstTicket is Map && firstTicket['price'] != null) {
        price = firstTicket['price'].toString();
      }
    }

    return EventFavoriteModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      // في الـ API كان الحقل startdatetime بدون شرطة سفلية
      startDatetime:
          DateTime.tryParse(
            json['start_datetime'] ?? json['startdatetime'] ?? '',
          ) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      // في الـ API كان الحقل bannerimage بدون شرطة سفلية
      imageUrl: json['banner_image'] ?? json['bannerimage'],
      price: price,
    );
  }
}
