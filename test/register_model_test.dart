import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/models/register_model.dart';

void main() {
  test('normalizes name and email for required-field validation', () {
    const registration = RegisterModel(
      name: '  Alex Gatherly  ',
      email: '  alex@example.com  ',
      password: 'password123',
      confirmPassword: 'password123',
    );

    expect(registration.normalizedName, 'Alex Gatherly');
    expect(registration.normalizedEmail, 'alex@example.com');
    expect(registration.hasRequiredFields, isTrue);
  });

  test('rejects whitespace-only name or email', () {
    const values = {
      'name': RegisterModel(
        name: ' ',
        email: 'alex@example.com',
        password: 'password123',
        confirmPassword: 'password123',
      ),
      'email': RegisterModel(
        name: 'Alex',
        email: ' ',
        password: 'password123',
        confirmPassword: 'password123',
      ),
    };

    for (final registration in values.values) {
      expect(registration.hasRequiredFields, isFalse);
    }
  });
}
