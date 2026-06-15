class SignUpResponse{
  final String code;
  final String message;
  final SignUpData data;

  SignUpResponse({
    required this.code,
    required this.message,
    required this.data,
  });
  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      code: json['code'] as String,
      message: json['message'] as String,
      data: SignUpData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
  Map<String, dynamic> toJson() {
    return {"code": code, "message": message, "data": data.toJson()};
  }
}

class SignUpData {
  final String token;
  final String name;
  final String email;

  SignUpData({required this.token, required this.name, required this.email});
  factory SignUpData.fromJson(Map<String, dynamic> json) {
    return SignUpData(
      token: json['token'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'name': name, 'email': email};
  }
}
