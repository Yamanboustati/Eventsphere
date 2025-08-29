import 'package:equatable/equatable.dart';

abstract class Favoritable extends Equatable {
  final int id;
  final String title;
  final String? imageUrl;

  const Favoritable({
    required this.id,
    required this.title,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, title, imageUrl];
}
