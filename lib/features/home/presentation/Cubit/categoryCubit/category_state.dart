part of 'category_cubit.dart';

@immutable
sealed class CategoryState {}

final class CategoryInitial extends CategoryState {}

final class CategoryloadingState extends CategoryState {}

final class CategorySuccessState extends CategoryState {
  final List category;

  CategorySuccessState({required this.category});
}

final class CategoryFailureState extends CategoryState {
  final String messegeError;

  CategoryFailureState({required this.messegeError});
}
