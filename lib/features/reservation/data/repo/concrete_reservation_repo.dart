import 'package:app_food/core/helpers/apis/api_error_handler.dart';
import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/core/helpers/apis/api_service.dart';
import 'package:app_food/core/helpers/functions/custom_logger.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_latest_response.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/data/model/tables_response_model.dart';
import 'package:app_food/features/reservation/domain/repo/reservation_repo_interface.dart';

class ConcreteReservationRepo implements ReservationRepoInterface {
  ConcreteReservationRepo(this._apiService);

  final ApiService _apiService;

  @override
  Future<ApiResult<TablesResponseModel>> getTables() async {
    try {
      final response = await _apiService.getTables();

      return ApiResult.success(response);
    } catch (error) {
      CustomLogger.logger?.e(error);

      return ApiResult.failure(
        ErrorHandler.handle(error),
      );
    }
  }

  @override
  Future<ApiResult<void>>reserveTable(
    TableReserveRequestBody body,
  ) async {
    try {
      await _apiService.tableReserve(body);

      return const ApiResult.success(null);
    } catch (error) {
      CustomLogger.logger?.e(error);

      return ApiResult.failure(
        ErrorHandler.handle(error),
      );
    }
  }

  @override
  Future<ApiResult<TableReserveLatestResponse>>
      getLastReservation() async {
    try {
      final response =
          await _apiService.getTableReserveLatest();

      return ApiResult.success(response);
    } catch (error) {
      CustomLogger.logger?.e(error);

      return ApiResult.failure(
        ErrorHandler.handle(error),
      );
    }
  }
}