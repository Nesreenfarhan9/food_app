import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/reservation/data/model/table_model.dart';
import 'package:app_food/features/reservation/data/model/table_reserve_request_body.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_cubit.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TableButton extends StatelessWidget {
  final TableModel? selectedTable;
  final String date;
  final String time;
  final int numberPeople;

  const TableButton({
    super.key,
    required this.selectedTable,
    required this.date,
    required this.time,
    required this.numberPeople,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<
        ReservationCubit,
        ReservationState>(
      listenWhen: (previous, current) {
        return current is ReserveTableSuccess ||
            current is ReserveTableFailure;
      },
      listener: (context, state) {
        if (state is ReserveTableSuccess) {
          context.push(
            RoutesNames.confirmReservation,
          );
        }

        if (state is ReserveTableFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
        }
      },
      buildWhen: (previous, current) {
        return current is ReserveTableLoading ||
            current is ReserveTableSuccess ||
            current is ReserveTableFailure;
      },
      builder: (context, state) {
        final isLoading =
            state is ReserveTableLoading;

        return SizedBox(
          height: 120,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 90,
                  decoration: const BoxDecoration(
                    color: AppColors.grey1,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 50,
                left: 40,
                right: 40,
                child: SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(40),
                      ),
                    ),
                    onPressed: isLoading
                        ? null
                        : () {
                            if (selectedTable == null) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Please select a table",
                                  ),
                                ),
                              );

                              return;
                            }

                            final body =
                                TableReserveRequestBody(
                              number:
                                  selectedTable!.numberTable,
                              date: date,
                              time: time,
                              numberPeople: numberPeople,
                            );

                            debugPrint(
                              "TABLE: ${selectedTable!.numberTable}",
                            );
                            debugPrint(
                              "DATE: $date",
                            );
                            debugPrint(
                              "TIME: $time",
                            );
                            debugPrint(
                              "PEOPLE: $numberPeople",
                            );

                            context
                                .read<ReservationCubit>()
                                .reserveTable(body);
                          },
                    child: isLoading
                        ? const SizedBox(
                            width: 25,
                            height: 25,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "NEXT",
                            style: Styles.textStyle18_400,
                          ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}