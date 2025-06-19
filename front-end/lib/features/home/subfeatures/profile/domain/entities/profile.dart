class Profile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final double? latitude;
  final double? longitude;

  Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.latitude,
    this.longitude,
  });
}
