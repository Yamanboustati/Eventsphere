import 'package:equatable/equatable.dart';

class Service extends Equatable {
  final String id;
  final String name;
  final String? description;
  final double? latitude;
  final double? longitude;
  final String? photo;
  final String categoryId;

  const Service({
    required this.id,
    required this.name,
    required this.categoryId,
    this.description,
    this.latitude,
    this.longitude,
    this.photo,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    categoryId,
    description,
    latitude,
    longitude,
    photo,
  ];
}
