
class TableModel {
  final int numberTable;
  final int numChairs;

  TableModel({
    required this.numberTable,
    required this.numChairs,
  });

  factory TableModel.fromJson(Map<String, dynamic> json) {
    return TableModel(
      numberTable: json["number_table"],
      numChairs: json["num_chairs"],
    );
  }
}