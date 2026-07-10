import 'package:app_food/core/helpers/apis/api_result.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:app_food/features/home/domain/usecase/product_category_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'product_category_state.dart';

class ProductCategoryCubit extends Cubit<ProductCategoryState> {
  ProductCategoryCubit(this._productCategoryUseCase)
    : super(ProductCategoryInitial());
  final ProductCategoryUseCase _productCategoryUseCase;
  static ProductCategoryCubit get(BuildContext context) =>
      BlocProvider.of<ProductCategoryCubit>(context);
  Future<void> getProduct(String category) async {
    print("Selected Category = $category");
    emit(ProductLoadingState());
    final response = await _productCategoryUseCase.getProduce(category);
    response.when(
      success: (lResponse) {
        emit(ProductSuccessState(products: lResponse.data));
      },
      failure: (f) {
        emit(ProductFailureState(messageError: f.apiErrorModel.message));
      },
    );
  }

 
}
