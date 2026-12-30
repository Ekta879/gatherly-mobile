import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/models/login_model.dart';

void main() {
  test('normalizes email whitespace before checking required fields', () {
    const credentials = LoginModel(
      email: '  alex@example.com  ',
      password: 'password123',
    );

    expect(credentials.normalizedEmail, 'alex@example.com');
    expect(credentials.hasRequiredFields, isTrue);
  });

  test('rejects whitespace-only email and empty password', () {
    expect(
      const LoginModel(email: '  ', password: 'password123').hasRequiredFields,
      isFalse,
    );
    expect(
      const LoginModel(
        email: 'alex@example.com',
        password: '',
      ).hasRequiredFields,
      isFalse,
    );
  });
}
