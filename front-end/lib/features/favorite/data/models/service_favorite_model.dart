import '../../../../core/config/app_config.dart';

import '../../domain/entities/service_favorite.dart';

class ServiceFavoriteModel extends ServiceFavorite {
  const ServiceFavoriteModel({
    required super.id,
    required super.title,
    super.imageUrl,
  });

  factory ServiceFavoriteModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['photo'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return ServiceFavoriteModel(
      id: json['id'] ?? 0,
      title: json['name'] ?? '',
      imageUrl: fullPhotoUrl,
    );
  }
}
