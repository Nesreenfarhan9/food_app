import 'package:app_food/features/reservation/data/model/table_reserve_latest_response.dart';
import 'package:app_food/features/reservation/data/model/tables_response_model.dart';

abstract class ReservationState {}

class ReservationInitial extends ReservationState {}

// Get Tables
class GetTablesLoading extends ReservationState {}

class GetTablesSuccess extends ReservationState {
  GetTablesSuccess(this.response);

  final TablesResponseModel response;
}

class GetTablesFailure extends ReservationState {
  GetTablesFailure(this.message);

  final String message;
}

// Reserve Table
class ReserveTableLoading extends ReservationState {}

class ReserveTableSuccess extends ReservationState {}

class ReserveTableFailure extends ReservationState {
  ReserveTableFailure(this.message);

  final String message;
}

// Get Last Reservation
class GetLastReservationLoading extends ReservationState {}

class GetLastReservationSuccess extends ReservationState {
  GetLastReservationSuccess(this.response);

  final TableReserveLatestResponse response;
}

class GetLastReservationFailure extends ReservationState {
  GetLastReservationFailure(this.message);

  final String message;
}