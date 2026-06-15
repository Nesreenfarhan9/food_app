class SignUpRequestBody {
  final String name;
  final String email;
  final String phone;
  final String password;

  SignUpRequestBody({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });
  factory SignUpRequestBody.fromJson(Map<String, dynamic> json) {
    return SignUpRequestBody(
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      password: json['passwprd'] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'phone': phone, 'password': password};
  }
}
