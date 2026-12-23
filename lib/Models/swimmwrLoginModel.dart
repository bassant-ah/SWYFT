class Swimmwrloginmodel {
  final String email;
  final String password;
  Swimmwrloginmodel({required this.email, required this.password});
  factory Swimmwrloginmodel.fromjson(Map<String, dynamic> jsondata) {
    return Swimmwrloginmodel(
      email: jsondata["email"],
      password: jsondata["password"],
    );
  }
}
