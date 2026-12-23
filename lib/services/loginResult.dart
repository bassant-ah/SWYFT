class LoginResult {
  final bool success;
  final int statusCode;
  final String? message;
  final Map<String, dynamic>? data;

  LoginResult({
    required this.success,
    required this.statusCode,
    this.message,
    this.data,
  });
}
