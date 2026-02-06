import 'package:dartz/dartz.dart';
import 'package:store_clean_architecture_app/core/error/failure.dart';
import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';
import 'package:store_clean_architecture_app/features/products/domain/repo/repo.dart';

class GetAllProductsUsecase {
  final Repo repo;

  GetAllProductsUsecase({required this.repo});

  Future<Either<Failure,List<ProductEntity>>> call() async{
    return await repo.getAllProduct();
  }
}