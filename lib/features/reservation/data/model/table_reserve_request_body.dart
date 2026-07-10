class TableReserveRequestBody {
  final int number;
  final String date;
  final String time;
  final int numberPeople;

  TableReserveRequestBody({
    required this.number,
    required this.date,
    required this.time,
    required this.numberPeople,
  });

  Map<String, dynamic> toJson() {
    return {
      "number": number,
      "date": date,
      "time": time,
      "number_people": numberPeople,
    };
  }
}