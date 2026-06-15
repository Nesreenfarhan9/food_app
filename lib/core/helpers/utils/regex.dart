class Regex {
  static bool isValidEmail(String email) => RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  ).hasMatch(email);
  static bool isValidName(String name) =>
      RegExp(r'[a-zA-Z\u0600-\u06FF\s]').hasMatch(name);
  static bool isValidPassword(String password) => RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
  ).hasMatch(password);
  static bool isValidPhone(String phone) => RegExp(r'^\d{11}$').hasMatch(phone);
}
