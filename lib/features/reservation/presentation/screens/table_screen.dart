import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/reservation/data/model/table_model.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_cubit.dart';
import 'package:app_food/features/reservation/presentation/cubit/reservation_state.dart';
import 'package:app_food/features/reservation/presentation/widgets/table_button.dart';
import 'package:app_food/features/reservation/presentation/widgets/table_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TableScreen extends StatefulWidget {
  final String date;
  final String time;
  final int numberPeople;

  const TableScreen({
    super.key,
    required this.date,
    required this.time,
    required this.numberPeople,
  });

  @override
  State<TableScreen> createState() => _TableScreenState();
}

class _TableScreenState extends State<TableScreen> {
  TableModel? selectedTable;

  @override
  void initState() {
    super.initState();

    context.read<ReservationCubit>().getTables();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: TableButton(
        selectedTable: selectedTable,
        date: widget.date,
        time: widget.time,
        numberPeople: widget.numberPeople,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Now Its Time To Choose\nYour Table",
                style: Styles.textStyle26_600,
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: BlocBuilder<
                      ReservationCubit,
                      ReservationState>(
                    buildWhen: (previous, current) {
                      return current is GetTablesLoading ||
                          current is GetTablesSuccess ||
                          current is GetTablesFailure;
                    },
                    builder: (context, state) {
                      if (state is GetTablesLoading) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.red,
                          ),
                        );
                      }

                      if (state is GetTablesFailure) {
                        return Center(
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }

                      if (state is GetTablesSuccess) {
                        final tables = state.response.data;

                        if (tables.isEmpty) {
                          return const Center(
                            child: Text(
                              "No tables available",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          );
                        }

                        return GridView.builder(
                          itemCount: tables.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 25,
                            mainAxisSpacing: 30,
                            childAspectRatio: .9,
                          ),
                          itemBuilder: (context, index) {
                            final table = tables[index];

                            return TableItem(
                              number: table.numberTable,
                              seats: table.numChairs,
                              selected:
                                  selectedTable?.numberTable ==
                                      table.numberTable,
                              onTap: () {
                                setState(() {
                                  selectedTable = table;
                                });
                              },
                            );
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}