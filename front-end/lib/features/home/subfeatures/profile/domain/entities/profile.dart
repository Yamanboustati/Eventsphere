class Profile {
  final String id;
  final String name;
  final String email;
  final String phone;

  const Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    double? longitude,
    double? latitude,
  });

  get latitude => null;

  get longitude => null;
}
