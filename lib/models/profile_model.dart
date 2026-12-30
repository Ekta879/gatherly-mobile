class ProfileModel {
  const ProfileModel({
    required this.name,
    required this.phone,
    required this.email,
    required this.upcoming,
    required this.events,
    required this.points,
  });

  final String name;
  final String phone;
  final String email;
  final int upcoming;
  final int events;
  final String points;

  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();
}