import '../../domain/entities/favorite.dart';
import 'event_favorite_model.dart';
import 'service_favorite_model.dart';

class FavoriteModel extends Favorite {
  const FavoriteModel({
    required super.favoriteId,
    required super.type,
    required super.item,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json, String type) {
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
  }
}
