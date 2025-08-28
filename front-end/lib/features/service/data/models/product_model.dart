import '../../../../core/config/app_config.dart';
import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.serviceId,
    required super.description,
    required super.name,
    required super.price,
    required super.photo,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final String? photoPath = json['photo'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return ProductModel(
      id: json['id'].toString(),
      serviceId: json['service_id'].toString(),
      name: json['name'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0,
      photo: fullPhotoUrl,
      description: json['description'] as String?,
    );
  }
}
