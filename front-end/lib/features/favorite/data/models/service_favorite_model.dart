import '../../domain/entities/service_favorite_entity.dart';

class ServiceFavoriteModel extends ServiceFavoriteEntity {
  const ServiceFavoriteModel({
    required super.id,
    required super.title,
    super.imageUrl,
    super.price,
  });

  factory ServiceFavoriteModel.fromJson(Map<String, dynamic> json) {
    return ServiceFavoriteModel(
      id: json['id'] ?? 0,
      // لو API رجع name أو title
      title: json['name'] ?? json['title'] ?? '',
      // لو API رجع image أو bannerimage
      imageUrl: json['image'] ?? json['banner_image'] ?? json['bannerimage'],
      price: json['price']?.toString(),
    );
  }
}
