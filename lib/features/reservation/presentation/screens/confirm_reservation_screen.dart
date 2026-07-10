import 'package:app_food/features/reservation/presentation/cubit/reservation_cubit.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_state.dart';
import 'package:app_food/features/reservation/presentation/widgets/ReservationInfo.dart';
import 'package:app_food/features/reservation/presentation/widgets/app_bar_reservation.dart';
import 'package:app_food/features/reservation/presentation/widgets/confirm_reservation_button.dart';
import 'package:app_food/features/reservation/presentation/widgets/table_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmReservationScreen extends StatefulWidget {
  const ConfirmReservationScreen({
    super.key,
  });

  @override
  State<ConfirmReservationScreen> createState() =>
      _ConfirmReservationScreenState();
}

class _ConfirmReservationScreenState
    extends State<ConfirmReservationScreen> {
  @override
  void initState() {
    super.initState();

    context
        .read<ReservationCubit>()
        .getLastReservation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:
          const ConfirmReservationButton(),
      body: SafeArea(
        child: BlocBuilder<
            ReservationCubit,
            ReservationState>(
          buildWhen: (previous, current) {
            return current
                    is GetLastReservationLoading ||
                current
                    is GetLastReservationSuccess ||
                current
                    is GetLastReservationFailure;
          },
          builder: (context, state) {
            if (state
                is GetLastReservationLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state
                is GetLastReservationFailure) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              );
            }

            if (state
                is GetLastReservationSuccess) {
              final reservation =
                  state.response.data;

              final table = reservation.table;

              return Column(
                children: [
                  const AppBarReservation(),
                  const SizedBox(height: 20),

                  const Reservationinfo(
                    title: "Restaurant",
                    value:
                        "Pargon Restaurant, Calicut",
                  ),

                  Reservationinfo(
                    title: "Date",
                    value: reservation.date,
                  ),

                  Reservationinfo(
                    title: "Time",
                    value: reservation.theTime,
                  ),

                  Reservationinfo(
                    title: "No Of Seats",
                    value: reservation.numbersPeople
                        .toString(),
                  ),

                  Reservationinfo(
                    title: "Table No",
                    value:
                        table.numberTable.toString(),
                  ),

                  const SizedBox(height: 40),

                  Center(
                    child: SizedBox(
                      width: 130,
                      height: 130,
                      child: TableItem(
                        number: table.numberTable,
                        seats: table.numChairs,
                        selected: true,
                        onTap: () {},
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}