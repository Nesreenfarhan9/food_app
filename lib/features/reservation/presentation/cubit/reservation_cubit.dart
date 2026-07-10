import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/domain/usecase/get_last_reservation_usecase.dart';
import 'package:app_food/features/reservation/domain/usecase/get_tables_usecase.dart';
import 'package:app_food/features/reservation/domain/usecase/reserve_table_usecase.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReservationCubit extends Cubit<ReservationState> {
  ReservationCubit(
    this._getTablesUsecase,
    this._reserveTableUsecase,
    this._getLastReservationUsecase,
  ) : super(ReservationInitial());

  final GetTablesUsecase _getTablesUsecase;
  final ReserveTableUsecase _reserveTableUsecase;
  final GetLastReservationUsecase _getLastReservationUsecase;

  Future<void> getTables() async {
    emit(GetTablesLoading());

    final response = await _getTablesUsecase();

    response.when(
      success: (data) {
        emit(GetTablesSuccess(data));
      },
      failure: (error) {
        emit(
          GetTablesFailure(
            error.apiErrorModel.message ,
          ),
        );
      },
    );
  }

  Future<void> reserveTable(
    TableReserveRequestBody body,
  ) async {
    emit(ReserveTableLoading());

    final response = await _reserveTableUsecase(body);

    response.when(
      success: (_) {
        emit(ReserveTableSuccess());
      },
      failure: (error) {
        emit(
          ReserveTableFailure(
            error.apiErrorModel.message ,
          ),
        );
      },
    );
  }

  Future<void> getLastReservation() async {
    emit(GetLastReservationLoading());

    final response = await _getLastReservationUsecase();

    response.when(
      success: (data) {
        emit(GetLastReservationSuccess(data));
      },
      failure: (error) {
        emit(
          GetLastReservationFailure(
            error.apiErrorModel.message ,
          ),
        );
      },
    );
  }
}