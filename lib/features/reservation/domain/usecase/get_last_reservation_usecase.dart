import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_latest_response.dart';
import 'package:app_food/features/reservation/domain/repo/reservation_repo_interface.dart';

class GetLastReservationUsecase {
  GetLastReservationUsecase(this._reservationRepoInterface);

  final ReservationRepoInterface _reservationRepoInterface;

  Future<ApiResult<TableReserveLatestResponse>> call() async {
    final response =
        await _reservationRepoInterface.getLastReservation();

    return response;
  }
}