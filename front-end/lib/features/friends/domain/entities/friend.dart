import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class Friend extends Equatable {
  final int id;
  final String name;
  final String? email;
  String profilePhoto;

  Friend({
    required this.id,
    required this.name,
    required this.email,
    required this.profilePhoto,
  });

  @override
  List<Object?> get props => [id, name, email, profilePhoto];
}
