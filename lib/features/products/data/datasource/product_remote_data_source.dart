import 'dart:math';

import 'package:dio/dio.dart';
import 'package:store_clean_architecture_app/core/api/dio_client.dart';
import 'package:store_clean_architecture_app/core/error/exception.dart';
import 'package:store_clean_architecture_app/features/products/data/model/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProduct();
}

class ProductRemoteImpWithDio implements ProductRemoteDataSource{
  final Dio _dio= DioClient.dio;

  static const String productEndPoint = '/products';

  @override
  Future<List<ProductModel>> getAllProduct() async {
    try{
       final response= await _dio.get(productEndPoint);
       if (response.statusCode == 200) {
         final List<dynamic> data = response.data;
         print(' RESPONSE DATA LENGTH: ${data.length}');
         return data.map((e) => ProductModel.fromJson(e)).toList();
       } else {
         print(' RESPONSE STATUS NOT 200');
         throw ServerException();
       }
    } catch (e) {
      print(' ERROR Dio/Parsing: $e');
      throw ServerException();
    }
  }
}