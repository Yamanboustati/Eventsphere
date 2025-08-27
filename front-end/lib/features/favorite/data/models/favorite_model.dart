import '../../domain/entities/favorite_entity.dart';
import 'event_favorite_model.dart';
import 'service_favorite_model.dart';

class FavoriteModel extends FavoriteEntity {
  const FavoriteModel({
    required super.favoriteId,
    required super.type,
    required super.item,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json, String type) {
    try {
      // إذا الـ API أرجع favoritable_type
      if (json.containsKey('favoritable_type') &&
          json['favoritable_type'] != null) {
        final String favoritableType = json['favoritable_type'] ?? '';
        final Map<String, dynamic> favoritableJson =
            (json['favoritable'] ?? {}) as Map<String, dynamic>;

        if (favoritableType.contains('Event')) {
          return FavoriteModel(
            favoriteId: json['id'] ?? 0,
            type: 'event',
            item: EventFavoriteModel.fromJson(favoritableJson),
          );
        } else if (favoritableType.contains('Service')) {
          return FavoriteModel(
            favoriteId: json['id'] ?? 0,
            type: 'service',
            item: ServiceFavoriteModel.fromJson(favoritableJson),
          );
        } else {
          throw FormatException('Unknown favoritable type: $favoritableType');
        }
      }

      // إذا كانت البيانات القادمة هي نفسها الـ Event أو الـ Service
      if (type == 'event') {
        return FavoriteModel(
          favoriteId: json['id'] ?? 0,
          type: 'event',
          item: EventFavoriteModel.fromJson(json),
        );
      } else if (type == 'service') {
        return FavoriteModel(
          favoriteId: json['id'] ?? 0,
          type: 'service',
          item: ServiceFavoriteModel.fromJson(json),
        );
      }

      throw FormatException('Unable to determine favorite type from JSON.');
    } catch (e) {
      print('Error parsing favorite JSON: $e');
      print('JSON data: $json');
      print('Type: $type');
      rethrow;
    }
  }
}
