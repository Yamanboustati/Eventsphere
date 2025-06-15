class Profile {
  final String id;
  final String firstname;
  final String lastname;
  final String email;
  final String phone;
  final String? photo;
  final double? latitude;
  final double? longitude;

  Profile({
    required this.id,
    required this.email,
    required this.firstname,
    required this.lastname,
    required this.phone,
    this.photo,
    this.latitude,
    this.longitude,
  });
}
