class LoginModel {
  const LoginModel({required this.email, required this.password});

  final String email;
  final String password;

  String get normalizedEmail => email.trim();

  bool get hasRequiredFields =>
      normalizedEmail.isNotEmpty && password.isNotEmpty;
}
