class RegisterModel {
  const RegisterModel({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  final String name;
  final String email;
  final String password;
  final String confirmPassword;

  String get normalizedName => name.trim();
  String get normalizedEmail => email.trim();

  bool get hasRequiredFields =>
      normalizedName.isNotEmpty &&
      normalizedEmail.isNotEmpty &&
      password.isNotEmpty &&
      confirmPassword.isNotEmpty;

  bool get passwordsMatch => password == confirmPassword;
}
