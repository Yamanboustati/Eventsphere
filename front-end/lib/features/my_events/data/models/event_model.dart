import '../../../../core/config/app_config.dart';
import "../../domain/entities/event.dart";

class EventModel extends Event {
  const EventModel({
    required super.id,
    required super.title,
    required super.startDatetime,
    required super.endDatetime,
    required super.ownerFirstName,
    required super.ownerLastName,
    required super.type,
    super.latitude,
    super.longitude,
    super.photo,
    super.description,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['banner_image'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    final owner = json['owner'];

    return EventModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      startDatetime: DateTime.parse(json['start_datetime']),
      endDatetime: DateTime.parse(json['end_datetime']),
      ownerFirstName: owner?['first_name'] ?? '',
      ownerLastName: owner?['last_name'] ?? '',
      type: json['type'] ?? '',
      latitude: double.tryParse(json['latitude']?.toString() ?? ''),
      longitude: double.tryParse(json['longitude']?.toString() ?? ''),
      photo: fullPhotoUrl,
      description: json['description'],
    );
  }
}
