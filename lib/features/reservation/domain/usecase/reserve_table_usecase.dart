import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/domain/repo/reservation_repo_interface.dart';

class ReserveTableUsecase {
  ReserveTableUsecase(this._reservationRepoInterface);

  final ReservationRepoInterface _reservationRepoInterface;

  Future<ApiResult<void>> call(
    TableReserveRequestBody body,
  ) async {
    final response = await _reservationRepoInterface.reserveTable(body);

    return response;
  }
}