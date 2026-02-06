import 'package:dartz/dartz.dart';
import 'package:store_clean_architecture_app/core/error/exception.dart';
import 'package:store_clean_architecture_app/core/error/failure.dart';
import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';
import 'package:store_clean_architecture_app/features/products/domain/repo/repo.dart';

import '../datasource/product_remote_data_source.dart';

class RepoImp implements Repo{
  final ProductRemoteDataSource remote;

  RepoImp({required this.remote});
  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProduct() async {
    try{
      final remoteProduct = await remote.getAllProduct();
      return Right(remoteProduct);
    }on ServerException{
      return const Left(ServerFailure());
    }
    on OfflineException {
      return const Left(OfflineFailure());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
 }