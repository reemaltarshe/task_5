import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';

class ProductModel extends ProductEntity{
  ProductModel({
   required super.title,
   required super.price,
   required super.description,
   required super.image});

 factory ProductModel.fromJson(Map<String,dynamic> json){
   return ProductModel(
       title: json["title"],
       price: (json["price"]as num).toDouble(),
       description: json["description"],
       image: json["image"]
   );
 }
  Map<String,dynamic> toJson(){
   return{
     'title':title,
     'price':price,
     'description':description,
     'image':image
   };
  }
}