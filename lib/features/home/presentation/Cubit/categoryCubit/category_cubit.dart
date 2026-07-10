import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/domain/usecase/category_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this.categoryUseCase) : super(CategoryInitial());
  final CategoryUseCase categoryUseCase;
    static CategoryCubit get(BuildContext context) =>BlocProvider.of<CategoryCubit>(context);
  Future<void> getCategory() async {
    emit(CategoryloadingState());
    final response = await categoryUseCase.call();
    response.when(
      success: (lResponse) {
         print("Categories: ${lResponse.data.length}");
      print(lResponse.data.first.category);

        emit(CategorySuccessState(category: lResponse.data));
      },
      failure: (f) {
             print(f.apiErrorModel.message);
        emit(CategoryFailureState(messegeError: f.apiErrorModel.message));
      },
    );
  }
}
