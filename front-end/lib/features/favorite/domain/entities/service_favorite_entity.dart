import 'favoritable.dart';

class ServiceFavoriteEntity extends Favoritable {
  // Add any service-specific properties here if needed in the future
  const ServiceFavoriteEntity({
    required super.id,
    required super.title,
    super.imageUrl,
    super.price,
  });
}
