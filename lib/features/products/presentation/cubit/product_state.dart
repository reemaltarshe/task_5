part of 'product_cubit.dart';

@immutable
sealed class ProductState extends Equatable {}

final class ProductInitial extends ProductState {
  @override
  List<Object?> get props =>[];
}

final class LoadingProduct extends ProductState {
  @override
  List<Object?> get props => [];
}

final class LoadedProduct extends ProductState {
  final List<ProductEntity> products;

  LoadedProduct({required this.products});

  @override
  List<Object?> get props => [];

}

final class FailureProduct extends ProductState {
  final String message;

  FailureProduct({required this.message});

  @override
  List<Object?> get props => [];
}

