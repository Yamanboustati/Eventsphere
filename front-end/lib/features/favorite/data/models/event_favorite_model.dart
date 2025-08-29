import '../../../../core/config/app_config.dart';

import '../../domain/entities/event_favorite.dart';

class EventFavoriteModel extends EventFavorite {
  const EventFavoriteModel({
    required super.id,
    required super.title,
    required super.startDatetime,
    super.imageUrl,
  });

  factory EventFavoriteModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['banner_image'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return EventFavoriteModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      startDatetime:
          DateTime.tryParse(json['start_datetime'] ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      imageUrl: fullPhotoUrl,
    );
  }
}
