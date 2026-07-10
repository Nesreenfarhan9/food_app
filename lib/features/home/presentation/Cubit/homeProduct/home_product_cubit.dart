import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:app_food/features/home/domain/usecase/product_category_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'home_product_state.dart';

class HomeProductCubit extends Cubit<HomeProductState> {
  HomeProductCubit(this._useCase) : super(HomeProductInitial());

  final ProductCategoryUseCase _useCase;

  static HomeProductCubit get(BuildContext context) =>
      BlocProvider.of<HomeProductCubit>(context);

  Future<void> getHomeProducts(String category) async {
    emit(HomeProductLoading());

    final response = await _useCase.getHomeProducts(category);

    response.when(
      success: (data) {
        if (data.data.isEmpty) {
          emit(HomeProductEmpty());
        } else {
          emit(HomeProductSuccess(products: data.data));
        }
      },
      failure: (f) {
        emit(HomeProductFailure(message: f.apiErrorModel.message));
      },
    );
  }
}