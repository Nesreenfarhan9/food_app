import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/reservation/data/model/tables_response_model.dart';
import 'package:app_food/features/reservation/domain/repo/reservation_repo_interface.dart';

class GetTablesUsecase {
  GetTablesUsecase(this._reservationRepoInterface);

  final ReservationRepoInterface _reservationRepoInterface;

  Future<ApiResult<TablesResponseModel>> call() async {
    final response = await _reservationRepoInterface.getTables();
    return response;
  }
}