import '../../../../core/config/app_config.dart';
import '../../domain/entities/orders.dart';

class OrdersModel extends Orders {
  const OrdersModel({
    required super.id,
    required super.serviceName,
    required super.productsName,
    required super.cost,
    required super.phoneNumber,
    required super.photo,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    final service = json['service'];
    final products = json['products'] as List<dynamic>;
    final String? photoPath = service['photo'];
    final String? fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : null;

    return OrdersModel(
      id: json['id'].toString(),
      serviceName: service != null ? service['name'] ?? '' : '',
      productsName:
          products.map((p) => (p['product']['name'] ?? '').toString()).toList(),
      cost: double.tryParse(json['cost'].toString()) ?? 0,
      phoneNumber:
          json['owner'] != null ? json['owner']['phone_number'] ?? '' : '',
      photo: fullPhotoUrl,
    );
  }
}
