import 'favoritable.dart';

class EventFavoriteEntity extends Favoritable {
  final DateTime startDatetime;

  const EventFavoriteEntity({
    required super.id,
    required super.title,
    required this.startDatetime,
    super.imageUrl,
    super.price,
  });

  @override
  List<Object?> get props => [super.props, startDatetime];
}
