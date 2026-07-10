part of 'product_category_cubit.dart';

@immutable
sealed class ProductCategoryState {}

final class ProductCategoryInitial extends ProductCategoryState {}

final class ProductLoadingState extends ProductCategoryState {}

final class ProductSuccessState extends ProductCategoryState {
  final List<ProductModel> products;

  ProductSuccessState({required this.products});
}
final class ProductEmptyState extends ProductCategoryState {}

final class ProductFailureState extends ProductCategoryState {
  final String messageError;

  ProductFailureState({required this.messageError});
}


