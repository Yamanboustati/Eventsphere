import 'package:equatable/equatable.dart';

class Orders extends Equatable {
  final String id;
  final String serviceName;
  final List<String> productsName;
  final double cost;
  final String phoneNumber;
  final String? photo;

  const Orders({
    required this.id,
    required this.productsName,
    required this.serviceName,
    required this.cost,
    required this.phoneNumber,
    required this.photo,
  });

  @override
  List<Object?> get props => [
    id,
    serviceName,
    productsName,
    cost,
    phoneNumber,
    photo,
  ];
}
