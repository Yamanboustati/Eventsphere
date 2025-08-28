import '../../../../core/config/app_config.dart';
import '../../domain/entities/service.dart';

class ServiceModel extends Service {
  const ServiceModel({
    required super.id,
    required super.name,
    super.description,
    super.latitude,
    super.longitude,
    super.photo,
    required super.categoryId,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['photo'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return ServiceModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      description: json['description'],
      latitude: double.tryParse(json['latitude']?.toString() ?? ''),
      longitude: double.tryParse(json['longitude']?.toString() ?? ''),
      photo: fullPhotoUrl,
      categoryId: json['category_id'].toString(),
    );
  }
}
