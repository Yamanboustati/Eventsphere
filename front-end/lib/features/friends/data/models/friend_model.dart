import '../../../../core/config/app_config.dart';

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

    final String? photoPath = json['profile_photo'];
    final String fullPhotoUrl =
        (photoPath != null && photoPath.isNotEmpty)
            ? photoPath.startsWith('http')
                ? photoPath
                : '${AppConfig.baseUrl}/storage/$photoPath'
            : '';

    return FriendModel(
      id: json['id'],
      name: name,
      email: json['email'],
      profilePhoto: fullPhotoUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email};
  }
}
