import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:store_clean_architecture_app/core/error/failure.dart';
import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';
import 'package:store_clean_architecture_app/features/products/domain/usecase/get_all_products_usecase.dart';

import '../../../../core/string/failure.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetAllProductsUsecase getAllProduct;
  ProductCubit(this.getAllProduct) : super(ProductInitial()){
    print(' ProductCubit CREATED');

  }

  Future<void> fetchProduct() async {
    print(' getAllProduct called');
    emit(LoadingProduct());

    final failureProduct = await getAllProduct();
    failureProduct.fold(
        (failure){
          print(' FAILURE TYPE: ${failure.runtimeType}');
          print(' Error: ');
          emit(FailureProduct(message: _mapFailureToMessage(failure)));
        },
        (product){
          print(' Success: ');
          emit(LoadedProduct(products: product));
        }
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch(failure.runtimeType){
      case OfflineFailure _:
        return OFFLINE_FAILURE_MES;
      case ServerFailure _:
        return SERVER_FAILURE_MES;
      default:
        return "Unexpected Error , please try again later";

    }
  }


}
