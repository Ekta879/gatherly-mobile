import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/models/profile_model.dart';

void main() {
  const profile = ProfileModel(
    name: ' Ekta Thapa ',
    phone: '+977 9841302515',
    email: 'ekta@example.com',
    upcoming: 2,
    events: 12,
    points: '1.2K',
  );

  test('initial ignores surrounding whitespace', () {
    expect(profile.initial, 'E');
    expect(profile.copyWith(name: '   ').initial, '?');
  });

  test('copyWith updates selected fields and preserves the rest', () {
    final updated = profile.copyWith(name: 'Alex', points: '2K');

    expect(updated.name, 'Alex');
    expect(updated.points, '2K');
    expect(updated.phone, profile.phone);
    expect(updated.email, profile.email);
    expect(updated.upcoming, profile.upcoming);
    expect(updated.events, profile.events);
  });
}
