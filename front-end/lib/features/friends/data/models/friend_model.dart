import '../../domain/entities/friend.dart';

// ignore: must_be_immutable
class FriendModel extends Friend {
  FriendModel({
    required super.id,
    required super.name,
    required super.email,
    required super.profilePhoto,
  });

  factory FriendModel.fromJson(Map<String, dynamic> json) {
    final name =
        json['name'] ??
        '${json['first_name'] ?? ''} ${json['last_name'] ?? ''}'.trim();

    return FriendModel(
      id: json['id'],
      name: name,
      email: json['email'],
      profilePhoto: json["profile_photo"] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email};
  }
}
