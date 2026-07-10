import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_latest_response.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/data/model/tables_response_model.dart';

abstract class ReservationRepoInterface {
  Future<ApiResult<TablesResponseModel>> getTables();

  Future<ApiResult<void>> reserveTable(
   TableReserveRequestBody body
  );
    Future<ApiResult<TableReserveLatestResponse>> getLastReservation();
}
