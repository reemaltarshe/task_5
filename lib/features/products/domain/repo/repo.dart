import 'package:dartz/dartz.dart';
import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';

import '../../../../core/error/failure.dart';

abstract class Repo {
  Future<Either<Failure,List<ProductEntity>>> getAllProduct();
}