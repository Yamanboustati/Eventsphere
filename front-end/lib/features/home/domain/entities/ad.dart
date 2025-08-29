import 'package:equatable/equatable.dart';

class Ad extends Equatable {
  final int id;
  final String title;
  final String description;
  final String? image;
  final int advertisableId;
  final String advertisableType;

  const Ad({
    required this.id,
    required this.title,
    required this.description,
    this.image,
    required this.advertisableId,
    required this.advertisableType,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    image,
    advertisableId,
    advertisableType,
  ];
}
