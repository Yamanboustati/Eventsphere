import '../../../../core/config/app_config.dart';
import '../../domain/entities/ad.dart';

class AdModel extends Ad {
  const AdModel({
    required super.id,
    required super.title,
    required super.description,
    super.image,
    required super.advertisableId,
    required super.advertisableType,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['banner_image'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return AdModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      image: fullPhotoUrl,
      advertisableId: json['advertisable_id'],
      advertisableType: json['advertisable_type'],
    );
  }
}
