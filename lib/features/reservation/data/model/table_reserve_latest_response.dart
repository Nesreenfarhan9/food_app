import 'package:app_food/features/reservation/data/model/table_model.dart';


class TableReserveLatestResponse {
  final String code;
  final String message;
  final ReservationData data;

  TableReserveLatestResponse({
    required this.code,
    required this.message,
    required this.data,
  });

  factory TableReserveLatestResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return TableReserveLatestResponse(
      code: json['code'],
      message: json['message'],
      data: ReservationData.fromJson(json['data']),
    );
  }
}

class ReservationData {
  final TableModel table;
  final String date;
  final String theTime;
  final int numbersPeople;

  ReservationData({
    required this.table,
    required this.date,
    required this.theTime,
    required this.numbersPeople,
  });

  factory ReservationData.fromJson(
    Map<String, dynamic> json,
  ) {
    return ReservationData(
      table: TableModel.fromJson(json['Table']),
      date: json['date'],
      theTime: json['the_time'],
      numbersPeople: json['numbers_people'],
    );
  }
}