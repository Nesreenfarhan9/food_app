import 'package:app_food/features/reservation/data/model/table_model.dart';

class TablesResponseModel {
  final String code;
  final String message;
  final List<TableModel> data;

  TablesResponseModel({
    required this.code,
    required this.message,
    required this.data,
  });

  factory TablesResponseModel.fromJson(Map<String, dynamic> json) {
    return TablesResponseModel(
      code: json["code"],
      message: json["message"],
      data: (json["data"] as List)
          .map((e) => TableModel.fromJson(e))
          .toList(),
    );
  }
}