
part of 'home_product_cubit.dart';
@immutable
sealed class HomeProductState {}

final class HomeProductInitial extends HomeProductState {}

final class HomeProductLoading extends HomeProductState {}

final class HomeProductSuccess extends HomeProductState {
  final List<ProductModel> products;

  HomeProductSuccess({
    required this.products,
  });
}

final class HomeProductEmpty extends HomeProductState {}

final class HomeProductFailure extends HomeProductState {
  final String message;

  HomeProductFailure({
    required this.message,
  });
}