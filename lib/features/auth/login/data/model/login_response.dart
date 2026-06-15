class LoginResponse{
  final String code;
  final String message;
  final LoginData data;

  LoginResponse({
    required this.code,
    required this.message,
    required this.data,
  });
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      code: json['code'] as String,
      message: json['message'] as String,
      data: LoginData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
  Map<String, dynamic> toJson() {
    return {"code": code, "message": message, "data": data.toJson()};
  }
}

class LoginData {
  final String token;
  final String name;
  final String email;

  LoginData({required this.token, required this.name, required this.email});
  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'name': name, 'email': email};
  }
}
