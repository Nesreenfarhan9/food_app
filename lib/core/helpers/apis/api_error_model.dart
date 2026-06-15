
class ApiErrorModel {
  /// Main error message
  final String message;

  /// Validation errors
  final Map<String, List<String>>? errors;

  /// Optional API error code
  final int? errorCode;

  ApiErrorModel({
    required this.message,
    this.errorCode,
    this.errors,
  });

  factory ApiErrorModel.fromJson(
    Map<String, dynamic> json,
  ) {
    Map<String, List<String>>? errorMap;

    if (json['errors'] != null &&
        json['errors'] is Map) {
      errorMap =
          (json['errors']
                  as Map<String, dynamic>)
              .map((key, value) {
        if (value is List) {
          return MapEntry(
            key,
            value
                .map((e) => e.toString())
                .toList(),
          );
        }

        return MapEntry(
          key,
          [value.toString()],
        );
      });
    }

    return ApiErrorModel(
      message:
          json['message']?.toString() ??
          'Unknown error',
      errorCode:
          json['errorCode'] as int?,
      errors: errorMap,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'errors': errors,
    };
  }

  List<String> getAllErrors() {
    if (errors == null || errors!.isEmpty) {
      return [message];
    }

    return errors!.values
        .expand((e) => e)
        .toList();
  }
}