import 'package:equatable/equatable.dart';

class Event extends Equatable {
  final String id;
  final String title;
  final DateTime startDatetime;
  final DateTime endDatetime;
  final String ownerFirstName;
  final String ownerLastName;
  final String type;
  final double? latitude;
  final double? longitude;
  final String? photo;
  final String? description;

  const Event({
    required this.id,
    required this.title,
    required this.startDatetime,
    required this.endDatetime,
    required this.ownerFirstName,
    required this.ownerLastName,
    required this.type,
    this.latitude,
    this.longitude,
    this.photo,
    this.description,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    startDatetime,
    endDatetime,
    ownerFirstName,
    ownerLastName,
    type,
    latitude,
    longitude,
    photo,
    description,
  ];
}
