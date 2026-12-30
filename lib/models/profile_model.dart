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

  String get initial {
    final trimmedName = name.trim();
    return trimmedName.isEmpty ? '?' : trimmedName[0].toUpperCase();
  }

  ProfileModel copyWith({
    String? name,
    String? phone,
    String? email,
    int? upcoming,
    int? events,
    String? points,
  }) {
    return ProfileModel(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      upcoming: upcoming ?? this.upcoming,
      events: events ?? this.events,
      points: points ?? this.points,
    );
  }
}


