import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String serviceId;
  final String name;
  final double price;
  final String? photo;
  final String? description;
  final String? quantity;

  const Product({
    required this.id,
    required this.serviceId,
    required this.name,
    required this.price,
    this.photo,
    this.description,
    this.quantity,
  });

  @override
  List<Object?> get props => [
    id,
    serviceId,
    name,
    price,
    photo,
    description,
    quantity,
  ];
}
