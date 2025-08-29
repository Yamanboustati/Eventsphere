import 'favoritable.dart';

class EventFavorite extends Favoritable {
  final DateTime startDatetime;

  const EventFavorite({
    required super.id,
    required super.title,
    required this.startDatetime,
    super.imageUrl,
  });

  @override
  List<Object?> get props => [super.props, startDatetime];
}
